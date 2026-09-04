terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "~>5.92"
    }
  }
  required_version = "~>1.2"
}
provider "aws" {
    region = "eu-north-1"
  
}
resource "aws_vpc" "custom_vpc" {
  cidr_block = "192.168.0.0/16"
}