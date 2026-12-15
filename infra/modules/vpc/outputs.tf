output "vpc_id" {
  value = module.vpc.vpc_id
}

output "vpc_cidr" {
  value = module.vpc.vpc_cidr_block
}

output "azs" {
  value = local.azs
}

output "private_subnet_ids" {
  description = "Where the EKS nodes go."
  value       = module.vpc.private_subnets
}

output "public_subnet_ids" {
  description = "Where the internet-facing ALB goes."
  value       = module.vpc.public_subnets
}