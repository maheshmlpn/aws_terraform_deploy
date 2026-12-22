resource "aws_ecr_repository" "ecr_custom_images" {
  name                 = var.ecr_name
  image_tag_mutability = var.ecr_mutabability

  image_scanning_configuration {
    scan_on_push = false
  }
}