# Existing k3s EC2 Infrastructure - Terraform

## Project Overview
This project demonstrates how to bring existing AWS infrastructure under Terraform management without recreating the resources.

The existing k3s EC2 instance and its security group are managed through Terraform.

## AWS Environment
- Region: ap-south-2
- EC2 instance: t3.small
- Instance name: navitha-k3s-lab
- Security group: navitha-k3s-SG
- Terraform state backend: Amazon S3
- State locking: S3 native lockfile

## Terraform Resources
- aws_instance.k3s
- aws_security_group.k3s_sg

## Backend Configuration
Terraform uses an S3 backend with:
- Remote state storage
- Server-side encryption
- S3 bucket versioning
- Native state locking using use_lockfile

## Implementation
1. Configured AWS access through an EC2 IAM role.
2. Installed Terraform and configured the AWS provider.
3. Created an S3 bucket for remote Terraform state.
4. Enabled S3 bucket versioning.
5. Configured the S3 backend and native state locking.
6. Imported the existing EC2 instance and security group.
7. Reviewed the Terraform plan to ensure no infrastructure changes were proposed.
8. Validated the Terraform-managed infrastructure with a subsequent plan.

## Useful Commands
```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform state list
terraform state show aws_instance.k3s
terraform state show aws_security_group.k3s_sg


