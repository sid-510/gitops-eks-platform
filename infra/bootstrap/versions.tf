terraform {
    required_version = ">= 1.11"

    required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = var.region

  default_tags {
    tags = {
        Project = "gitops-eks-platform"
        ManagedBy = "terraform"
        Component = "bootstrap"
    }
  }
}
