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

# ####### ECR section  ##############

# output "ecr_name" {
#   description = "Name of ECR or elastic container registry"
#   value       = module.ecr.ecr_name
# }

# output "ecr_arn" {
#   description = "The ARN of the ecr (useful for IAM policies)"
#   value       = module.ecr.ecr_arn
# }

# output "ecr_registry_id" {
#   description = "registry id of the ecr"
#   value       = module.ecr.ecr_registry_id
# }

# output "ecr_repository_url" {
#   description = "repository url of the ecr"
#   value       = module.ecr.ecr_repository_url
# }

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

# ####### EKS section  ##############

# output "cluster_name" {
#   description = "The name of the EKS cluster"
#   value       =  module.eks.cluster_name
# }

# output "cluster_endpoint" {
#   description = "Endpoint for your Kubernetes API server"
#   value       = module.eks.cluster_endpoint
# }

# output "cluster_certificate_authority_data" {
#   description = "Base64 encoded certificate data required to communicate with the cluster"
#   value       = module.eks.cluster_certificate_authority_data
# }

# output "cluster_security_group_id" {
#   description = "Cluster security group created by EKS"
#   value       = module.eks.cluster_security_group_id
# }

# output "oidc_issuer_url" {
#   description = "The URL on the EKS cluster for the OpenID Connect identity provider"
#   value       = module.eks.oidc_issuer_url
# }
