variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "techfest"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "web_server_count" {
  description = "Number of backend web servers"
  type        = number
  default     = 2

  validation {
    condition     = var.web_server_count >= 2 && floor(var.web_server_count) == var.web_server_count
    error_message = "At least two whole-number web servers are required."
  }
}

variable "ssh_allowed_cidr" {
  description = "Public IP range allowed to SSH from the Codespace"
  type        = string
}

variable "public_key_path" {
  description = "Path to the SSH public key"
  type        = string
  default     = "~/.ssh/techfest-lab15.pub"
}
