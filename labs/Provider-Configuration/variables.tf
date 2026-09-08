# AWS Region Variable
variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}

# S3 Bucket Name Variable
variable "bucket_name" {
  description = "Name of the S3 bucket to create"
  type        = string
  default     = "my-terraform-lab-bucket"
}

# Environment Tag Variable
variable "environment" {
  description = "Environment name for resource tagging"
  type        = string
  default     = "lab"
}
