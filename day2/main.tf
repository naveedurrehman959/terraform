resource "aws_instance" "my-server" {
  ami = var.ami_us-east-1-id
  instance_type = var.instance_type
  key_name = var.key_name-us-east-1
  provider = aws.us-east-1
  tags = {
    Name = var.instance_name
  }
}

resource "aws_instance" "my-server-2" {
  ami = var.ami_eu-north-1-id
  instance_type = var.instance_type
  key_name = var.key_name-eu-north-1
  provider = aws.eu-north-1
  tags = {
    Name = "my-instance"
  }
}