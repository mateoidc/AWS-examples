# AWS Certified Solutions Architect Associate — Hands-on Labs

## GitHub Codespaces

The `.devcontainer` configuration installs AWS CLI and Terraform when you create a Codespace from this repository. In GitHub, open the repository, choose **Code → Codespaces → Create codespace**. Wait for the container build to finish, then run `aws --version` and `terraform version` in the terminal. Codespaces may incur compute and storage charges; stop or delete the codespace when finished and check your GitHub usage.

AWS authentication is separate from GitHub authentication. Configure your own AWS identity inside the Codespace; never put credentials in this repository. AWS resources can incur charges even after the Codespace is stopped. Terraform state is local and ignored by Git: keep it safe until you have destroyed the resources it manages, and do not delete your Codespace before cleanup.

This is a cost-conscious, command-first lab environment for the SAA-C03 exam. It is intentionally small: each lab teaches one architecture decision, then gives you a way to prove it with the AWS CLI or Terraform.

## Before you build anything

1. Use a dedicated personal AWS account (not an employer or school account) while you learn.
2. Turn on MFA for the root user, then stop using root for daily lab work.
3. Create a budget and billing alert in the AWS Billing console before starting cost-bearing labs.
4. Prefer `us-east-1` unless a lab tells you otherwise; use one region consistently.
5. Never commit access keys, `.tfvars`, Terraform state, or screenshots containing account IDs.

## Tooling

| Tool | Purpose |
| --- | --- |
| AWS CLI v2 | Inspect, create, and verify AWS resources |
| Terraform | Readable infrastructure-as-code for selected labs |
| Docker | Optional local tooling later (LocalStack / diagrams) |
| Git | Track your notes and lab changes |

After AWS CLI is installed, authenticate with AWS IAM Identity Center (SSO) when possible:

```bash
aws configure sso
aws sts get-caller-identity
aws configure set region us-east-1
```

If this is a brand-new personal account without IAM Identity Center, create a least-privilege IAM learner identity with MFA. Do not paste credentials into this repository.

## Learning route

| Phase | Lab | What you learn | Cost profile |
| --- | --- | --- | --- |
| Foundation | `00-preflight` | Identity, region, CLI verification | Free |
| Storage | `01-s3-iam` | Buckets, encryption, versioning, least privilege | Usually free / tiny storage cost |
| Networking | next: VPC | Public/private subnets, route tables, SG vs NACL | Free until NAT / endpoints |
| Compute | next: EC2 + ASG | Launch templates, scaling, IAM roles | May incur EC2 cost |
| HA | next: ALB | Health checks and multi-AZ traffic | May incur hourly cost |
| Data | next: RDS/DynamoDB | Managed data, backups, multi-AZ choices | May incur cost |
| Serverless | next: Lambda/API Gateway | Event-driven designs | Free tier / usage-based |

**Rule:** before `apply`, say the architecture choice out loud; after it, verify the resource with CLI; when done, destroy it the same day.

## Fast start

```bash
cd labs/00-preflight
bash check.sh

cd ../01-s3-iam
terraform init
terraform plan
# Only after reviewing the plan:
terraform apply
terraform destroy
```

## Exam decision rule

Start every scenario with: **"Which requirement is non-negotiable: availability, security, performance, cost, or operations?"** Then eliminate services that violate it. The SAA exam rewards the managed, highly available option that meets the requirement with the least operational work.

