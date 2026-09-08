# Terraform Lab 3: AWS Provider Configuration

A beginner-friendly Terraform lab focused on configuring the AWS provider, securely authenticating with AWS, and provisioning an Amazon S3 bucket using Infrastructure as Code.

## 📌 Lab Overview

In this lab, you will learn how Terraform communicates with AWS through the AWS provider and how to configure AWS credentials using environment variables.

You will build a small Terraform project that creates an S3 bucket with:

- S3 bucket versioning
- Server-side encryption
- Public access blocking
- Resource tags
- Terraform outputs

You will also practice the standard Terraform workflow:

`init → validate → fmt → plan → apply → verify → destroy`

## 🎯 Learning Objectives

By completing this lab, you will learn how to:

- Configure the AWS provider in Terraform
- Configure AWS credentials using environment variables
- Define Terraform provider and version requirements
- Use Terraform variables and `terraform.tfvars`
- Provision an AWS S3 bucket
- Enable S3 versioning
- Configure server-side encryption
- Block public access
- Use Terraform outputs
- Inspect Terraform state
- Modify infrastructure and apply changes
- Destroy Terraform-managed resources safely

## 🛠️ Prerequisites

Before starting, you should have:

- Basic cloud computing knowledge
- Basic Linux command-line knowledge
- Basic understanding of AWS
- Basic understanding of Amazon S3
- A working AWS account with appropriate IAM permissions
- Terraform installed on a Linux machine

AWS CLI is optional but recommended for verifying AWS credentials.

## 📁 Project Structure

```text
terraform-provider-lab/
├── provider.tf
├── variables.tf
├── terraform.tfvars
├── main.tf
├── outputs.tf
├── aws-credentials.sh
└── README.md
```

### File Responsibilities

| File | Purpose |
|---|---|
| `provider.tf` | Configures Terraform and the AWS provider |
| `variables.tf` | Defines reusable input variables |
| `terraform.tfvars` | Provides values for the variables |
| `main.tf` | Defines the S3 infrastructure |
| `outputs.tf` | Displays important resource information |
| `aws-credentials.sh` | Sets AWS credential environment variables |
| `README.md` | Documents the lab |

## 🚀 Step 1: Install Terraform

Update the package list and install the required packages:

```bash
sudo apt update
sudo apt install -y gnupg software-properties-common curl
```

Install Terraform using the HashiCorp repository:

```bash
curl -fsSL https://apt.releases.hashicorp.com/gpg | sudo apt-key add -

sudo apt-add-repository "deb [arch=amd64] https://apt.releases.hashicorp.com $(lsb_release -cs) main"

sudo apt update
sudo apt install terraform
```

Verify the installation:

```bash
terraform version
```

## 🔧 Step 2: Install AWS CLI

AWS CLI is optional but useful for verifying your AWS identity.

```bash
sudo apt install awscli -y
```

Verify:

```bash
aws --version
```

## 🔐 Step 3: Configure AWS Credentials

Create the project directory:

```bash
mkdir ~/terraform-provider-lab
cd ~/terraform-provider-lab
```

Create the credential script:

```bash
nano aws-credentials.sh
```

Add your credentials:

```bash
#!/bin/bash

export AWS_ACCESS_KEY_ID="your-access-key-here"
export AWS_SECRET_ACCESS_KEY="your-secret-key-here"
export AWS_DEFAULT_REGION="us-east-1"

echo "AWS credentials have been set as environment variables"
echo "Region: $AWS_DEFAULT_REGION"
```

Make the script executable:

```bash
chmod +x aws-credentials.sh
```

Load the variables:

```bash
source ./aws-credentials.sh
```

Verify the region:

```bash
echo "$AWS_DEFAULT_REGION"
```

If AWS CLI is installed, verify the AWS identity:

```bash
aws sts get-caller-identity
```

> ⚠️ **Security:** Never commit real AWS credentials to GitHub. Do not store access keys directly inside Terraform configuration files.

## ⚙️ Step 4: Configure the AWS Provider

Create `provider.tf`:

```hcl
terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}
```

The `required_providers` block tells Terraform which provider to install, while the `provider` block configures how Terraform uses AWS.

## 📦 Step 5: Define Variables

Create `variables.tf`:

```hcl
variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}

variable "bucket_name" {
  description = "Name of the S3 bucket to create"
  type        = string
  default     = "my-terraform-lab-bucket"
}

variable "environment" {
  description = "Environment name for resource tagging"
  type        = string
  default     = "lab"
}
```

Variables make the Terraform configuration reusable and easier to customize.

## 📝 Step 6: Set Variable Values

Create `terraform.tfvars`:

```hcl
aws_region  = "us-east-1"
bucket_name = "terraform-lab-bucket-12345"
environment = "development"
```

> 💡 S3 bucket names must be globally unique. Change `bucket_name` if the name is already taken.

## 🪣 Step 7: Create the S3 Bucket

Create `main.tf`:

```hcl
resource "aws_s3_bucket" "lab_bucket" {
  bucket = var.bucket_name

  tags = {
    Name        = var.bucket_name
    Environment = var.environment
    Purpose     = "Terraform Lab"
    CreatedBy   = "Terraform"
  }
}

resource "aws_s3_bucket_versioning" "lab_bucket_versioning" {
  bucket = aws_s3_bucket.lab_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "lab_bucket_encryption" {
  bucket = aws_s3_bucket.lab_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "lab_bucket_pab" {
  bucket = aws_s3_bucket.lab_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
```

### What This Creates

Terraform will manage:

1. S3 bucket
2. S3 bucket versioning
3. S3 server-side encryption
4. S3 public access block

## 📤 Step 8: Configure Outputs

