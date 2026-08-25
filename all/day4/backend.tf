#terraform {
# backend "s3" {
#   bucket = "new_bucket_server"
#   key = "terraform.tfstate"
#   region = "us-east-1"
#   encrypt = true
#   dynamodb_table = "terreform-lock"
# }
#}
