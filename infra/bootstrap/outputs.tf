output "state_bucket_name" {
    description = "Bucket that holds Terraform state for the dev and prod environments."
    value = aws_s3_bucket.tfstate.bucket
}

output "region" {
  value = var.region
}