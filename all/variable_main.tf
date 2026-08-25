variable "example_var" {
  desc = " an example input variable"
  type = string
{

resouce "aws_ec2_instance "example" {
  name = var.example_var
}

output "example_output" {
  desc = "given output resources"
  value = resource.aws_ec2_instance.public.ip.id
}

