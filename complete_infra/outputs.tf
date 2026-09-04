output "vpc_id" {
    value = aws_vpc.my_costum_vpc.id
}
output "subnet_id" {
    value = aws_subnet.pub_subnet.id
  
}
output "ec2_instance_pub_ip" {
    value = aws_instance.tf-instance.public_ip
}