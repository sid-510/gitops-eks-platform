terraform {
  required_version = ">= 1.11"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.59"
    }
  }
}

provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Project     = "gitops-eks-platform"
      Environment = "dev"
      ManagedBy   = "terraform"
    }
  }
}