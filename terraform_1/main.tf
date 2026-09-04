# provider "aws" {
#     region = var.aws_region
# }
# locals {
#     name_tag = var.instance_type == "t3.micro" ? "Micro instance" : "Standard Instance"
# }
# resource "aws_instance" "my-server" {
#     ami = var.ami_id
#     instance_type = var.instance_type
#     tags = {
#       Name = local.name_tag
#     }
# }
# provider "aws" {
#     region = "eu-north-1"
# }
# module "instance" {
#     source = "./ec2_modules"
#     ami = "ami-0930f12db303154e9"
#     name = "ec2_instance"
#     instance_type  = "t3.micro"
# }
provider "aws" {
    region = var.aws_region
}
locals {
    name_tag = var.instance_type == "t3.micro" ? "Micro instance" : "Standard Instance"
}
resource "aws_instance" "my-server" {
    ami = var.ami_id
    instance_type = var.instance_type
    tags = {
      Name = "Ec2-${terraform.workspace}"
      Environment = "terraform.workspace"
    }
}