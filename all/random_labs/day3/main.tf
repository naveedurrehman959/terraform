provider "aws" {
  region = var.aws_region
}
resource "aws_vpc" "custom"{
  cidr_block = var.vpc_cidr
}
  tags = {
    Name = "terramform-vpc"
  }
}
resource "aws_subnet" "public_subnet" {
  vpc_id = aws_vpc.main_vpc.id
  cidr_block = var.subnet_cidr
  availability_zone = var.availability_zone
  map_public_ip_on_launch = true
  tags  = {
    Name = "public_subnet"
  }
}
recource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main_vpc.id
  tags = {
    Name = "terraform-igw"
  }
resource "aws_route_table" "public_rt" {
  vpc_ip = aws_vpc.main_vpc.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = "aws_internet_gateway.igw.id
  tags = {
    Name  "public_rout-table"
  }
}

  
