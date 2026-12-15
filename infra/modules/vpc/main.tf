data "aws_availability_zones" "available" {
  state = "available"

  filter {
    name   = "opt-in-status"
    values = ["opt-in-not-required"]
  }
}

locals {
  azs = slice(data.aws_availability_zones.available.names, 0, var.az_count)

  private_subnets = [for i, az in local.azs : cidrsubnet(var.cidr, 4, i)]
  public_subnets  = [for i, az in local.azs : cidrsubnet(var.cidr, 8, i + 48)]
}

module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.9.0"

  name = var.name
  cidr = var.cidr
  azs  = local.azs

  private_subnets = local.private_subnets
  public_subnets  = local.public_subnets

  # Private subnets reach the internet (image pulls, AWS APIs) through NAT.
  enable_nat_gateway     = true
  single_nat_gateway     = var.single_nat_gateway
  one_nat_gateway_per_az = !var.single_nat_gateway

  # EKS needs DNS hostnames and DNS resolution turned on in the VPC.
  enable_dns_hostnames = true
  enable_dns_support   = true

  # The AWS Load Balancer Controller finds subnets by these tags.
  # Without them, no ALB gets created.
  public_subnet_tags = {
    "kubernetes.io/role/elb" = "1"
  }

  private_subnet_tags = {
    "kubernetes.io/role/internal-elb" = "1"
  }

  tags = var.tags
}