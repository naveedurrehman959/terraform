resouce "aws_vpc" {
  cidr_block = var.cidr
}
resouce "aws_subnet" "sub1" {
  vpc_id
  cidr_block
  availability_zone=
  map_public_ip_on_launch 
}

resouce "aws_subnet" "sub2" { 
  vpc_id = "dfjsfsdklfjj23"
  availability_zone = 
  cidr_block = 
  map_public_ip_on_launch =

