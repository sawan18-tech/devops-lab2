terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.27"
    }
  }

  backend "s3" {
    bucket         = "lab2-devops-tfstate"
    key            = "lab2/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "lab2-tfstate-lock"
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "Lab2-DevOps"
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  }
}
