variable "s3_bucket_name" {
    description = "The name of the S3 bucket to create."
    type        = string
}

variable "s3_bucket_region" {
    description = "The AWS region where the S3 bucket will be created."
    type        = string
    default     = "eu-west-1"
}

variable "s3_bucket_container" {
    description = "The prefix/folder for the Delta Lake container."
    type        = string
    default     = "delta-lake/"
}