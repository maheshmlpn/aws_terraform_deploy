terraform {
  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.44"
    }

    databricks = {
      source                = "databricks/databricks"
      version               = "~> 1.0"
      # configuration_aliases = [databricks.mws]
    }
  }

  backend "s3" {}
}