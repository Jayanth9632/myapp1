provider "aws" {
  region = "ap-south-1" # Mumbai region
}

module "security_group" {
  source        = "./modules/security_group"
  allowed_ports = [22, 80, 8080]
}

module "ec2_instance" {
  source            = "./modules/ec2_instance"
  ami_id            = var.ami_id
  instance_type     = var.instance_type
  key_name          = var.key_name
  security_group_id = module.security_group.sg_id
}