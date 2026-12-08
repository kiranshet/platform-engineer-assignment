
# Reusable EC2 Instance Module

## Overview

This Terraform module provisions an AWS EC2 instance with configurable instance type, AMI ID, and environment.

The module is designed to be reusable across development, staging, and production environments.

## Inputs

| Variable | Description | Type | Default |
|---|---|---|---|
| instance_type | EC2 instance type | string | t3.micro |
| ami_id | AMI ID for EC2 instance | string | Required |
| environment | Deployment environment (dev/staging/prod) | string | Required |
| name | Name of the EC2 instance | string | Required |

## Outputs

| Output | Description |
|---|---|
| instance_id | ID of the created EC2 instance |
| private_ip | Private IP address of the EC2 instance |

## Example Usage

```hcl
module "ec2_instance" {
  source = "./modules/ec2-instance"

  instance_type = "t3.micro"
  ami_id        = "ami-0123456789abcdef0"
  environment   = "dev"
  name          = "payment-api"
}
```

## Resource Tags

The module applies the following tags:

- Name: EC2 instance name
- Environment: dev, staging, or prod
- ManagedBy: Terraform

## Validation

The environment variable accepts only:

- dev
- staging
- prod

Terraform validation fails if an unsupported environment is provided.

## Assumptions

- AWS provider is configured by the root module.
- The supplied AMI must be valid in the selected AWS region.
- The module does not create VPCs, subnets, or security groups.
- The EC2 instance uses the networking defaults of the AWS provider unless additional configuration is supplied.

