output "instance_id" {
  description = "EC2 instance ID."
  value       = aws_instance.web.id
}

output "public_ip" {
  description = "Public IP of the instance."
  value       = aws_instance.web.public_ip
}

output "web_url" {
  description = "Web server URL (give it ~1 min after apply for user-data to run)."
  value       = "http://${aws_instance.web.public_ip}"
}

output "ami_used" {
  description = "The Amazon Linux 2023 AMI that was resolved."
  value       = data.aws_ami.al2023.id
}
