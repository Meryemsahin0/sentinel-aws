provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "SENTINEL-AWS"
      Environment = var.environment
      ManagedBy   = "Terraform"
      Purpose     = "Secure-Infrastructure"
    }
  }
}