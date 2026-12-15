variable "region" {
  description = "AWS region. The account guardrail only allows eu-north-1."
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR for the dev VPC. Prod will use 10.1.0.0/16 so they never overlap."
  type        = string
}