output "public_ip_address" {
  description = "Public IP address of the EC2 instance"
  value     = aws_instance.linux_instance.public_ip
}

output "private_ip_address" {
  description = "Private IP address of the EC2 instance"
  value     = aws_instance.linux_instance.private_ip
}


