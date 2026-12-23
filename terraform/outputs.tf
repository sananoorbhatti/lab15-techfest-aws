output "web_server_public_ips" {
  description = "Public IP addresses of backend web servers"
  value       = aws_instance.web[*].public_ip
}

output "load_balancer_public_ip" {
  description = "Public IP address of the load balancer"
  value       = aws_instance.load_balancer.public_ip
}

output "vpc_id" {
  description = "ID of the Tech Fest VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets"
  value       = aws_subnet.public[*].id
}

output "web_server_private_ips" {
  description = "Private IP addresses of backend web servers"
  value       = aws_instance.web[*].private_ip
}
