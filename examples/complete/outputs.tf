output "cluster_endpoint" {
  description = "Aurora writer endpoint"
  value       = module.aurora_serverless.cluster_endpoint
}

output "reader_endpoint" {
  description = "Aurora reader endpoint"
  value       = module.aurora_serverless.reader_endpoint
}

output "proxy_endpoint" {
  description = "RDS Proxy endpoint for connection pooling"
  value       = module.aurora_serverless.proxy_endpoint
}

output "master_user_secret_arn" {
  description = "Secrets Manager ARN storing the generated master password"
  value       = module.aurora_serverless.master_user_secret_arn
}
