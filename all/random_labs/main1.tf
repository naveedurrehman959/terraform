provider "aws" {
  region = "us-east-1"
}
resource "aws_instance" "example" {
  ami = "ami_id"
  instance_type = t2.micro
}
tags  {
  Name = " terraform-server"
 }
}

