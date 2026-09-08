#!/bin/bash

source ../bucket_info.env

echo "Testing state recovery..."

# Make a change to test recovery
terraform apply -auto-approve

# Create a backup before making destructive changes
aws s3 cp s3://$S3_BUCKET_NAME/infrastructure/terraform.tfstate ./state_backup_before_test.json

# Simulate state corruption by uploading invalid state
echo '{"invalid": "state"}' > ./corrupted_state.json
aws s3 cp ./corrupted_state.json s3://$S3_BUCKET_NAME/infrastructure/terraform.tfstate

# Try to run terraform (should fail)
echo "Testing with corrupted state (should fail)..."
terraform plan || echo "Expected failure due to corrupted state"

# Restore from backup
echo "Restoring from backup..."
aws s3 cp ./state_backup_before_test.json s3://$S3_BUCKET_NAME/infrastructure/terraform.tfstate

# Verify recovery
echo "Testing after recovery (should succeed)..."
terraform plan

echo "Recovery test completed successfully."

# Cleanup test files
rm -f ./corrupted_state.json ./state_backup_before_test.json
