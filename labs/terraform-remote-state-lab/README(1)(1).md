# Lab 5: Remote State Management with Terraform & AWS

![Terraform](https://img.shields.io/badge/Terraform-IaC-7B42BC?logo=terraform&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-Cloud-FF9900?logo=amazonaws&logoColor=white)
![S3](https://img.shields.io/badge/Amazon%20S3-Remote%20State-569A31?logo=amazons3&logoColor=white)
![DynamoDB](https://img.shields.io/badge/DynamoDB-State%20Locking-4053D6?logo=amazondynamodb&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-Lab-FCC624?logo=linux&logoColor=black)

## 📌 Lab Overview

This lab focuses on **Terraform remote state management using AWS**.

Instead of keeping `terraform.tfstate` only on the local machine, the lab creates an **Amazon S3 remote backend** and uses **DynamoDB-based state locking**. It also demonstrates S3 versioning, encryption, backups, recovery, state monitoring, migration, troubleshooting, and cleanup.

> **Lab source:** Al Nafi cloud/Linux lab material. The lab objectives include configuring S3 remote state, implementing DynamoDB locking, setting up versioning and backups, and troubleshooting remote-state issues.  
> fileciteturn0file0L3-L10

### 🎯 What I Learned

- Configure Amazon S3 as a Terraform remote backend
- Store Terraform state centrally in S3
- Enable S3 bucket versioning
- Enable server-side encryption
- Block public access to the state bucket
- Implement Terraform state locking with DynamoDB
- Test concurrent Terraform operations
- Create state backups and test recovery
- Monitor state-file changes and S3 versions
- Understand backend migration
- Troubleshoot common remote-state problems
- Clean up AWS resources safely

---

## 🏗️ Architecture

```text
                    ┌─────────────────────┐
                    │     Terraform CLI   │
                    └──────────┬──────────┘
                               │
                               │ terraform init/plan/apply
                               ▼
                 ┌──────────────────────────┐
                 │      S3 Backend           │
                 │                          │
                 │ terraform.tfstate        │
                 │ Versioning               │
                 │ Encryption               │
                 │ Public Access Block      │
                 └────────────┬─────────────┘
                              │
                              │ State Lock
                              ▼
                 ┌──────────────────────────┐
                 │       DynamoDB           │
                 │                          │
                 │ LockID                   │
                 │ State Locking             │
                 └──────────────────────────┘
```

Terraform backends determine where state is stored and can provide state locking. HashiCorp currently documents native S3 lockfiles as the preferred S3 locking mechanism, while DynamoDB-based locking is deprecated for newer Terraform versions. This lab intentionally uses DynamoDB because that is the mechanism covered by the supplied lab material.  
[Terraform S3 Backend Documentation](https://developer.hashicorp.com/terraform/language/backend/s3) · [AWS Backend Best Practices](https://docs.aws.amazon.com/prescriptive-guidance/latest/terraform-aws-provider-best-practices/backend.html)

---

## 📚 Prerequisites

Before starting, you should have:

- Basic Terraform knowledge
- Basic AWS knowledge
- Familiarity with S3, DynamoDB, and IAM
- Linux command-line knowledge
- Basic JSON and HCL knowledge
- Basic Git/version-control knowledge

These prerequisites match the supplied lab material.  
fileciteturn0file0L13-L20

---

## 🧰 Tools Used

| Tool / Service | Purpose |
|---|---|
| Terraform | Infrastructure as Code |
| AWS CLI | AWS resource management and verification |
| Amazon S3 | Remote Terraform state storage |
| DynamoDB | State locking in this lab |
| AWS IAM | Access control |
| jq | JSON processing |
| Linux | Lab environment |
| Bash | Automation scripts |

The lab installs Terraform, AWS CLI, and `jq` on the provided Linux machine.  
fileciteturn0file0L30-L56

---

# 🚀 Lab Tasks

## Task 1 — Environment Setup

Update the Linux system and install the required tools.

```bash
sudo apt update && sudo apt upgrade -y

sudo apt install -y wget unzip curl gnupg software-properties-common

wget https://releases.hashicorp.com/terraform/1.6.6/terraform_1.6.6_linux_amd64.zip
unzip terraform_1.6.6_linux_amd64.zip
sudo mv terraform /usr/local/bin/

terraform version
```

Install AWS CLI:

```bash
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip awscliv2.zip
sudo ./aws/install

aws --version
```

Install `jq`:

```bash
sudo apt install -y jq
```

The supplied lab uses Terraform 1.6.6 for its installation exercise.  
fileciteturn0file0L32-L56

---

## 🔐 Configure AWS Credentials

The lab uses environment variables for AWS credentials:

```bash
export AWS_ACCESS_KEY_ID="your-access-key-id"
export AWS_SECRET_ACCESS_KEY="your-secret-access-key"
export AWS_DEFAULT_REGION="us-east-1"
```

Verify the AWS identity:

```bash
aws sts get-caller-identity
```

**Security note:** never commit AWS access keys, secret keys, or other credentials to GitHub. HashiCorp recommends using environment variables or other secure credential mechanisms rather than hardcoding credentials in backend configuration.  
[HashiCorp S3 Backend Documentation](https://developer.hashicorp.com/terraform/language/backend/s3)

---

# 📁 Project Structure

The lab creates the following structure:

```text
terraform-remote-state-lab/
├── backend-setup/
│   ├── backend.tf
│   └── variables.tf
│
├── main-infrastructure/
│   ├── backend.tf
│   └── main.tf
│
├── scripts/
│   ├── cleanup.sh
│   ├── test_locking.sh
│   ├── backup_state.sh
│   ├── test_recovery.sh
│   ├── verify_encryption.sh
│   ├── migrate_state.sh
│   └── monitor_state.sh
│
└── bucket_info.env
```

The original lab creates `backend-setup`, `main-infrastructure`, and `scripts` directories for this organization.  
fileciteturn0file0L78-L95

---

# 🪣 Task 2 — Configure S3 Remote Backend

The S3 bucket is configured for:

- Terraform state storage
- Versioning
- Server-side encryption
- Public access blocking

Example:

```hcl
resource "aws_s3_bucket" "terraform_state" {
  bucket = var.bucket_name

  tags = {
    Name        = "Terraform State Bucket"
    Environment = var.environment
    Purpose     = "Remote State Storage"
  }
}

resource "aws_s3_bucket_versioning" "terraform_state_versioning" {
  bucket = aws_s3_bucket.terraform_state.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "terraform_state_encryption" {
  bucket = aws_s3_bucket.terraform_state.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "terraform_state_pab" {
  bucket = aws_s3_bucket.terraform_state.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
```

The supplied lab specifically configures versioning, AES256 server-side encryption, and public-access blocking.  
fileciteturn0file0L144-L182

Initialize and create the backend infrastructure:

```bash
terraform init
terraform plan
terraform apply -auto-approve
```

---

# 🔒 Task 3 — State Locking with DynamoDB

The lab creates a DynamoDB table using `LockID` as the partition key:

```hcl
resource "aws_dynamodb_table" "terraform_state_lock" {
  name         = "terraform-state-lock-${var.environment}"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  tags = {
    Name        = "Terraform State Lock Table"
    Environment = var.environment
    Purpose     = "State Locking"
  }
}
```

The original lab uses DynamoDB to prevent concurrent Terraform state modifications.  
fileciteturn0file0L217-L252

### Verify Resources

```bash
aws s3api get-bucket-versioning --bucket $BUCKET_NAME

aws dynamodb describe-table \
  --table-name $DYNAMODB_TABLE \
  --query 'Table.{Name:TableName,Status:TableStatus,KeySchema:KeySchema}'

aws s3 ls s3://$BUCKET_NAME/
```

fileciteturn0file0L273-L284

---

# 🌐 Task 4 — Configure Terraform to Use Remote State

The main infrastructure uses an S3 backend:

```hcl
terraform {
  backend "s3" {
    bucket         = "YOUR-S3-BUCKET"
    key            = "infrastructure/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "YOUR-DYNAMODB-TABLE"
    encrypt        = true
  }
}
```

Initialize the remote backend:

```bash
terraform init
terraform show
terraform plan
terraform apply -auto-approve
```

The lab stores the state at:

```text
s3://<bucket>/infrastructure/terraform.tfstate
```

The supplied lab verifies the remote state using AWS CLI commands against the S3 object.  
fileciteturn0file0L289-L313

---

# 🧪 Task 5 — Test State Locking

A locking test script is created to simulate overlapping Terraform operations:

```bash
../scripts/test_locking.sh
```

The expected behavior is:

```text
First Terraform operation
        │
        ▼
   State Lock Acquired
        │
        ├──── Second operation attempts access
        │
        ▼
   Second operation waits/fails
        │
        ▼
 First operation completes
        │
        ▼
    Lock Released
        │
        ▼
 Second operation succeeds
```

Terraform state locking prevents multiple writers from modifying state simultaneously when the backend supports locking.  
[Terraform State Locking](https://developer.hashicorp.com/terraform/language/state/locking)

---

# 💾 Task 6 — State Backup & Recovery

The lab creates a backup script:

```bash
../scripts/backup_state.sh
```

The script:

1. Downloads the current state
2. Lists S3 object versions
3. Creates a local backup
4. Synchronizes the state bucket to a backup directory

The lab's backup strategy is designed to protect Terraform state from accidental deletion or corruption.  
fileciteturn0file0L451-L489

### Recovery Test

```bash
../scripts/test_recovery.sh
```

The recovery exercise intentionally tests a corrupted state scenario, restores the previous backup, and verifies Terraform again.  
fileciteturn0file0L491-L535

> ⚠️ **Production caution:** Never intentionally overwrite a production Terraform state object with invalid data. Perform recovery tests in an isolated lab environment.

---

# 🔐 Task 7 — Verify Encryption & Versioning

Run:

```bash
../scripts/verify_encryption.sh
```

Useful checks:

```bash
aws s3api get-bucket-encryption \
  --bucket $S3_BUCKET_NAME

aws s3api head-object \
  --bucket $S3_BUCKET_NAME \
  --key infrastructure/terraform.tfstate \
  --query 'ServerSideEncryption'

aws s3api get-bucket-versioning \
  --bucket $S3_BUCKET_NAME
```

The lab verifies both encryption and versioning of the remote state bucket.  
fileciteturn0file0L537-L568

AWS recommends encrypting remote Terraform state and protecting access because state can contain sensitive infrastructure information.  
[AWS Terraform Security Best Practices](https://docs.aws.amazon.com/prescriptive-guidance/latest/terraform-aws-provider-best-practices/security.html)

---

# 🔄 Task 8 — State Migration

The lab also demonstrates how state can be migrated between backends.

```bash
terraform init -migrate-state
```

The supplied migration exercise demonstrates migration between a local backend and the S3 remote backend.  
fileciteturn0file0L570-L604

Always back up state before performing a backend migration.

---

# 📊 Task 9 — Monitor State Changes

Run:

```bash
../scripts/monitor_state.sh
```

The script checks:

- Last modified time
- ETag
- State-file size
- S3 version history
- Changes after Terraform operations

The supplied lab uses `head-object` and `list-object-versions` to monitor state changes.  
fileciteturn0file0L606-L653

---

# 🧹 Task 10 — Cleanup

Before deleting the lab, verify the resources:

```bash
aws s3 ls | grep terraform-state

aws dynamodb list-tables \
  --query 'TableNames[?contains(@, `terraform-state-lock`)]'

aws ec2 describe-vpcs \
  --filters "Name=tag:ManagedBy,Values=Terraform"
```

Then run:

```bash
../scripts/cleanup.sh
```

The cleanup process:

1. Destroys the main infrastructure
2. Removes S3 objects
3. Removes object versions and delete markers
4. Destroys the backend infrastructure
5. Removes local backup files

The supplied lab includes a comprehensive cleanup script for these resources.  
fileciteturn0file0L655-L710

---

# 🛠️ Troubleshooting

## Backend Initialization Failed

Check AWS authentication:

```bash
aws sts get-caller-identity
```

Test S3:

```bash
aws s3 ls
```

Test DynamoDB:

```bash
aws dynamodb list-tables
```

fileciteturn0file0L734-L746

---

## State Locking Timeout

Check the lock table:

```bash
aws dynamodb scan \
  --table-name $DYNAMODB_TABLE_NAME
```

If a lock is genuinely stale and belongs to your failed operation, Terraform supports:

```bash
terraform force-unlock LOCK_ID
```

Use `force-unlock` carefully; HashiCorp warns that unlocking another active operation can create multiple writers.  
[Terraform State Locking](https://developer.hashicorp.com/terraform/language/state/locking)

---

## State File Corruption

List available S3 versions:

```bash
aws s3api list-object-versions \
  --bucket $S3_BUCKET_NAME \
  --prefix infrastructure/terraform.tfstate
```

Retrieve a specific version:

```bash
aws s3api get-object \
  --bucket $S3_BUCKET_NAME \
  --key infrastructure/terraform.tfstate \
  --version-id VERSION_ID \
  terraform.tfstate.restored
```

S3 versioning is specifically recommended for recovering Terraform state after accidental deletion or human error.  
[Terraform S3 Backend](https://developer.hashicorp.com/terraform/language/backend/s3)

---

# 📋 Verification Checklist

### S3 Backend

- [ ] S3 bucket created
- [ ] Versioning enabled
- [ ] Encryption enabled
- [ ] Public access blocked
- [ ] Terraform state stored remotely

### State Locking

- [ ] DynamoDB table created
- [ ] `LockID` configured correctly
- [ ] Concurrent operations tested
- [ ] Lock released after operation

### Backup & Recovery

- [ ] State backup created
- [ ] S3 versions available
- [ ] Recovery test completed
- [ ] State monitoring tested

### Security

- [ ] State encrypted at rest
- [ ] Public access blocked
- [ ] AWS credentials kept outside source code
- [ ] IAM permissions reviewed
- [ ] State access restricted to authorized users

The original lab's verification checklist covers S3 configuration, DynamoDB locking, remote state, version history, backup/recovery, encryption, access controls, and monitoring.  
fileciteturn0file0L778-L800

---

# 💡 Why Remote State Matters

A local `terraform.tfstate` file becomes difficult to manage when multiple engineers or CI/CD systems work on the same infrastructure.

Remote state provides a centralized location for Terraform state and enables collaboration, recovery, and controlled access.

### Without Remote State

```text
Developer A ──► local terraform.tfstate
Developer B ──► different terraform.tfstate
Developer C ──► another terraform.tfstate

              ❌ State conflicts
              ❌ Difficult collaboration
              ❌ Risk of lost state
```

### With Remote State

```text
Developer A ──┐
Developer B ──┼──► S3 Remote State
CI/CD ─────────┘          │
                          ▼
                    State Locking
                          │
                          ▼
                   Safe Collaboration
```

AWS guidance highlights remote state as important for collaboration, state integrity, backup/recovery, and secure infrastructure workflows.  
[AWS Backend Best Practices](https://docs.aws.amazon.com/prescriptive-guidance/latest/terraform-aws-provider-best-practices/backend.html)

---

# 🏢 Production Considerations

For a production environment:

- Use least-privilege IAM policies
- Restrict who can read Terraform state
- Enable encryption
- Enable S3 versioning
- Block public access
- Separate state by environment/project
- Protect production state from unauthorized changes
- Use CI/CD and code review workflows
- Keep credentials out of Terraform files and Git
- Maintain a tested recovery process
- Monitor backend access and changes

AWS specifically recommends encryption, access controls, and controlled collaborative workflows for secure remote Terraform state.  
[AWS Security Best Practices](https://docs.aws.amazon.com/prescriptive-guidance/latest/terraform-aws-provider-best-practices/security.html)

---

# ⚠️ Important: DynamoDB Locking vs Current Terraform Guidance

This lab teaches **DynamoDB-based state locking**, and that is preserved here because it is part of the original lab exercise.

However, current Terraform documentation states that **DynamoDB-based locking for the S3 backend is deprecated**. Newer Terraform versions support native S3 locking with:

```hcl
terraform {
  backend "s3" {
    bucket       = "my-terraform-state"
    key          = "production/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}
```

For a new production implementation, review the current Terraform and AWS documentation before choosing the locking mechanism.  
[HashiCorp S3 Backend](https://developer.hashicorp.com/terraform/language/backend/s3) · [AWS Backend Best Practices](https://docs.aws.amazon.com/prescriptive-guidance/latest/terraform-aws-provider-best-practices/backend.html)

---

# 📈 Key Takeaways

> **Terraform code creates infrastructure, but Terraform state keeps track of what Terraform manages.**

This lab demonstrates how to move from basic local state management toward a more collaborative AWS-based architecture:

```text
Terraform
   │
   ▼
Remote Backend
   │
   ├── S3
   │    ├── State Storage
   │    ├── Versioning
   │    ├── Encryption
   │    └── Access Protection
   │
   └── Locking
        └── DynamoDB (lab approach)
```

The supplied lab concludes that remote state management supports centralized collaboration, state conflict prevention, state history, security, and disaster recovery.  
fileciteturn0file0L802-L824

---

## 📚 References

- [Terraform S3 Backend Documentation](https://developer.hashicorp.com/terraform/language/backend/s3)
- [Terraform State Locking](https://developer.hashicorp.com/terraform/language/state/locking)
- [Terraform Backends](https://developer.hashicorp.com/terraform/language/state/backends)
- [AWS Terraform Backend Best Practices](https://docs.aws.amazon.com/prescriptive-guidance/latest/terraform-aws-provider-best-practices/backend.html)
- [AWS Terraform Security Best Practices](https://docs.aws.amazon.com/prescriptive-guidance/latest/terraform-aws-provider-best-practices/security.html)

---

## 👨‍💻 Lab Status

**Completed:** Remote State Management with Terraform  
**Cloud:** AWS  
**IaC:** Terraform  
**Remote Backend:** Amazon S3  
**State Locking:** DynamoDB — lab approach  
**Security:** Encryption + Public Access Block  
**Recovery:** S3 Versioning + Backup Testing

---

⭐ If this lab helped you understand Terraform remote state, consider starring the repository and following the project for more Terraform and DevOps labs.
