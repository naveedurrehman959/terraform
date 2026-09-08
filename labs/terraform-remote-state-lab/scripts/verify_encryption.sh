#!/bin/bash

source ../bucket_info.env

echo "Verifying state file encryption..."

# Check bucket encryption configuration
echo "S3 Bucket Encryption Configuration:"
aws s3api get-bucket-encryption --bucket $S3_BUCKET_NAME

# Check if state file is encrypted
echo "State file encryption status:"
aws s3api head-object --bucket $S3_BUCKET_NAME --key infrastructure/terraform.tfstate --query 'ServerSideEncryption'

# Verify bucket versioning is enabled
echo "Bucket versioning status:"
aws s3api get-bucket-versioning --bucket $S3_BUCKET_NAME

echo "Encryption verification completed."
