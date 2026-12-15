locals {
  name = "gitops-dev"
}

module "vpc" {
  source = "../../modules/vpc"

  name               = local.name
  cidr               = var.vpc_cidr
  az_count           = 3
  single_nat_gateway = true # Dev: one NAT to save cost. Prod sets this to false.
}