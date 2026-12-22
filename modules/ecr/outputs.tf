output "ecr_name" {
  description = "Name of ECR or elastic container registry"
  value       = aws_ecr_repository.ecr_custom_images.id
}

output "ecr_arn" {
  description = "The ARN of the ecr (useful for IAM policies)"
  value       = aws_ecr_repository.ecr_custom_images.arn
}

output "ecr_registry_id" {
  description = "registry id of the ecr"
  value       = aws_ecr_repository.ecr_custom_images.registry_id
}

output "ecr_repository_url" {
  description = "repository url of the ecr"
  value       = aws_ecr_repository.ecr_custom_images.repository_url
}

