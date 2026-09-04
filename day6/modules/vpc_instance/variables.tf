variable "vps_cidr_block" {
    description = "cidr_block values like 10.0.0.0/16"
    type = string
}
variable "subnet_cidr_block" {
    description = "cidr_block values like 10.0.0.0/16"
    type = string
}
variable "availability_zone {
    description = "in which zone you want to create "
    type = string
}
variable "subnet_name" {
    description = "give subnet a specific name"
    type = string
}
variable "aws_region" {
    description = "give specific region name"
    type = string
}