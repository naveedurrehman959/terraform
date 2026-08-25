provider "aws" {
  region = "us-east-1"
}
resource "aws_instance" "new_server" {
    ami = "ami-0c7217cdde317cfec"
    instance_type = "t2.micro"
    key_name = "you"
  
}
resource "aws_s3_bucket" "new_s3" {
    bucket = "new-bucket-server"
  
}
resource "aws_dynamodb_table" "my_db_mngmnt" {
    name = "terraform-lock"
    billing_mode = "PAY_PER_REQUEST"
    hash_key = "LockID"
    attribute {
      name = "LockID"
      type = "S"
    }
  
}
