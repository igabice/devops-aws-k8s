provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "tasks-1"
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  }
}
