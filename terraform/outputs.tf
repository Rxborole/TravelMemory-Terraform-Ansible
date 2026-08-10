output "vpc_id" {
  description = "TravelMemory VPC ID"
  value       = aws_vpc.main.id
}

output "web_public_ip" {
  description = "Public IP of TravelMemory web server"
  value       = aws_instance.web.public_ip
}

output "web_public_dns" {
  description = "Public DNS of TravelMemory web server"
  value       = aws_instance.web.public_dns
}

output "web_private_ip" {
  description = "Private IP of web server"
  value       = aws_instance.web.private_ip
}

output "mongo_private_ip" {
  description = "Private IP of MongoDB server"
  value       = aws_instance.mongo.private_ip
}
