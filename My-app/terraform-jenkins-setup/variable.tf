variable "region" {}
variable "instance_type" {}
variable "key_name" {}
variable "jenkins_ami" {}
variable "jenkins_name" {}
variable "allowed_ports" {
  type = list(number)
}