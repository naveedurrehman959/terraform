#!/bin/bash

echo "Testing Terraform state locking..."

# Start a long-running terraform operation in background
terraform plan -detailed-exitcode &
PLAN_PID=$!

# Wait a moment for the lock to be acquired
sleep 2

# Try to run another terraform command (should fail due to lock)
echo "Attempting second terraform operation (should fail)..."
timeout 10 terraform plan

# Wait for the first operation to complete
wait $PLAN_PID

echo "First operation completed. Lock should be released."

# Try the second operation again (should succeed now)
echo "Attempting second terraform operation again (should succeed)..."
terraform plan

echo "State locking test completed."
