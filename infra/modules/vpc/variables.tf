variable "name" {
  description = "Name prefix for the VPC and its resources"
  type        = string
}

variable "cidr" {
  description = "VPC CIDR block. Use a different range per environment so they could be peered later."
  type        = string
  default     = "10.0.0.0/16"
}

variable "az_count" {
  description = "Number of availability zones to spread subnets across."
  type        = number
  default     = 3

  validation {
    condition     = var.az_count >= 2
    error_message = "Use at least 2 AZs. EKS and the ALB both require subnets in 2 or more AZs."
  }
}

variable "single_nat_gateway" {
  description = "true = one shared NAT gateway (cheap, dev). false = one per AZ (survives an AZ outage, prod)."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Extra tags for every resource in this module."
  type        = map(string)
  default     = {}
}