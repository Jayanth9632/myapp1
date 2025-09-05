provider "aws" {
  region = var.region
}

module "security_group" {
  source        = "./modules/security_group"
  allowed_ports = var.allowed_ports
}

module "ec2" {
  source         = "./modules/ec2"
  ami            = var.jenkins_ami
  instance_type  = var.instance_type
  key_name       = var.key_name
  security_group = module.security_group.sg_id
  user_data      = file("./modules/jenkins_bootstrap/user_data.sh")
  tags = {
    Name = var.jenkins_name
  }
}