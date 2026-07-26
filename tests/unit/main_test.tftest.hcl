mock_provider "aws" {}

# Standard tf-label inputs shared by every run block below.
variables {
  namespace                = "eg"
  stage                    = "test"
  name                     = "thing"
  domain_name              = "api.example.com"
  regional_certificate_arn = "arn:aws:acm:eu-west-1:123456789012:certificate/abc-123"
}

run "creates_when_enabled" {
  command = plan

  assert {
    condition     = output.enabled == true
    error_message = "Module should report enabled = true when enabled is left at its default."
  }

  assert {
    condition     = length(aws_api_gateway_domain_name.this) == 1
    error_message = "Exactly one aws_api_gateway_domain_name should be planned when enabled."
  }

  assert {
    condition     = aws_api_gateway_domain_name.this[0].security_policy == "TLS_1_2"
    error_message = "security_policy should default to TLS_1_2."
  }
}

run "disabled_creates_nothing" {
  command = plan

  variables {
    enabled = false
  }

  assert {
    condition     = output.enabled == false
    error_message = "Module should report enabled = false when enabled = false is passed."
  }

  assert {
    condition     = length(aws_api_gateway_domain_name.this) == 0
    error_message = "No aws_api_gateway_domain_name should be planned when disabled."
  }

  assert {
    condition     = output.id == null && output.arn == null
    error_message = "id and arn outputs should be null when the module is disabled."
  }
}
