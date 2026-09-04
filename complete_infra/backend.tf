terraform {
  backend "s3" {
    bucket = "naveed-terraform-lab-2026-947382"
    key = "aws/terraform.statefile"
    region = "eu-north-1"
    use_lockfile = true
  }
}