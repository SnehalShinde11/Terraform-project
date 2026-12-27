locals {
  environments = {
    dev     = { vpc_cidr = "10.20.0.0/16", subnet_cidr = "10.20.1.0/24", instance_type = "t3.micro" }
    staging = { vpc_cidr = "10.30.0.0/16", subnet_cidr = "10.30.1.0/24", instance_type = "t3.micro" }
    prod    = { vpc_cidr = "10.40.0.0/16", subnet_cidr = "10.40.1.0/24", instance_type = "t3.small" }
  }
  environment = lookup(local.environments, terraform.workspace, local.environments["dev"])
  common_tags = merge(var.tags, {
    Project = var.project_name
    Environment = terraform.workspace
    ManagedBy = "Terraform"
  })
}
