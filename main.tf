module "vpc" {
  source       = "./modules/vpc"
  name         = "${var.project_name}-${terraform.workspace}"
  vpc_cidr     = local.environment.vpc_cidr
  subnet_cidr  = local.environment.subnet_cidr
  tags         = local.common_tags
}
module "security_group" {
  source  = "./modules/security_group"
  name    = "${var.project_name}-${terraform.workspace}-web"
  vpc_id  = module.vpc.vpc_id
  ssh_cidr = var.ssh_cidr
  tags    = local.common_tags
}
module "ec2" {
  source             = "./modules/ec2"
  name               = "${var.project_name}-${terraform.workspace}-server"
  subnet_id          = module.vpc.public_subnet_id
  security_group_ids = [module.security_group.security_group_id]
  instance_type      = local.environment.instance_type
  tags               = local.common_tags
}
