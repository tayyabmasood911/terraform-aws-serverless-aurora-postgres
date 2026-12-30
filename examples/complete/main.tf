terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

data "aws_availability_zones" "available" {
  state = "available"
}

resource "aws_vpc" "example" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true
  tags                 = { Name = "${var.cluster_identifier}-vpc" }
}

resource "aws_subnet" "private" {
  count             = 2
  vpc_id            = aws_vpc.example.id
  cidr_block        = cidrsubnet(var.vpc_cidr, 8, count.index + 10)
  availability_zone = data.aws_availability_zones.available.names[count.index]
  tags              = { Name = "${var.cluster_identifier}-private-${count.index + 1}" }
}

resource "aws_kms_key" "aurora" {
  description             = "CMK for Aurora Serverless v2 storage and master secret"
  deletion_window_in_days = 30
  enable_key_rotation     = true
}

module "aurora_serverless" {
  source = "../../"

  aws_region              = var.aws_region
  environment             = var.environment
  cluster_identifier      = var.cluster_identifier
  database_name           = var.database_name
  master_username         = var.master_username
  vpc_id                  = aws_vpc.example.id
  subnet_ids              = aws_subnet.private[*].id
  allowed_cidr_blocks     = [var.vpc_cidr]
  kms_key_arn             = aws_kms_key.aurora.arn
  min_capacity            = 0.5
  max_capacity            = 8.0
  instance_count          = 2
  backup_retention_period = 14
  deletion_protection     = false
  skip_final_snapshot     = true
}
