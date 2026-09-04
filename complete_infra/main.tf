 provider "aws" {
    region = "eu-north-1"
}
resource "aws_vpc" "my_costum_vpc" {
  cidr_block = var.aws_cidr_id
  tags = {
    Name = "tf_vpc"
  }
}
resource "aws_subnet" "pub_subnet" {
  vpc_id = aws_vpc.my_costum_vpc.id
  cidr_block = "10.0.0.0/24"
  availability_zone = "eu-north-1a"
  map_public_ip_on_launch = true
  tags = {
    Name = "tf_subnet"
  }
}
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.my_costum_vpc.id
}
resource "aws_route_table" "RT" {
  vpc_id = aws_vpc.my_costum_vpc.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
  
}
resource "aws_route_table_association" "rta" {
  subnet_id = aws_subnet.pub_subnet.id
  route_table_id = aws_route_table.RT.id
}

resource "aws_security_group" "sg" {
  vpc_id = aws_vpc.my_costum_vpc.id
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
resource "aws_instance" "tf-instance" {
  ami = "ami-0aba19e56f3eaec05"
  key_name = "new-key"
  instance_type = "t3.micro"
  subnet_id = aws_subnet.pub_subnet.id
  #vpc_id = aws_vpc.my_costum_vpc.id
  vpc_security_group_ids = [aws_security_group.sg.id]

  tags = {
    Name = "new-ec2_instance"
  }
}
resource "aws_s3_bucket" "mian" {
  bucket = "naveed-terraform-lab-2026-947382"
  tags = {
    Name = "my-s3-bucket-terraform-xyz-3485"
  }
  
}
resource "aws_dynamodb_table" "terraform_lock" {
  name = "terraform_lock"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key = "LockID"
  attribute {
    name = "LockID"
    type = "S"
  }
  
}