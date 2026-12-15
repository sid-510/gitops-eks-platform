terraform {
  backend "s3" {
    bucket       = "gitops-eks-tfstate-940396140007"
    key          = "envs/dev/terraform.tfstate"
    region       = "eu-north-1"
    encrypt      = true
    use_lockfile = true # Native S3 locking: a .tflock object, no DynamoDB table needed.
  }
}