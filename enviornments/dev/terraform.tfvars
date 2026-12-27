####### S3 section  ##############
s3_bucket_name   = "mlpn-delta-lake-s3bucket-2026"
s3_bucket_region = "eu-north-1"
s3_bucket_prefixes = [
  "tfstate/",
  "delta-lake/",
  "raw/",
  "tmp/",
]

# ####### ECR section  ##############
# ecr_name         = "mlpn-ecr-2026"
# ecr_mutabability = "MUTABLE"

# ####### vpc section  ##############
# vpc_prefix                  = "mlpn-dbx-dev"
# vpc_cidr_block              = "10.4.0.0/16"
# databricks_workspace_name   = "mlpn-dbx-dev"
# databricks_root_bucket_name = "mlpn-delta-lake-s3bucket-2026-dbx-root"
# tags = {
#   Environment = "dev"
#   Project     = "AWS-Databricks-Terraform"
# }

####### EKS section  ##############

# cluster_name = "mlpn-eks-aws-cluster"
# vpc_id = "vpc-0bdbcc673321942c7"
# subnet_ids         = ["subnet-0ed7c526d8d01cd2b", "subnet-0996e25a8164c9eea"]
# # Using free available cluster
# instance_types     = ["c7i-flex.large"]