provider "aws" {
  region = "eu-north-1"
}
resource "aws_instance" "my-server" {
  ami = "ami-07b8fb6bd3e9627a6"
  instance_type = "t3.micro"
  key_name = "new-key"
  subnet_id = "subnet-0365d2c99baea72c3"
}