output "vpc_id" {
  description = "The ID of the created VPC"
  value       = module.vpc.vpc_id
}

output "private_subnet_ids" {
  description = "List of private subnet IDs used by Databricks clusters"
  value       = module.vpc.private_subnets
}

output "public_subnet_ids" {
  description = "List of public subnet IDs"
  value       = module.vpc.public_subnets
}

output "security_group_id" {
  description = "Default security group ID attached to Databricks clusters"
  value       = module.vpc.default_security_group_id
}

output "databricks_network_id" {
  description = "Databricks MWS network_id required to create a databricks_mws_workspaces resource"
  value       = databricks_mws_networks.this.network_id
}

output "s3_vpc_endpoint_id" {
  description = "ID of the S3 VPC Endpoint (useful for restricting S3 bucket policies to this VPC)"
  value       = module.vpc_endpoints.endpoints["s3"].id
}
