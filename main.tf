# -----------------------------------------------------------------------------
# tf-atom-apigateway-domain-name-aws
#
# Single-resource atom: one aws_api_gateway_domain_name, gated by the standard
# `enabled` flag from context.tf and tagged via tf-label.
# -----------------------------------------------------------------------------

resource "aws_api_gateway_domain_name" "this" {
  count = local.enabled ? 1 : 0

  domain_name              = var.domain_name
  certificate_arn          = var.endpoint_type == "EDGE" ? var.certificate_arn : null
  regional_certificate_arn = var.endpoint_type == "REGIONAL" ? var.regional_certificate_arn : null
  security_policy          = var.security_policy

  endpoint_configuration {
    types = [var.endpoint_type]
  }

  tags = local.tags
}
