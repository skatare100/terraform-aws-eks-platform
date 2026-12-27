#!/usr/bin/env bash
set -euo pipefail
terraform fmt -check -recursive
for env in dev prod; do
  terraform -chdir="environments/$env" init -backend=false
  terraform -chdir="environments/$env" validate
done
echo "all environments valid"
