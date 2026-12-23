# Tech Fest AWS Deployment

## Project Overview
This project demonstrates automated deployment of a Tech Fest website on AWS using Terraform, Ansible, and Nginx.

The infrastructure is provisioned using Terraform, while Ansible automates server configuration and website deployment. Nginx acts as a load balancer and distributes incoming requests between two backend web servers.

## Architecture
- AWS region: Mumbai (ap-south-1)
- Custom VPC: 10.0.0.0/16
- Two public subnets in separate Availability Zones
- One Internet Gateway and public route table
- Two Ubuntu EC2 backend web servers
- One Ubuntu EC2 Nginx load balancer
- Amazon S3 remote Terraform state with versioning and state locking

## Technologies Used
- AWS
- Terraform
- Ansible
- Nginx
- Git and GitHub
- GitHub Actions

## Deployment Features
1. Infrastructure provisioning through Terraform.
2. Remote Terraform state storage in Amazon S3.
3. Dynamic Ansible inventory generated from Terraform outputs.
4. Automated Nginx installation and website deployment.
5. Nginx reverse proxy with round-robin load balancing.
6. GitHub Actions workflow for Terraform formatting and validation.

## Website Testing
The deployed website is accessed through the public IP of the Nginx load balancer.

Repeated HTTP requests demonstrate traffic distribution between the two backend servers.

## GitHub Actions
The Terraform CI workflow runs automatically on pushes and pull requests. It checks Terraform formatting and validates both the main infrastructure and S3 bootstrap configurations.

## Project Structure
- `.github/workflows/` - GitHub Actions workflow
- `terraform/` - Main infrastructure configuration
- `terraform/bootstrap/` - S3 remote state bucket configuration
- `ansible/` - Inventory generation and server configuration
- `ansible/files/` - Website HTML and Nginx configuration templates

## Security
- SSH access is restricted to the configured client IP.
- Backend HTTP access is restricted to the load balancer security group.
- Terraform state is stored remotely in S3.
- Sensitive variables, state files, credentials, and generated inventory are excluded from Git.

