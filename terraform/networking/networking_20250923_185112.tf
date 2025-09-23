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

resource "aws_vpc" "vpc_resource" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true
  
  tags = merge(var.default_tags, {
    Name = "vpc_resource"
  })
}

resource "aws_subnet" "subnet_resource" {
  vpc_id            = aws_vpc.main_vpc.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = data.aws_availability_zones.available.names[0]
  
  tags = merge(var.default_tags, {
    Name = "subnet_resource"
  })
}

resource "aws_lb" "load_balancer_resource" {
  name               = "load_balancer_resource"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.alb.id]
  subnets           = [aws_subnet.public_1.id, aws_subnet.public_2.id]
  
  tags = merge(var.default_tags, {
    Name = "load_balancer_resource"
  })
}

output "vpc_resource_id" {
  description = "ID of the VPC"
  value       = aws_vpc.vpc_resource.id
}

output "load_balancer_resource_dns_name" {
  description = "DNS name of the load balancer"
  value       = aws_lb.load_balancer_resource.dns_name
}