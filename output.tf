output "bucket_name" {
  description = "The name of the S3 bucket"
  value       = aws_s3_bucket.delta_lake_bucket.id
}

output "bucket_arn" {
  description = "The ARN of the S3 bucket (useful for IAM policies)"
  value       = aws_s3_bucket.delta_lake_bucket.arn
}

output "bucket_prefixes" {
  description = "The configured top-level prefixes in the S3 bucket"
  value       = sort(tolist(var.s3_bucket_prefixes))
}

output "delta_container_prefix" {
  description = "The Delta Lake prefix in the bucket"
  value       = aws_s3_object.bucket_prefixes["delta-lake/"].key
}

output "delta_lake_s3a_uri" {
  description = "The full S3A URI path to use in Spark or Databricks"
  value       = "s3a://${aws_s3_bucket.delta_lake_bucket.id}/${aws_s3_object.bucket_prefixes["delta-lake/"].key}"
}