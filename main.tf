terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"

  default_tags {
    tags = {
      Project   = "DevOps-Bootcamp"
      ManagedBy = "Terraform-GitHubActions"
      Day       = "Day30-Finale"
    }
  }
}

resource "aws_s3_bucket" "pipeline_artifact_bucket" {
  bucket_prefix = "day30-cicd-bucket-"
  force_destroy = true

  tags = {
    Environment = "Production"
    Role        = "CI-CD-Storage"
  }
}
