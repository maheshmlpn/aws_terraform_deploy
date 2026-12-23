####### S3 section  ##############

variable "s3_bucket_name" {
  description = "The name of the S3 bucket to create."
  type        = string
}

variable "s3_bucket_region" {
  description = "The AWS region where the S3 bucket will be created."
  type        = string
  default     = "eu-west-1"
}

variable "s3_bucket_prefixes" {
  description = "S3 prefixes to create in the bucket."
  type        = list(string)

  validation {
    condition = (
      length(var.s3_bucket_prefixes) == length(distinct(var.s3_bucket_prefixes)) &&
      alltrue([for prefix in var.s3_bucket_prefixes : trimspace(prefix) != "" && endswith(prefix, "/")]) &&
      contains(var.s3_bucket_prefixes, "tfstate/") &&
      contains(var.s3_bucket_prefixes, "delta-lake/")
    )
    error_message = "Prefixes must be unique, non-empty, end with '/', and include tfstate/ and delta-lake/."
  }
}


####### ECR section  ##############

variable "ecr_name" {
  description = "Name of ECR or elastic container registry"
  type        = string
}

variable "ecr_mutabability" {
  description = "ECR mutability"
  type        = string
}

# ####### vpc for databricks  ##############

# variable "vpc_prefix" {
#   description = "Prefix used for naming VPC and Databricks network resources"
#   type        = string
# }

# variable "vpc_cidr_block" {
#   description = "CIDR block for the VPC (e.g., 10.4.0.0/16)"
#   type        = string
# }

# variable "databricks_account_id" {
#   description = "Databricks Account ID for registering the network configuration"
#   type        = string
#   sensitive   = true
# }

# variable "tags" {
#   description = "Map of tags to apply to all AWS resources"
#   type        = map(string)
#   default     = {}
# }

# ######### Databricks workspace section ######

# variable "databricks_workspace_name" {
#   description = "Name of the AWS Databricks workspace to create"
#   type        = string
# }

# variable "databricks_root_bucket_name" {
#   description = "Globally unique S3 bucket name for the Databricks workspace root storage"
#   type        = string
# }


