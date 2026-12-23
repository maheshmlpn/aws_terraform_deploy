############ S3 section ##############

output "bucket_name" {
  description = "The name of the S3 bucket"
  value       = module.s3.bucket_name
}

output "bucket_arn" {
  description = "The ARN of the S3 bucket (useful for IAM policies)"
  value       = module.s3.bucket_arn
}

output "bucket_prefixes" {
  description = "The configured top-level prefixes in the S3 bucket"
  value       = module.s3.bucket_prefixes
}

output "delta_container_prefix" {
  description = "The Delta Lake prefix in the bucket"
  value       = module.s3.delta_container_prefix
}

output "delta_lake_s3a_uri" {
  description = "The full S3A URI path to use in Spark or Databricks"
  value       = module.s3.delta_lake_s3a_uri
}

####### ECR section  ##############

output "ecr_name" {
  description = "Name of ECR or elastic container registry"
  value       = module.ecr.ecr_name
}

output "ecr_arn" {
  description = "The ARN of the ecr (useful for IAM policies)"
  value       = module.ecr.ecr_arn
}

output "ecr_registry_id" {
  description = "registry id of the ecr"
  value       = module.ecr.ecr_registry_id
}

output "ecr_repository_url" {
  description = "repository url of the ecr"
  value       = module.ecr.ecr_repository_url
}

####### databricks workspace section  ##############

# output "databricks_workspace_id" {
#   description = "ID of the created Databricks workspace"
#   value       = module.databricks_workspace.workspace_id
# }

# output "databricks_workspace_url" {
#   description = "URL of the created Databricks workspace"
#   value       = module.databricks_workspace.workspace_url
# }

# output "databricks_root_bucket_name" {
#   description = "S3 bucket used for the Databricks workspace root storage"
#   value       = module.databricks_workspace.root_bucket_name
# }

