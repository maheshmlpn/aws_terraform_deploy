variable "prefix" {
  description = "Prefix used for Databricks account resources"
  type        = string
}

variable "workspace_name" {
  description = "Name of the Databricks workspace"
  type        = string
}

variable "root_bucket_name" {
  description = "Globally unique S3 bucket name for Databricks root storage"
  type        = string
}

variable "databricks_account_id" {
  description = "Databricks account ID used to register account-level resources"
  type        = string
  sensitive   = true
}

variable "aws_region" {
  description = "AWS region where the VPC and Databricks workspace are deployed"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID to register with the Databricks account"
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs registered for Databricks workspace clusters"
  type        = list(string)

  validation {
    condition     = length(var.private_subnet_ids) >= 2
    error_message = "At least two private subnets are required for a Databricks AWS workspace."
  }
}

variable "security_group_ids" {
  description = "Security group IDs registered for the Databricks workspace"
  type        = list(string)
}

variable "tags" {
  description = "Tags applied to AWS resources"
  type        = map(string)
  default     = {}
}
