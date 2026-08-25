provider "aws" {
  region = "us-east-1"
  alias = "us-east-1"
}
provider "aws" {
  region = "us-west-1"
  alias = "us-west-1"
}
resouce "aws_instance" "new" {
  ami = "ami_id"
  instance_type = "t2.micro"
  provider = aws.us-east-1"
}
resouce "aws_innstance" "new2" {
  ami = "ami_id"
  instance_type = "t2.micro"
  provider = "aws.us-west-1"
}

