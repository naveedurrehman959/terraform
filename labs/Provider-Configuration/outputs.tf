# Output the bucket name
output "bucket_name" {
  description = "Name of the created S3 bucket"
  value       = aws_s3_bucket.lab_bucket.bucket
}

# Output the bucket ARN
output "bucket_arn" {
  description = "ARN of the created S3 bucket"
  value       = aws_s3_bucket.lab_bucket.arn
}

# Output the bucket region
output "bucket_region" {
  description = "Region where the S3 bucket was created"
  value       = aws_s3_bucket.lab_bucket.region
}

# Output the bucket domain name
output "bucket_domain_name" {
  description = "Domain name of the S3 bucket"
  value       = aws_s3_bucket.lab_bucket.bucket_domain_name
}
