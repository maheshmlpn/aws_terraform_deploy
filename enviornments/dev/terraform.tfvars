s3_bucket_name   = "mlpn-delta-lake-s3bucket-2026"
s3_bucket_region = "eu-north-1"
s3_bucket_prefixes = [
  "tfstate/",
  "delta-lake/",
  "raw/",
  "tmp/",
]

ecr_name   = "mlpn-ecr-2026"
ecr_mutabability = "MUTABLE"