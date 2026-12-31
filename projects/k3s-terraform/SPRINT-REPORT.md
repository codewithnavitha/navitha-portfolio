# Sprint Report: Terraform Adoption of Existing k3s Infrastructure

## Sprint Objective
Bring existing AWS EC2 infrastructure running the k3s portfolio application under Terraform management without recreating or interrupting the existing infrastructure.

## 1. AWS Access and Permissions
- Configured IAM role Navitha-K3s-Terraform-Role.
- Attached the IAM role to the existing EC2 instance.
- Verified AWS CLI access using the instance role.
- Confirmed AWS account and region.

## 2. Terraform Setup
- Installed Terraform.
- Configured AWS provider for ap-south-2.
- Initialized Terraform working directory.
- Installed AWS provider and generated provider lock file.

## 3. Remote State Management
- Created dedicated S3 bucket for Terraform state.
- Enabled S3 bucket versioning.
- Configured S3 remote backend.
- Enabled state encryption.
- Configured native S3 state locking using use_lockfile.

## 4. Existing Infrastructure Discovery
- Inspected existing EC2 instance.
- Identified security group and networking configuration.
- Collected instance, storage, IAM and metadata details.

## 5. Terraform Import
- Created Terraform configuration for existing EC2 instance and security group.
- Created import blocks for both resources.
- Imported EC2 instance i-0e3fefbcad04bc1cc.
- Imported security group sg-0cd1902c449867a91.
- Reviewed import plan before applying.

## 6. Validation and Safety Checks
- Executed terraform fmt.
- Executed terraform validate.
- Reviewed Terraform import plan.
- Confirmed plan showed:
  - 2 resources to import
  - 0 resources to add
  - 0 resources to change
  - 0 resources to destroy
- Post-import no-op plan verification: Pending.

## Sprint Outcome
Existing AWS EC2 infrastructure and security group were imported into Terraform state instead of being recreated.

S3 remote state, versioning and native state locking were configured.

## Deliverables
- Terraform provider configuration
- S3 backend configuration
- EC2 resource configuration
- Security group configuration
- Terraform import configuration
- Provider lock file
- README documentation
- Sprint report

## Out of Scope
- Recreating EC2 infrastructure
- Migrating workloads to EKS
- Changing the existing k3s deployment

## Final Verification
Post-import terraform plan must show no changes before final sprint sign-off.
