variable "ecr_name" {
  description = "Name of ECR or elastic container registry"
  type        = string
}

variable "ecr_mutabability" {
  description = "ECR mutability"
  type        = string

  validation {
    condition     = contains(["MUTABLE", "IMMUTABLE", "IMMUTABLE_WITH_EXCLUSION", "MUTABLE_WITH_EXCLUSION"], var.ecr_mutabability)
    error_message = "Valid values for var: ecr_mutabability are (MUTABLE, IMMUTABLE, IMMUTABLE_WITH_EXCLUSION or MUTABLE_WITH_EXCLUSION)."
  } 
}
