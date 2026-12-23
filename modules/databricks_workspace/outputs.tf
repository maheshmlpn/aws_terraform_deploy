output "workspace_id" {
  description = "ID of the created Databricks workspace"
  value       = databricks_mws_workspaces.this.workspace_id
}

output "workspace_url" {
  description = "URL of the created Databricks workspace"
  value       = databricks_mws_workspaces.this.workspace_url
}

output "root_bucket_name" {
  description = "Name of the S3 bucket used for Databricks root storage"
  value       = aws_s3_bucket.root_storage.bucket
}

output "network_id" {
  description = "Databricks account network configuration ID"
  value       = databricks_mws_networks.this.network_id
}
