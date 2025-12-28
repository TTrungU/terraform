variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "domain_name" {
  description = "Custom domain name for frontend"
  type        = string
  default     = ""
}

variable "acm_certificate_arn" {
  description = "ACM certificate ARN (must be in us-east-1)"
  type        = string
  default     = ""
}

variable "cloudfront_price_class" {
  description = "CloudFront price class"
  type        = string
  default     = "PriceClass_100"  # US, Canada, Europe
  # PriceClass_200: + Asia, South Africa
  # PriceClass_All: All edge locations
}

variable "cache_policy_id" {
  description = "CloudFront cache policy ID"
  type        = string
  default     = ""
}

variable "origin_request_policy_id" {
  description = "CloudFront origin request policy ID"
  type        = string
  default     = "88a5eaf4-2fd4-4709-b370-b4c650ea3fcf"  # CORS-S3Origin
}

variable "geo_restriction_type" {
  description = "Geo restriction type: none, whitelist, blacklist"
  type        = string
  default     = "none"
}

variable "geo_restriction_locations" {
  description = "Country codes for geo restriction"
  type        = list(string)
  default     = []
}

variable "cloudfront_logs_bucket" {
  description = "S3 bucket for CloudFront logs"
  type        = string
}

variable "api_domain" {
  description = "Backend API domain for CSP"
  type        = string
}