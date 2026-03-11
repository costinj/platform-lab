#!/usr/bin/env bash
set -euo pipefail

CLUSTER_NAME="${1:-platform-lab}"

kind load docker-image localhost/fast-app:dev --name "${CLUSTER_NAME}"
kind load docker-image localhost/flask-app:dev --name "${CLUSTER_NAME}"
