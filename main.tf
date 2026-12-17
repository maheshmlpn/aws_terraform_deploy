provider "aws" {
  region = var.s3_bucket_region # London (change to your preferred region)
}

# 1. Create the S3 Bucket (equivalent to Azure Storage Account)
resource "aws_s3_bucket" "delta_lake_bucket" {
  bucket = var.s3_bucket_name # Must be globally unique

  lifecycle {
    prevent_destroy = true
  }
}

# 2. Enable Versioning (Crucial for Delta Lake time-travel & recovery)
resource "aws_s3_bucket_versioning" "delta_lake_versioning" {
  bucket = aws_s3_bucket.delta_lake_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}

# 3. Enable Default Encryption (Recommended best practice)
resource "aws_s3_bucket_server_side_encryption_configuration" "delta_lake_encryption" {
  bucket = aws_s3_bucket.delta_lake_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# 4. Block all public access
resource "aws_s3_bucket_public_access_block" "delta_lake_public_access" {
  bucket = aws_s3_bucket.delta_lake_bucket.id

  block_public_acls =  true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# 5. Create the configured top-level prefixes
resource "aws_s3_object" "bucket_prefixes" {
  for_each = toset(var.s3_bucket_prefixes)

  bucket = aws_s3_bucket.delta_lake_bucket.id
  key    = each.value
}

moved {
  from = aws_s3_object.delta_container
  to   = aws_s3_object.bucket_prefixes["delta-lake/"]
}