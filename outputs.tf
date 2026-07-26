output "enabled" {
  description = "Whether the module is enabled."
  value       = local.enabled
}

output "id" {
  description = "The id (domain name) of the API Gateway domain."
  value       = try(aws_api_gateway_domain_name.this[0].id, null)
}

output "arn" {
  description = "The ARN of the API Gateway domain name."
  value       = try(aws_api_gateway_domain_name.this[0].arn, null)
}

output "domain_name" {
  description = "The custom domain name."
  value       = try(aws_api_gateway_domain_name.this[0].domain_name, null)
}

output "cloudfront_domain_name" {
  description = "Hostname created by CloudFront to represent the distribution (EDGE)."
  value       = try(aws_api_gateway_domain_name.this[0].cloudfront_domain_name, null)
}

output "cloudfront_zone_id" {
  description = "For EDGE domains, the Route53 hosted zone id of the CloudFront distribution."
  value       = try(aws_api_gateway_domain_name.this[0].cloudfront_zone_id, null)
}

output "regional_domain_name" {
  description = "Hostname for the custom domain's regional endpoint (REGIONAL)."
  value       = try(aws_api_gateway_domain_name.this[0].regional_domain_name, null)
}

output "regional_zone_id" {
  description = "For REGIONAL domains, the Route53 hosted zone id of the regional endpoint."
  value       = try(aws_api_gateway_domain_name.this[0].regional_zone_id, null)
}
