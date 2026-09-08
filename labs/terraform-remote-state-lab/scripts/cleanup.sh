#!/bin/bash

source ../bucket_info.env

echo "Starting cleanup process..."

# Navigate to main infrastructure directory
cd ~/terraform-remote-state-lab/main-infrastructure

# Destroy main infrastructure
echo "Destroying main infrastructure..."
terraform destroy -auto-approve

# Navigate to backend setup directory
cd ~/terraform-remote-state-lab/backend-setup

# Empty S3 bucket before destroying (required for bucket deletion)
echo "Emptying S3 bucket..."
aws s3 rm s3://$S3_BUCKET_NAME --recursive

# Delete all versions of objects in the bucket
echo "Deleting all object versions..."
aws s3api list-object-versions --bucket $S3_BUCKET_NAME --query 'Versions[].{Key:Key,VersionId:VersionId}' --output text | while read key version; do
    if [ "$key" != "None" ] && [ "$version" != "None" ]; then
        aws s3api delete-object --bucket $S3_BUCKET_NAME --key "$key" --version-id "$version"
    fi
done

# Delete all delete markers
aws s3api list-object-versions --bucket $S3_BUCKET_NAME --query 'DeleteMarkers[].{Key:Key,VersionId:VersionId}' --output text | while read key version; do
    if [ "$key" != "None" ] && [ "$version" != "None" ]; then
        aws s3api delete-object --bucket $S3_BUCKET_NAME --key "$key" --version-id "$version"
    fi
done

# Destroy backend infrastructure
echo "Destroying backend infrastructure..."
terraform destroy -auto-approve

# Clean up local files
echo "Cleaning up local files..."
cd ~/terraform-remote-state-lab
rm -rf terraform-state-backups/
rm -f bucket_info.env

echo "Cleanup completed successfully!"
