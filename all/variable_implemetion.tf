variable "instance_type" {
  desc = " which type of instance you needed like t3 t2"
  type = string
  default = "t2.micro"
}
variable "ami_id" {
  desc = "what is you ami id"
  type = string
}
provider "aws"  {
  region = "us-east-1"
}
resource "aws_instance" "example" {
  ami = var.ami_id
  instance_type = var.instance_type
}
output "public_ip" {
  desc = " what output you want to get"
  value = aws_instance.example_instance.public_ip
}
