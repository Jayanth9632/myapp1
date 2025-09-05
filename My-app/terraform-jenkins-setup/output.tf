output "jenkins_url" {
  value = "http://${module.ec2.public_ip}:8080"
}

output "ssh_access" {
  value = "ssh -i ${var.key_name}.pem ubuntu@${module.ec2.public_ip}"
}