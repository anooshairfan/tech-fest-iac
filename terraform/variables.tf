variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type (free tier)"
  type        = string
  default     = "t2.micro"
}

variable "server_count" {
  description = "Number of web servers"
  type        = number
  default     = 2

  validation {
    condition     = var.server_count >= 2
    error_message = "At least 2 servers are required for high availability."
  }
}

variable "my_ip" {
  description = "Your public IP for SSH access (e.g., 1.2.3.4/32)"
  type        = string
}

variable "key_name" {
  description = "Existing AWS EC2 Key Pair name"
  type        = string
}
