provider "aws" {
  region = var.s3_bucket_region
}

provider "databricks" {
}

# provider "databricks" {
#   alias      = "mws"
#   host       = "https://databricks.com"
#   account_id = var.databricks_account_id
# }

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

module "ecr" {
  source           = "./modules/ecr"
  ecr_name         = var.ecr_name
  ecr_mutabability = var.ecr_mutabability
}


####### vpc section  ##############

# module "vpc" {
#   source                = "./modules/vpc"
#   prefix                = var.vpc_prefix
#   cidr_block            = var.vpc_cidr_block
#   databricks_account_id = var.databricks_account_id
#   tags                  = var.tags

#   providers = {
#     databricks.mws = databricks.mws
#   }
# }
