# Terraform AWS Secure RDS Database in Private Subnets

This project deploys a secure MySQL RDS database inside private subnets using Terraform.

## Architecture

- Custom VPC
- Public Subnets
- Private Database Subnets
- Internet Gateway
- Route Table
- Application Security Group
- RDS Security Group
- DB Subnet Group
- MySQL RDS Instance

## Security Design

- RDS is not publicly accessible
- Database is placed in private subnets
- RDS allows MySQL traffic only from the application security group
- Storage encryption is enabled
- Terraform is used for Infrastructure as Code

## Commands

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
terraform destroy