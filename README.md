# platform-lab

Local Kubernetes and Terraform lab for building two Python services and deploying them to a `kind` cluster.

This repository is best treated as a focused local-learning project, not a production platform. The clean supported path in this repo is:

1. build the app images locally
2. create a `kind` cluster
3. load the images into the cluster
4. deploy with Kubernetes manifests or Terraform
5. verify the apps with `kubectl port-forward`

This repo complements the other two portfolio repositories:

- `terraform-templates`: reusable platform templates
- `demo-app`: workload repo consuming those templates
- `platform-lab`: local validation lab for Kubernetes and Terraform workflows

## Included Components

- `fast_app/`: FastAPI demo service
- `flask_app/`: Flask demo service
- `infrastructure/k8s/`: Kubernetes manifests for both apps
- `infrastructure/terraform/`: Terraform version of the same Kubernetes deployment model
- `scripts/`: local helper scripts for build, cluster creation, image loading, and deployment
- `monitoring/`: monitoring examples and reference material
- `database/` and `docker-compose.yaml`: separate experimental/local stack material, not required for the `kind` path

## Prerequisites

- Docker Desktop or Docker Engine
- `kubectl`
- `kind`
- Terraform
- Python 3

## Quick Start

### 1. Create the cluster

```bash
./scripts/create-kind-cluster.sh
```

### 2. Build the local images

```bash
./scripts/start-app.sh
```

This builds the exact image tags referenced by the manifests and Terraform:

- `localhost/fast-app:dev`
- `localhost/flask-app:dev`

### 3. Load images into kind

```bash
./scripts/load-kind-images.sh
```

### 4A. Deploy with Kubernetes manifests

```bash
./scripts/deploy-kind-manifests.sh
```

By default, this deploys into the `platform-lab` namespace.

### 4B. Or deploy with Terraform

```bash
./scripts/deploy-kind-terraform.sh
```

Terraform uses [`infrastructure/terraform/variables.tf`](./infrastructure/terraform/variables.tf) to resolve the kubeconfig path. The default is `~/.kube/config`.

## GitHub Actions

GitHub Actions in this repository are validation-only. The workflow checks shell script syntax and Terraform formatting/validation on GitHub-hosted runners, but it does not create a `kind` cluster, load images, or deploy infrastructure.

Local deployment is still intended to run from a developer machine with Docker, `kind`, `kubectl`, and Terraform installed.

## Verify The Apps

In one terminal:

```bash
kubectl port-forward -n platform-lab svc/fast-app 8080:80
```

In another:

```bash
python3 scripts/check_health.py http://localhost:8080/health
```

For the Flask app:

```bash
kubectl port-forward -n platform-lab svc/flask-app 8081:80
python3 scripts/check_health.py http://localhost:8081/health
```

You can also inspect the namespace directly:

```bash
kubectl get all -n platform-lab
```

## Cleanup

Delete the namespace-based manifest deployment:

```bash
./scripts/cleanup-kind-manifests.sh
```

Or destroy the Terraform-managed deployment:

```bash
./scripts/destroy-kind-terraform.sh
```

To remove the whole local cluster:

```bash
./scripts/delete-kind-cluster.sh
```

## Notes

- The Kubernetes services are `ClusterIP`, so `port-forward` is the intended local access method.
- The compose/database/LocalStack path is not part of the minimal `kind` deployment flow.
- Do not run the manifest and Terraform deployment paths against the same namespace at the same time.
- If you want to use this repo as part of a broader CI/CD demo, pair it with the reusable workflows in `terraform-templates`.
