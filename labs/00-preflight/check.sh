#!/usr/bin/env bash
set -euo pipefail
echo "== Local tools =="
aws --version
terraform version | head -n 1
git --version
echo "== AWS identity =="
aws sts get-caller-identity
echo "== Active AWS configuration =="
aws configure list
echo "Success: CLI authentication works. Next: ../01-s3-iam"
