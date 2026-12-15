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

module "eks" {
  source = "../../modules/eks"

  cluster_name                 = local.name
  kubernetes_version           = var.kubernetes_version
  vpc_id                       = module.vpc.vpc_id
  subnet_ids                   = module.vpc.private_subnet_ids
  endpoint_public_access_cidrs = var.endpoint_public_access_cidrs

  node_instance_types = ["m7i-flex.large"]
  node_capacity_type  = "ON_DEMAND"
  node_desired_size   = 2
}