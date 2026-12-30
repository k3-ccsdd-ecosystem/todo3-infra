terraform {
  required_version = ">= 1.14, < 2.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.0, < 7.0"
    }
  }
}

provider "aws" {
  region = local.region

  default_tags {
    tags = {
      Project     = local.name_prefix
      Environment = local.environment
      ManagedBy   = "terraform"
      Stack       = "envs/production"
    }
  }
}
