#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="${1:-platform-lab}"

kubectl delete namespace "${NAMESPACE}" --ignore-not-found=true
