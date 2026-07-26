# -----------------------------------------------------------------------------
# Complete example: tf-atom-apigateway-domain-name-aws
# -----------------------------------------------------------------------------

provider "aws" {
  region = "eu-west-1"
}

module "api_domain_name" {
  source = "../../"

  namespace   = "eg"
  environment = "euw1"
  stage       = "app"
  name        = "api"

  domain_name              = "api.example.com"
  endpoint_type            = "REGIONAL"
  regional_certificate_arn = "arn:aws:acm:eu-west-1:123456789012:certificate/abc-123"
  security_policy          = "TLS_1_2"

  tags = {
    Team = "platform"
  }
}

output "regional_domain_name" {
  description = "Regional endpoint hostname to point DNS at."
  value       = module.api_domain_name.regional_domain_name
}
