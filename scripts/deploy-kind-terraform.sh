#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="${1:-platform-lab}"

terraform -chdir=infrastructure/terraform init
terraform -chdir=infrastructure/terraform apply -auto-approve -var "namespace=${NAMESPACE}"
