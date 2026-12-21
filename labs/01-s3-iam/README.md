# Lab 01 — Private, versioned S3 bucket

A product team needs durable object storage with no public access and protection from accidental overwrites. This lab uses versioning, SSE-S3 encryption, and S3 Block Public Access.

Before creating resources, configure a budget and confirm your AWS identity. S3 usage may incur charges.

```bash
terraform init
terraform plan
terraform apply
BUCKET=$(terraform output -raw bucket_name)
aws s3api get-public-access-block --bucket "$BUCKET"
aws s3api get-bucket-versioning --bucket "$BUCKET"
```

When finished, empty every object version if you added objects, then run `terraform destroy`. Keep the local Terraform state until cleanup is complete.

Exam hook: Block Public Access is a guardrail; IAM and bucket policies govern permissions. Versioning helps recover overwrites and deletes.
