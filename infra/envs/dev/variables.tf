variable "region" {
  description = "AWS region. The account guardrail only allows eu-north-1."
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR for the dev VPC. Prod will use 10.1.0.0/16 so they never overlap."
  type        = string
}

variable "kubernetes_version" {
  type = string
}

variable "endpoint_public_access_cidrs" {
  description = "Your public IP as x.x.x.x/32. Set in terraform.tfvars, which is gitignored."
  type        = list(string)
}