variable "ami_id" {
    description = "your instance image"
    type = string  
}
variable "instance_name" {
    description = "your instance image"
    type = string  
}
variable "instance_type" {
    description = "your instance type like t3 t2.micro ,larg"
    type = string  
}
variable "key_name" {
    description = "your instance image"
    type =map (string)
    default {
      "dev" = "t2.micro"
      "stage" = "t2.medium"
      "prod" = "t2.xlarge"
    }
}
