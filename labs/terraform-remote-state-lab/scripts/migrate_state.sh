#!/bin/bash

echo "State Migration Script"
echo "This script demonstrates how to migrate state between backends"

# Create a local backend configuration for comparison
cat > backend_local.tf << 'LOCALEOF'
terraform {
  backend "local" {
    path = "./terraform.tfstate.local"
  }
}
LOCALEOF

echo "To migrate from remote to local backend:"
echo "1. Replace backend.tf with backend_local.tf"
echo "2. Run: terraform init -migrate-state"
echo "3. Confirm the migration when prompted"

echo "To migrate back to remote backend:"
echo "1. Replace backend_local.tf with the original backend.tf"
echo "2. Run: terraform init -migrate-state"
echo "3. Confirm the migration when prompted"

echo "Migration script prepared. Use with caution in production!"
