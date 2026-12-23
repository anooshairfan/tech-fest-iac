output "web_server_public_ips" {
  description = "Public IPs of the EC2 web servers"
  value       = aws_instance.web[*].public_ip
}

output "load_balancer_dns" {
  description = "DNS name of the Application Load Balancer"
  value       = aws_lb.techfest_alb.dns_name
}
