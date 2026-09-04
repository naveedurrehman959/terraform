module "vpc_cretion" {
    source = "./modules/vpc_instance"
    vps_cidr_block = ""
    subnet_cidr_block = ""
    availability_zone = ""
    subnet_name = ""
    aws_region = ""
}
module "ec2_instance" {
    source = "./modules/ec2_instance"
    ami_id = ""
    instance_name = ""
    instance_type = ""
    instance_type = lookup(var.instance_type, terraform.workspace, "t2.micro")
}
