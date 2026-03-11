#!/usr/bin/env bash
set -euo pipefail

# Build the local app images using the exact tags referenced by the kind manifests/Terraform.
docker build -t localhost/fast-app:dev fast_app
docker build -t localhost/flask-app:dev flask_app

echo "Built:"
echo "  localhost/fast-app:dev"
echo "  localhost/flask-app:dev"