Create `outputs.tf`:

```hcl
output "bucket_name" {
  description = "Name of the created S3 bucket"
  value       = aws_s3_bucket.lab_bucket.bucket
}

output "bucket_arn" {
  description = "ARN of the created S3 bucket"
  value       = aws_s3_bucket.lab_bucket.arn
}

output "bucket_region" {
  description = "Region where the S3 bucket was created"
  value       = aws_s3_bucket.lab_bucket.region
}

output "bucket_domain_name" {
  description = "Domain name of the S3 bucket"
  value       = aws_s3_bucket.lab_bucket.bucket_domain_name
}
```

## ▶️ Step 9: Initialize Terraform

Load your AWS credentials:

```bash
source ./aws-credentials.sh
```

Initialize Terraform:

```bash
terraform init
```

Terraform downloads the required AWS provider and initializes the working directory.

## ✅ Step 10: Validate the Configuration

```bash
terraform validate
```

Expected result:

```text
Success! The configuration is valid.
```

## 🧹 Step 11: Format the Terraform Code

```bash
terraform fmt
```

This formats your Terraform files consistently.

## 🔍 Step 12: Review the Execution Plan

```bash
terraform plan
```

Review the plan before making changes.

You should see Terraform preparing to create:

- 1 S3 bucket
- 1 versioning configuration
- 1 encryption configuration
- 1 public access block

## 🚀 Step 13: Apply the Infrastructure

```bash
terraform apply
```

When Terraform asks for confirmation, enter:

```text
yes
```

Terraform will create the S3 infrastructure in AWS.

## 🔎 Step 14: Verify the Deployment

Show the current Terraform state:

```bash
terraform show
```

List managed resources:

```bash
terraform state list
```

Display outputs:

```bash
terraform output
```

Inspect the S3 bucket:

```bash
terraform state show aws_s3_bucket.lab_bucket
```

## 🔄 Step 15: Make a Configuration Change

Add another tag to the S3 bucket:

```hcl
tags = {
  Name         = var.bucket_name
  Environment  = var.environment
  Purpose      = "Terraform Lab"
  CreatedBy    = "Terraform"
  LastModified = "2024"
}
```

Then review and apply the change:

```bash
terraform plan
terraform apply
```

This demonstrates the Terraform workflow of changing configuration and allowing Terraform to determine the required infrastructure update.

## 🧹 Step 16: Destroy the Infrastructure

When you finish the lab, remove the resources:

```bash
terraform destroy
```

Confirm with:

```text
yes
```

Then verify the state:

```bash
terraform show
```

## 🛠️ Troubleshooting

### Authentication Error

Check whether the AWS environment variables are available:

```bash
echo "$AWS_ACCESS_KEY_ID"
echo "$AWS_SECRET_ACCESS_KEY"
```

Reload the credentials:

```bash
source ./aws-credentials.sh
```

You can also verify your AWS identity:

```bash
aws sts get-caller-identity
```

### S3 Bucket Name Already Exists

S3 bucket names are globally unique.

Change the name in:

```text
terraform.tfvars
```

For example:

```hcl
bucket_name = "terraform-lab-your-unique-name"
```

### Permission Denied

Make sure the AWS identity being used has permissions required to create and manage the S3 resources used in this lab.

### Terraform State Issues

Reinitialize the working directory if necessary:

```bash
rm -rf .terraform
terraform init
```

> Note: `terraform refresh` is an older workflow command. For modern Terraform workflows, use `terraform plan -refresh-only` when you specifically need to review refresh-only changes.

## 🔑 Key Terraform Concepts

### Provider

A provider is the plugin Terraform uses to interact with an external platform such as AWS.

```hcl
provider "aws" {
  region = var.aws_region
}
```

### Required Providers

The `required_providers` block tells Terraform which provider source and version constraint to use.

### Variables

Variables make Terraform configurations reusable:

```hcl
variable "aws_region" {
  type    = string
  default = "us-east-1"
}
```

### Terraform State

Terraform state records the resources Terraform manages and helps Terraform determine what needs to change during future plans and applies.

### Outputs

Outputs expose useful information after deployment:

```bash
terraform output
```

### Terraform Workflow

```text
terraform init
      ↓
terraform validate
      ↓
terraform fmt
      ↓
terraform plan
      ↓
terraform apply
      ↓
terraform show / output
      ↓
terraform destroy
```

## 🔒 Security Best Practices

- Never hardcode AWS credentials in `.tf` files.
- Never commit real credentials to GitHub.
- Add credential files and Terraform variable files containing secrets to `.gitignore`.
- Use IAM permissions with the minimum access required.
- Enable encryption for storage resources.
- Block public access when public access is not required.
- Review `terraform plan` before applying changes.
- Destroy lab resources when they are no longer needed.

## 📚 What I Learned

This lab helped me understand how Terraform connects to AWS through a provider and how credentials can be supplied securely through environment variables.

I also practiced:

- Terraform provider configuration
- AWS authentication
- Terraform variables
- `terraform.tfvars`
- S3 provisioning
- Versioning
- Encryption
- Public access blocking
- Terraform outputs
- Terraform state inspection
- Infrastructure changes
- Resource cleanup

## 📌 Lab Result

By the end of this lab, I successfully configured Terraform to communicate with AWS and provisioned a secured S3 bucket using Infrastructure as Code.

This lab builds the foundation for more advanced Terraform work such as:

- VPC provisioning
- EC2 deployment
- Modules
- Remote state
- S3 backend
- State locking
- Multi-environment infrastructure
- CI/CD with Terraform
- Infrastructure automation

## 📖 References

- HashiCorp Terraform documentation
- HashiCorp AWS provider documentation
- AWS documentation
