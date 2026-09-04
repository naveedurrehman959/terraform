resource "aws_vpc" "terraform-vpc" {
    cidr_block = var.vps_cidr_block
    tags = {
        Name = var.aws_vpc_name
    }  
}
resource "aws_subnet" "terraform_subnet" {
    cidr_block =   var.subnet_cidr_block
    vpc_id = aws_vpc.terraform-vpc.id
    availability_zone = var.availability_zone
    map_public_ip_on_launch = true
    tags = {
      Name = var.subnet_name
    }
}
resource "aws_internet_gateway" "igw" {
    vpc_id = aws_vpc.terraform-vpc.id
    tags = {
      Name = "igw"
    }
}
resource "aws_route_table" "RT" {
    vpc_id = aws_vpc.terraform-vpc.id
    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.igw.id
    tags = {
        Name = "RT"
    } 
}
resource "aws_route_table_association" "RTa" {
    subnet_id = aws_subnet.terraform_subnet.id
    route_table_id = aws_route_table.RT.id
    tags = {
        Name = "RTA"
    }
}
resource "aws_security_group" "Sg" {
    vpc_id = aws_vpc.terraform-vpc.id
    ingress {
      description = "https"
      from_port = 443
      to_port = 443
      protocol = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
    ingress {   
      description = "ssh"
      from_port = 22
      to_port = 22
      protocol = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
    ingress {   
      description = "http"
      from_port = 80
      to_port = 80
      protocol = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
    egress {
      description = "allow all"
      from_port = 0
      to_port = 0
      protocol = "-1"
      cidr_blocks = ["0.0.0.0/0"]
    }
    tags = {
      Name = "costum_sg"
    }
}
