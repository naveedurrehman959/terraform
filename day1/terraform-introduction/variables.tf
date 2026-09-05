variable "aws_region" {
  description = "in which region you are going to create instance"
  type        = string
  default     = "us-east-1"
}
variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "AWS Key Pair name for EC2 access"
  type        = string
  default     = "terraform-kp"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}
