#!/usr/bin/env bash
# rollback.sh — Roll back the Lab 2 deployment to the previous revision
set -euo pipefail

NAMESPACE="${NAMESPACE:-default}"
KUBECONFIG_PATH="${KUBECONFIG_PATH:-$HOME/.kube/config}"
REVISION="${REVISION:-}"  # leave empty to roll back to previous revision

echo "⚠️  Initiating rollback for lab2-app in namespace '${NAMESPACE}'..."

if [[ -n "${REVISION}" ]]; then
  kubectl --kubeconfig="${KUBECONFIG_PATH}" -n "${NAMESPACE}" \
    rollout undo deployment/lab2-app --to-revision="${REVISION}"
else
  kubectl --kubeconfig="${KUBECONFIG_PATH}" -n "${NAMESPACE}" \
    rollout undo deployment/lab2-app
fi

echo "▶  Waiting for rollback rollout to complete..."
kubectl --kubeconfig="${KUBECONFIG_PATH}" -n "${NAMESPACE}" \
  rollout status deployment/lab2-app --timeout=180s

echo "✅  Rollback complete."
kubectl --kubeconfig="${KUBECONFIG_PATH}" -n "${NAMESPACE}" \
  get pods -l app=lab2-app
