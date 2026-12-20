output "ec2_public_ip" {
  description = "Public IP address of Health Center EC2"
  value       = aws_instance.health_center_server.public_ip
}

output "ec2_private_ip" {
  description = "Private IP address of Health Center EC2"
  value       = aws_instance.health_center_server.private_ip
}

output "ec2_instance_id" {
  description = "ID of Health Center EC2 instance"
  value       = aws_instance.health_center_server.id
}
