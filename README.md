
# Platform Engineer Assignment

## Overview

This repository contains my solution for the Platform Engineer take-home assignment.

The objective is to establish a foundation for Vulnerability and Patch Management (VPM) automation using Terraform and an immutable 30-day patching cycle.

## Repository Structure

```text
platform-engineer-assignment/
│
├── modules/
│   └── ec2-instance/
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       └── README.md
│
├── drift-detection/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── terraform.tfvars.example
│
├── ANSWERS.md
└── README.md
```

## Task 1: Reusable EC2 Module

Implemented a reusable Terraform module to provision AWS EC2 instances.

Features:
- Configurable EC2 instance type.
- Configurable AMI ID.
- Environment validation (dev, staging, prod).
- Configurable instance name.
- Resource tagging (Name, Environment, ManagedBy).
- Outputs for instance ID and private IP.

### Usage

```hcl
module "ec2_instance" {
  source = "./modules/ec2-instance"

  instance_type = "t3.micro"
  ami_id        = "ami-0123456789abcdef0"
  environment   = "dev"
  name          = "payment-api"
}
```

## Task 2: AMI Drift Detection

Implemented Terraform-based logic to detect AMI drift by comparing the currently deployed AMI ID with the latest approved AMI ID.

Features:
- Current and approved AMI inputs.
- Local values for drift calculation.
- Conditional expression for drift status.
- Boolean output for downstream automation.
- Human-readable drift status.

### Validation

Run:

```bash
cd drift-detection

terraform init

terraform validate

terraform plan -var-file="terraform.tfvars.example"
```

Two scenarios were tested:
1. Different AMI IDs: drift_detected = true.
2. Matching AMI IDs: drift_detected = false.

No infrastructure was provisioned for this task.

## Task 3: Design Questions

See [ANSWERS.md](ANSWERS.md) for responses covering:

- 30-day AMI policy enforcement.
- Risks of hardcoded AMI IDs.
- Automated Terraform deployment guardrails.

## Assumptions

- AWS is used for EC2 infrastructure.
- The AWS provider is configured by the root module consuming the EC2 module.
- The supplied AMI must be valid in the selected AWS region.
- Task 2 is a simulation and does not provision AWS resources.
- Golden AMI approval metadata is assumed to be available from the platform team's approved image registry.

## Validation

Terraform formatting, initialization, and validation were completed for both tasks.

All Task 2 test scenarios returned the expected outputs.

## Security

No AWS credentials, account IDs, or sensitive information are included in this repository.

