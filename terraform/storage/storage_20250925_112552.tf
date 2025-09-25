terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
  
  default_tags {
    tags = var.default_tags
  }
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "development"
}

variable "default_tags" {
  description = "Default tags for all resources"
  type        = map(string)
  default = {
    Environment = "development"
    ManagedBy   = "terraform"
  }
}

# AWS Resource: s3_bucket - s3_resource

# No outputs defined