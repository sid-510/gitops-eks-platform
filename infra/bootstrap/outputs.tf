output "state_bucket_name" {
  description = "Bucket that holds Terraform state for the dev and prod environments."
  value       = aws_s3_bucket.tfstate.bucket
}

output "region" {
  value = var.region
}

output "ecr_repository_url" {
  value = module.ecr_demo_app.repository_url
}

output "ecr_repository_arn" {
  value = module.ecr_demo_app.repository_arn
}