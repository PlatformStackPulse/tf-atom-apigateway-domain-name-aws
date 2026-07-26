# -----------------------------------------------------------------------------
# Module-Specific Variables
#
# Note: Standard labeling variables (enabled, namespace, tenant, environment,
# stage, name, delimiter, attributes, tags, label_order, etc.) are provided
# by context.tf via the tf-label module.
# -----------------------------------------------------------------------------

variable "domain_name" {
  description = "Custom domain name to register with API Gateway."
  type        = string

  validation {
    condition     = length(var.domain_name) > 0
    error_message = "domain_name must be a non-empty string."
  }
}

variable "endpoint_type" {
  description = "Endpoint type for the domain name: EDGE or REGIONAL."
  type        = string
  default     = "REGIONAL"

  validation {
    condition     = contains(["EDGE", "REGIONAL"], var.endpoint_type)
    error_message = "endpoint_type must be one of: EDGE, REGIONAL."
  }
}

variable "certificate_arn" {
  description = "ACM certificate ARN (us-east-1) for an EDGE domain. Required when endpoint_type = EDGE."
  type        = string
  default     = null
}

variable "regional_certificate_arn" {
  description = "ACM certificate ARN (same region) for a REGIONAL domain. Required when endpoint_type = REGIONAL."
  type        = string
  default     = null
}

variable "security_policy" {
  description = "Transport Layer Security (TLS) version + cipher suite: TLS_1_0 or TLS_1_2."
  type        = string
  default     = "TLS_1_2"

  validation {
    condition     = contains(["TLS_1_0", "TLS_1_2"], var.security_policy)
    error_message = "security_policy must be one of: TLS_1_0, TLS_1_2."
  }
}
