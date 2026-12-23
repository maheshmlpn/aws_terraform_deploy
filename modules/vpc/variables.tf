variable "prefix" {
  description = "Prefix used for naming VPC and Databricks network resources"
  type        = string
}

variable "cidr_block" {
  description = "CIDR block for the VPC (e.g., 10.4.0.0/16)"
  type        = string
}

variable "databricks_account_id" {
  description = "Databricks Account ID for registering the network configuration"
  type        = string
  sensitive   = true
}

variable "tags" {
  description = "Map of tags to apply to all AWS resources"
  type        = map(string)
  default     = {}
}
