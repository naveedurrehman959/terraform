#!/bin/bash

source ../bucket_info.env

echo "Monitoring Terraform state changes..."

# Function to get state file info
get_state_info() {
    aws s3api head-object --bucket $S3_BUCKET_NAME --key infrastructure/terraform.tfstate --query '{LastModified:LastModified,ETag:ETag,Size:ContentLength}' 2>/dev/null || echo "State file not found"
}

# Get initial state
echo "Initial state file info:"
INITIAL_STATE=$(get_state_info)
echo $INITIAL_STATE

# Make a small change to trigger state update
echo "Making infrastructure change..."
terraform apply -auto-approve

# Check state after change
echo "State file info after change:"
UPDATED_STATE=$(get_state_info)
echo $UPDATED_STATE

# Compare states
if [ "$INITIAL_STATE" != "$UPDATED_STATE" ]; then
    echo "State file has been updated successfully!"
else
    echo "No changes detected in state file."
fi

# Show version history
echo "State file version history:"
aws s3api list-object-versions --bucket $S3_BUCKET_NAME --prefix infrastructure/terraform.tfstate --query 'Versions[*].{Key:Key,VersionId:VersionId,LastModified:LastModified,Size:Size}' --output table

echo "Monitoring completed."
