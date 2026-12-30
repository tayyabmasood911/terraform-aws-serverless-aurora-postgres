variable "aws_region" {
  type        = string
  description = "AWS region to deploy the example Aurora cluster"
  default     = "us-east-1"
}

variable "environment" {
  type        = string
  description = "Deployment environment label"
  default     = "staging"
}

variable "cluster_identifier" {
  type        = string
  description = "Unique identifier for the example Aurora cluster"
  default     = "example-aurora-pg"
}

variable "database_name" {
  type        = string
  description = "Initial database name"
  default     = "appdb"
}

variable "master_username" {
  type        = string
  description = "Master database username"
  default     = "dbadmin"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the example VPC"
  default     = "10.30.0.0/16"
}
