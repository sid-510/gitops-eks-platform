variable "region" {
  description = "AWS region for all project resources"
  default     = "eu-north-1"
  type        = string
}

variable "budget_limit_usd" {
  description = "Monthly cost budget in USD. Alerts fire at 50, 80 and 100 percent, plus a forecast alert."
  type        = number
}

variable "alert_email" {
  type        = string
  description = "Email address that receives budget alerts"

}