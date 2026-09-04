  
# module "ec2_instance" {
#     source = "./modules/ec2_instance"
#     ami_id = var.ami_id
#     instance_type = var.instance_type
#     # aws_region = "us-east-1"
#     instance_name = var.instance_name
#     key_name = var.key_names

# module "ec2_instance" {
#     source = "./modules/ec2_instance"
#     ami_id = "ami-081b0a6eac00b4f53"
#     instance_type = "t3.micro"
#     aws_region = "us-east-1"
#     instance_name = "new-tfvars-instance"
#     key_name = "terraform-kp"
# }
provider "aws" {
    region = "eu-north-1"
}
module "aws_vpc" {
    source = "./modules/aws_vpc"
    cidr_block = "172.31.0.0/16"
}