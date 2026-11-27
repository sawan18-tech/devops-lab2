#!/usr/bin/env bash
# health-check.sh — Check the health of Lab 2 app pods and endpoints
set -euo pipefail

NAMESPACE="${NAMESPACE:-default}"
SERVICE_NAME="${SERVICE_NAME:-lab2-app-service}"
HEALTH_PATH="${HEALTH_PATH:-/health}"
PORT="${PORT:-5000}"

echo "=== Pod Status ==="
kubectl -n "${NAMESPACE}" get pods -l app=lab2-app -o wide

echo ""
echo "=== Deployment Status ==="
kubectl -n "${NAMESPACE}" get deployment lab2-app

echo ""
echo "=== Recent Pod Events ==="
kubectl -n "${NAMESPACE}" describe deployment lab2-app | grep -A 10 "Events:"

echo ""
echo "=== Testing /health endpoint via port-forward ==="
kubectl -n "${NAMESPACE}" port-forward svc/"${SERVICE_NAME}" 18080:80 &
PF_PID=$!
sleep 3

HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" "http://localhost:18080${HEALTH_PATH}")
kill "${PF_PID}" 2>/dev/null || true

if [[ "${HTTP_CODE}" == "200" ]]; then
  echo "✅  Health check passed (HTTP ${HTTP_CODE})"
else
  echo "❌  Health check failed (HTTP ${HTTP_CODE})"
  exit 1
fi
