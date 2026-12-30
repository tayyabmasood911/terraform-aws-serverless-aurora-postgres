# Complete Example — Aurora Serverless v2 PostgreSQL & RDS Proxy

This example provisions a dedicated VPC, two private subnets across Availability Zones, a customer-managed KMS key, and passes them into the root `terraform-aws-serverless-aurora-postgres` module.

## Usage

```bash
terraform init
terraform plan
terraform apply
```

> **Note:** Master credentials are generated and managed automatically by AWS Secrets Manager (`manage_master_user_password = true`). Set `deletion_protection = true` and `skip_final_snapshot = false` for production deployments.
