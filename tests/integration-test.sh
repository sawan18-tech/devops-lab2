#!/usr/bin/env bash
# integration-test.sh — Run integration tests against a live instance
set -euo pipefail

BASE_URL="${BASE_URL:-http://localhost:5000}"
PASS=0
FAIL=0

check() {
  local desc="$1"
  local expected="$2"
  local actual="$3"
  if [[ "${actual}" == "${expected}" ]]; then
    echo "  ✅  PASS: ${desc}"
    ((PASS++))
  else
    echo "  ❌  FAIL: ${desc} — expected '${expected}', got '${actual}'"
    ((FAIL++))
  fi
}

echo "Running integration tests against ${BASE_URL}"
echo "================================================"

# Health check
STATUS=$(curl -s -o /dev/null -w "%{http_code}" "${BASE_URL}/health")
check "GET /health returns 200" "200" "${STATUS}"

# Readiness check
STATUS=$(curl -s -o /dev/null -w "%{http_code}" "${BASE_URL}/ready")
check "GET /ready returns 200" "200" "${STATUS}"

# Home endpoint
STATUS=$(curl -s -o /dev/null -w "%{http_code}" "${BASE_URL}/")
check "GET / returns 200" "200" "${STATUS}"

# Echo endpoint
ECHO_BODY=$(curl -s -X POST "${BASE_URL}/echo" \
  -H "Content-Type: application/json" \
  -d '{"ping":"pong"}')
ECHO_VAL=$(echo "${ECHO_BODY}" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d['echo']['ping'])")
check "POST /echo returns echoed data" "pong" "${ECHO_VAL}"

# Metrics endpoint
STATUS=$(curl -s -o /dev/null -w "%{http_code}" "${BASE_URL}/metrics")
check "GET /metrics returns 200" "200" "${STATUS}"

echo "================================================"
echo "Results: ${PASS} passed, ${FAIL} failed"
[[ "${FAIL}" -eq 0 ]]
