####### S3 section  ##############
s3_bucket_name   = "mlpn-delta-lake-s3bucket-2026"
s3_bucket_region = "eu-north-1"
s3_bucket_prefixes = [
  "tfstate/",
  "delta-lake/",
  "raw/",
  "tmp/",
]

####### ECR section  ##############
ecr_name         = "mlpn-ecr-2026"
ecr_mutabability = "MUTABLE"

# ####### vpc section  ##############
# vpc_prefix     = "mlpn-dbx-dev"
# vpc_cidr_block = "10.4.0.0/16"
# # databricks_account_id = ""  ### This will pass as env variable like $env:TF_VAR_databricks_account_id="<your account id from databricks console>" 
# tags = {
#   Environment = "dev"
#   Project     = "AWS-Databricks-Terraform"
# }
