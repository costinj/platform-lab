#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="${1:-platform-lab}"

kubectl create namespace "${NAMESPACE}" --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -n "${NAMESPACE}" -f infrastructure/k8s/fast-app
kubectl apply -n "${NAMESPACE}" -f infrastructure/k8s/flask-app

kubectl rollout status -n "${NAMESPACE}" deployment/fast-app --timeout=120s
kubectl rollout status -n "${NAMESPACE}" deployment/flask-app --timeout=120s

echo "Services deployed in namespace '${NAMESPACE}'."
echo "Use one of these in a second terminal:"
echo "  kubectl port-forward -n ${NAMESPACE} svc/fast-app 8080:80"
echo "  kubectl port-forward -n ${NAMESPACE} svc/flask-app 8081:80"
