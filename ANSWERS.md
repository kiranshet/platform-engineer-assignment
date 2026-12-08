# Platform Engineer Assignment — Design Questions

## Q1. Enforcing the 30-Day AMI Policy

I would implement this policy during the CI/CD pipeline, before Terraform plan and apply stages. I would use HashiCorp Sentinel or Open Policy Agent (OPA) to validate the AMI creation date against the 30-day policy using metadata from the approved Golden Image registry. If the AMI is older than 30 days, the policy check would fail and prevent the infrastructure deployment. This ensures that only compliant images are deployed.

## Q2. Risk of Hardcoded AMI IDs

Hardcoding AMI IDs creates security and compliance risks because developers may deploy outdated or unpatched images, potentially exposing infrastructure to known vulnerabilities. It also makes centralized patch management difficult.

Technically, I would enforce the use of approved AMIs through reusable Terraform modules and OPA/Sentinel policies. The policy would reject deployments that reference unapproved AMIs. From a process perspective, I would establish coding standards, provide documentation, include AMI checks in pull request reviews, and educate application teams about using the platform team's approved image channel.

## Q3. Automatically Triggering Terraform Apply

Automatically triggering Terraform apply whenever a new AMI is promoted to production can introduce risks such as unintended infrastructure changes, service downtime, and a large blast radius if the new image has issues.

I would implement guardrails such as automated Terraform plan reviews, security and compliance checks, and manual approval before production deployment. I would initially deploy the new AMI to a small canary group, monitor application health and performance, and then gradually roll it out to the remaining instances. I would also maintain rollback capability using the previous approved AMI, enable Terraform state locking, and use restricted IAM permissions. This approach balances automation with deployment safety.
