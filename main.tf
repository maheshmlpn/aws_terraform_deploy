provider "aws" {
  region = var.s3_bucket_region
}

provider "databricks" {
  alias      = "mws"
  host       = "https://accounts.cloud.databricks.com"
  # account_id = var.databricks_account_id
  auth_type  = "oauth-m2m"
}

####### S3 section  ##############

module "s3" {
  source          = "./modules/s3"
  bucket_name     = var.s3_bucket_name
  bucket_prefixes = var.s3_bucket_prefixes
}

moved {
  from = aws_s3_bucket.delta_lake_bucket
  to   = module.s3.aws_s3_bucket.delta_lake_bucket
}

moved {
  from = aws_s3_bucket_versioning.delta_lake_versioning
  to   = module.s3.aws_s3_bucket_versioning.delta_lake_versioning
}

moved {
  from = aws_s3_bucket_server_side_encryption_configuration.delta_lake_encryption
  to   = module.s3.aws_s3_bucket_server_side_encryption_configuration.delta_lake_encryption
}

moved {
  from = aws_s3_bucket_public_access_block.delta_lake_public_access
  to   = module.s3.aws_s3_bucket_public_access_block.delta_lake_public_access
}

moved {
  from = aws_s3_object.bucket_prefixes
  to   = module.s3.aws_s3_object.bucket_prefixes
}

moved {
  from = aws_s3_object.delta_container
  to   = aws_s3_object.bucket_prefixes["delta-lake/"]
}


####### ECR section  ##############

# module "ecr" {
#   source           = "./modules/ecr"
#   ecr_name         = var.ecr_name
#   ecr_mutabability = var.ecr_mutabability
# }


# ####### vpc section  ##############

# module "vpc" {
#   source     = "./modules/vpc"
#   prefix     = var.vpc_prefix
#   cidr_block = var.vpc_cidr_block
#   tags       = var.tags
# }

# module "databricks_workspace" {
#   source = "./modules/databricks_workspace"

#   prefix                = var.vpc_prefix
#   workspace_name        = var.databricks_workspace_name
#   root_bucket_name      = var.databricks_root_bucket_name
#   databricks_account_id = var.databricks_account_id
#   aws_region            = var.s3_bucket_region
#   vpc_id                = module.vpc.vpc_id
#   private_subnet_ids    = module.vpc.private_subnet_ids
#   security_group_ids    = [module.vpc.security_group_id]
#   tags                  = var.tags

#   providers = {
#     aws            = aws
#     databricks.mws = databricks.mws
#   }
# }

# ####### EKS section  ##############

# module "eks" {  
#   source = "./modules/eks"
#   cluster_name = var.cluster_name
#   kubernetes_version = var.kubernetes_version
#   vpc_id = var.vpc_id
#   subnet_ids = var.subnet_ids
#   instance_types = var.instance_types
#   tags = var.tags
# }