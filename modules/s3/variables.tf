variable "bucket_name" {
  description = "The name of the S3 bucket to create."
  type        = string
}

variable "bucket_prefixes" {
  description = "S3 prefixes to create in the bucket."
  type        = list(string)
}
