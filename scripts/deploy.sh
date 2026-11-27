#!/usr/bin/env bash
# deploy.sh — Build, push, and roll out the Lab 2 app to Kubernetes
set -euo pipefail

REGISTRY="${REGISTRY:-ghcr.io/your-org}"
IMAGE_NAME="${IMAGE_NAME:-lab2-app}"
TAG="${TAG:-$(git rev-parse --short HEAD)}"
NAMESPACE="${NAMESPACE:-default}"
KUBECONFIG_PATH="${KUBECONFIG_PATH:-$HOME/.kube/config}"

FULL_IMAGE="${REGISTRY}/${IMAGE_NAME}:${TAG}"

echo "▶  Building Docker image: ${FULL_IMAGE}"
docker build -t "${FULL_IMAGE}" ./app

echo "▶  Pushing image to registry..."
docker push "${FULL_IMAGE}"

echo "▶  Updating deployment image..."
kubectl --kubeconfig="${KUBECONFIG_PATH}" -n "${NAMESPACE}" \
  set image deployment/lab2-app lab2-app="${FULL_IMAGE}"

echo "▶  Waiting for rollout to complete..."
kubectl --kubeconfig="${KUBECONFIG_PATH}" -n "${NAMESPACE}" \
  rollout status deployment/lab2-app --timeout=300s

echo "✅  Deployment complete: ${FULL_IMAGE}"
