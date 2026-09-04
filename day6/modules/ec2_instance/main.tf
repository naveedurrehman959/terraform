resource "aws_instance" "my-server" {
    ami = var.ami_id
    instance_type = var.instance_type
    key_name = var.key_name
    tags = {
        Name = var.instance_name
    }
}
