variable "project_name" {
  description = "Project name"
  type        = string
}

variable "monthly_budget_limit" {
  description = "Monthly budget limit in USD"
  type        = number
  default     = 200
}

variable "daily_budget_limit" {
  description = "Daily budget limit in USD"
  type        = number
  default     = 10
}

variable "enable_daily_budget" {
  description = "Enable daily budget alerts"
  type        = bool
  default     = false
}

variable "budget_alert_emails" {
  description = "Email addresses for budget alerts"
  type        = list(string)
}

variable "devops_email" {
  description = "DevOps team email for critical alerts"
  type        = string
}

variable "enable_cloudtrail" {
  description = "Enable CloudTrail for audit logging"
  type        = bool
  default     = true
}

variable "enable_aws_config" {
  description = "Enable AWS Config for compliance"
  type        = bool
  default     = false  # Expensive, enable only for production
}