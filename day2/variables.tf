variable "ami_us-east-1-id" {
    description = "instance information"
    type = string
    default = "ami-081b0a6eac00b4f53"
}
variable "ami_eu-north-1-id" {
    description = "instance information"
    type = string
    default = "ami-07b8fb6bd3e9627a6"
}
variable "instance_type" {
    type = string
    default = "t3.micro"
}
variable "key_name-eu-north-1" {
    type = string
    default = "new-key"
}
variable "key_name-us-east-1" {
    type = string
    default = "terraform-kp"
}
variable "instance_name" {
    type = string
    default = "new-instance"
  
}