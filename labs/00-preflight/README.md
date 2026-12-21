# Lab 00 — Preflight

Goal: prove that your local machine can identify the correct AWS account and region before you create anything.

Run:

```bash
chmod +x check.sh
./check.sh
```

Expected result: `get-caller-identity` returns your AWS account ID and an ARN for your SSO/IAM identity.

If it fails, configure an SSO profile first:

```bash
aws configure sso
aws configure list-profiles
AWS_PROFILE=your-profile aws sts get-caller-identity
```

Never proceed if the account ID is not the account you intend to use.

