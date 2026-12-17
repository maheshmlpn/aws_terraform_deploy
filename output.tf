output "bucket_name" {
  description = "The name of the S3 bucket"
  value       = aws_s3_bucket.delta_lake_bucket.id
}

output "bucket_arn" {
  description = "The ARN of the S3 bucket (useful for IAM policies)"
  value       = aws_s3_bucket.delta_lake_bucket.arn
}

output "delta_container_prefix" {
  description = "The top-level folder prefix acting as the container"
  value       = aws_s3_object.delta_container.key
}

output "delta_lake_s3a_uri" {
  description = "The full S3A URI path to use in Spark or Databricks"
  value       = "s3a://${aws_s3_bucket.delta_lake_bucket.id}/${aws_s3_object.delta_container.key}"
}