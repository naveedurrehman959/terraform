provider "aws" {
  region = "us-east-1"
}
provider = "azurerm" {
  subscription_id = " your azure subscription id"
  client_id = "you azure client id"
  client_secret = "your azure client secret"
  tenant_id = "tenant_id"
}
resource "aws_instance" "example" {
  ami = ""
  instance_type = "t2.micro"
}
resouce "azurerm_virtual_machine" {
  name = ""
  location= "eastus"
  size = "standard_A1"
}
