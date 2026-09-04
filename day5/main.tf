resource "aws_instance" "my-instance" {
  ami = "ami-081b0a6eac00b4f53"
  instance_type = "t3.micro"
  tags = {
    Name = "new_instance"
  }
}
# resource "aws_s3_bucket" "my_bucket" {
#     bucket = "my_terraform-testing-bucket"
#     # tags = {
#     #   Name = "terraform-statefile-bucket"
#     #   Environment = "Dev"
#     # }
# }

# resource "aws_dynamodb_table" "terraform_lock" {
# #   provider         = aws.main
#   name             = "state_file table"
#   hash_key         = "LockID"
#   billing_mode     = "PAY_PER_REQUEST"
# #   stream_enabled   = true
# #   stream_view_type = "NEW_AND_OLD_IMAGES"

#   attribute {
#     name = "LockID"
#     type = "S"
#   }
# }