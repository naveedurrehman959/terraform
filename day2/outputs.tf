output "eu-north_instance-ip" {
    value = aws_instance.my-server-2.public_ip
}
output "us-east-instance-pub-ip" {
    value = aws_instance.my-server.public_ip  
}