variable "ami_id" {
    type = string
    description = "give you ami_id or os image id given in aws"
}
variable "instance_type" {
    description = "which type instance want to create like t2.micro ,t3.micro,t2.small"
    type = string
}
variable "aws_region" {
    type = string
    description = "in which aws region you want to create instance"

}
variable "instance_name" {
    description = "give your instance a name"
    type = string
}
variable "key_name" {
    type = string
    description = "give you key pair name by which you can acces your instance"
}