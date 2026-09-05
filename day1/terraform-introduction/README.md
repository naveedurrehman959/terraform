# 🚀 Terraform Learning Journey

![Terraform](https://img.shields.io/badge/Terraform-Infrastructure%20as%20Code-7B42BC?logo=terraform\&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-Cloud-FF9900?logo=amazonaws\&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-Administration-FCC624?logo=linux\&logoColor=black)
![DevOps](https://img.shields.io/badge/Focus-DevOps-2496ED)

Welcome to my **Terraform Learning Journey** 🚀

This repository documents my hands-on journey of learning **Terraform, Infrastructure as Code (IaC), AWS, and DevOps practices**.

Instead of only studying Terraform theory, I am building infrastructure step by step, starting from the fundamentals and gradually moving toward more advanced and production-oriented concepts.

---

## 🎯 Why This Repository?

I created this repository to:

* Learn Terraform through hands-on practice
* Understand Infrastructure as Code
* Provision AWS infrastructure using code
* Learn how Terraform manages infrastructure state
* Practice reusable Terraform configurations
* Understand modules and environments
* Explore remote state and backend management
* Build multi-resource and multi-region infrastructure
* Develop production-oriented DevOps skills

The goal is simple:

> **Learn → Build → Break → Troubleshoot → Improve → Repeat.**

---

# 🗺️ Learning Journey

My Terraform journey is organized into progressive labs and projects.

```text
Terraform Fundamentals
        │
        ▼
Variables & Outputs
        │
        ▼
Data Sources
        │
        ▼
Terraform State
        │
        ▼
Remote Backend
        │
        ▼
Modules
        │
        ▼
AWS Networking
        │
        ▼
EC2 & Compute
        │
        ▼
Multi-Region Infrastructure
        │
        ▼
Complete Infrastructure
        │
        ▼
Production-Oriented Terraform
```

---

# 📚 Labs & Projects

## 🟢 Day 1 — Introduction to Terraform

The first lab focuses on understanding the Terraform fundamentals.

### What I learned

* Infrastructure as Code
* Terraform installation
* Terraform project structure
* HCL configuration
* AWS provider
* Terraform variables
* Terraform data sources
* AWS security groups
* AWS EC2
* Terraform outputs
* Terraform state
* Resource dependencies
* Terraform workflow

### Terraform workflow

```text
Write
  ↓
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
Verify
  ↓
terraform destroy
```

### Lab structure

```text
day1/
└── terraform-introduction/
    ├── README.md
    ├── main.tf
    ├── variables.tf
    ├── data.tf
    ├── security.tf
    ├── ec2.tf
    ├── outputs.tf
    └── docs/
        └── lab-guide.md
```

📖 [View Day 1 Lab](./day1/)

---

# ☁️ AWS Infrastructure

Throughout this journey, I am using Terraform to work with AWS services such as:

* EC2
* VPC
* Subnets
* Route Tables
* Internet Gateway
* Security Groups
* S3
* IAM
* Load Balancers
* Auto Scaling
* Cloud infrastructure components

Terraform allows these resources to be defined as code instead of creating them manually through the AWS Console.

---

# 🧩 Terraform Concepts I'm Practicing

## Variables

Using variables to make Terraform configurations flexible and reusable.

```hcl
variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}
```

---

## Data Sources

Using existing AWS resources as inputs instead of hardcoding resource IDs.

```hcl
data "aws_vpc" "default" {
  default = true
}
```

---

## Resources

Defining infrastructure that Terraform should create and manage.

```hcl
resource "aws_instance" "terraform_instance" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type
}
```

---

## Outputs

Displaying useful information after infrastructure is created.

```hcl
output "instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.terraform_instance.public_ip
}
```

---

## Terraform State

Terraform uses state to keep track of the infrastructure it manages.

I'm learning:

```text
terraform.tfstate
terraform.tfstate.backup
terraform state list
terraform show
```

I will also explore how state management changes when working with teams and remote backends.

---

# 🔐 Security

Security is an important part of my Terraform learning journey.

I'm focusing on:

* Secure AWS authentication
* Avoiding hardcoded credentials
* Security group configuration
* Least-privilege access
* Protecting Terraform state
* Secure remote backends
* State locking
* Infrastructure security best practices
* Terraform code validation
* Secrets management

⚠️ **Never commit AWS credentials, API keys, passwords, Terraform state, or sensitive `.tfvars` files to GitHub.**

---

# 🛠️ Tools & Technologies

| Technology | Purpose                           |
| ---------- | --------------------------------- |
| Terraform  | Infrastructure as Code            |
| AWS        | Cloud infrastructure              |
| Linux      | Development environment           |
| Git        | Version control                   |
| GitHub     | Source control & portfolio        |
| HCL        | Terraform configuration language  |
| AWS CLI    | AWS authentication and management |

---

# 💻 Common Terraform Commands

### Initialize

```bash
terraform init
```

### Format

```bash
terraform fmt
```

### Validate

```bash
terraform validate
```

### Create execution plan

```bash
terraform plan
```

### Deploy infrastructure

```bash
terraform apply
```

### View outputs

```bash
terraform output
```

### Inspect state

```bash
terraform state list
terraform show
```

### Destroy infrastructure

```bash
terraform destroy
```

---

# 📁 Repository Structure

```text
terraform/
│
├── README.md
│
├── day1/
│   └── terraform-introduction/
│
├── day2/
│
├── day3/
│
├── day4/
│
├── day5/
│
├── day6/
│
├── complete_infra/
│
├── terraform/
│
└── terraform_1/
```

The repository will continue to evolve as I progress through more Terraform concepts and AWS infrastructure projects.

---

# 📈 Progress

* [x] Terraform fundamentals
* [x] Terraform installation
* [x] AWS provider configuration
* [x] Variables
* [x] Data sources
* [x] Security groups
* [x] EC2 provisioning
* [x] Outputs
* [x] Terraform state basics
* [x] Terraform plan/apply/destroy workflow
* [ ] Remote backend
* [ ] S3 remote state
* [ ] State locking
* [ ] Terraform modules
* [ ] Multi-environment architecture
* [ ] Advanced AWS networking
* [ ] Multi-region infrastructure
* [ ] Production-oriented Terraform
* [ ] Terraform CI/CD
* [ ] Terraform security scanning

---

# 🧠 What I'm Learning

Terraform is not just about writing `.tf` files.

I'm learning how to think about infrastructure as a system:

```text
Infrastructure
      +
Automation
      +
Version Control
      +
Security
      +
Repeatability
      +
Collaboration
      ↓
Infrastructure as Code
```

The more I work with Terraform, the more I understand how IaC fits into modern **DevOps and Cloud Engineering** workflows.

---

# 🚧 Work in Progress

This repository is continuously evolving.

New labs, infrastructure configurations, experiments, troubleshooting notes, and improvements will be added as I continue learning.

Some configurations are intentionally designed for **learning purposes** and should not be considered production-ready without additional security and reliability hardening.

---

# 📖 Resources

* [Terraform Documentation](https://developer.hashicorp.com/terraform/docs)
* [Terraform Tutorials](https://developer.hashicorp.com/terraform/tutorials)
* [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest)
* [Terraform Style Guide](https://developer.hashicorp.com/terraform/language/style)

---

# 👨‍💻 About Me

I'm building my skills toward a career in **DevOps / Cloud Engineering**, with a strong interest in:

* Linux
* AWS
* Terraform
* Docker
* CI/CD
* Cloud Security
* Infrastructure as Code
* DevSecOps

This repository is part of my hands-on learning journey.

---

## ⭐ Follow the Journey

If you're also learning Terraform, feel free to explore the labs, experiment with the configurations, and learn along with me.

**Learn by building. Build by automating. Automate with Terraform. 🚀**

---

⭐ If this repository helps you in your Terraform journey, consider giving it a star!

