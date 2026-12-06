#!/usr/bin/env bash
set -euo pipefail

echo "Running Terraform drift detection..."
terraform init -input=false
set +e
terraform plan -detailed-exitcode -input=false
EXIT_CODE=$?
set -e

if [ "$EXIT_CODE" -eq 0 ]; then
  echo "No infrastructure drift detected."
elif [ "$EXIT_CODE" -eq 2 ]; then
  echo "DRIFT DETECTED: Infrastructure differs from Terraform state!"
  exit 2
else
  echo "ERROR: Terraform plan failed with exit code $EXIT_CODE"
  exit "$EXIT_CODE"
fi
