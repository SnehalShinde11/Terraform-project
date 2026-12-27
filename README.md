<<<<<<< HEAD
# Terraform-project
=======
# AWS Infrastructure Automation & CI/CD Platform

Terraform provisions an environment-specific VPC, public subnet, internet
gateway, route table, security group and Amazon Linux 2023 EC2 instance.

## Structure
- Reusable modules: VPC, security group, EC2
- Workspaces: dev, staging, prod
- Jenkins: fmt, init, validate, plan, approval, apply
- Jenkins AWS credential ID expected: `aws-jenkins`

## Prerequisites
- Terraform >= 1.5 and AWS provider 5.x
- Jenkins agent labelled `terraform`, with Terraform installed
- Jenkins AWS Credentials Binding plugin
- Jenkins AWS credential with ID `aws-jenkins`
- IAM permissions for the resources managed by this project

## Run locally
```bash
cp terraform.tfvars.example terraform.tfvars
# Edit ssh_cidr to your own public IP /32.
terraform init
terraform fmt -recursive
terraform validate
terraform workspace new dev
terraform plan
terraform apply
```
Create/select `staging` and `prod` workspaces similarly.

## Jenkins usage
Choose `TF_WORKSPACE`. Leave `CONFIRM_APPLY=false` to run a plan only.
Set it to true to request a manual approval before applying the saved plan.
Configure GitHub webhook or polling in the Jenkins job separately.

## Safety notes
This is a learning project, not a production landing zone. Workspaces separate
Terraform state but are not a strong security boundary. For production, use
separate AWS accounts and remote state (such as versioned/encrypted S3 with
appropriate locking support). Restrict SSH to your own IP or use SSM Session
Manager. Review IAM permissions and costs before applying. Never commit state,
plans, credentials or real tfvars files.
>>>>>>> b129700 (all terraform CI/CD files)
