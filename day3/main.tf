provider "aws" {
    region = "us-east-1" 
}
resource "aws_instance" "new_instance" {
  ami = "ami-081b0a6eac00b4f53"
  instance_type = "t3.micro" 
  tags = {
    Name = "my-instance"
  }
}
# resource "aws_vpc" "main" {
#   cidr_block = "10.0.0.0/16"
#   tags = {
#     Name = "new-custom-vpc"
#   }
# }aws