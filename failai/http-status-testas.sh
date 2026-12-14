#!/usr/bin/env bash

PASS=0
FAIL=0

# 200 should succeed
if ./failai/http-status.sh 200 >/dev/null 2>&1; then
  echo "200 patikra pavyko"
  PASS=$((PASS + 1))
else
  echo "200 patikra nepavyko"
  FAIL=$((FAIL + 1))
  exit 1
fi

# 500 should fail
if ! ./failai/http-status.sh 500 >/dev/null 2>&1; then
  echo "500 patikra pavyko"
  PASS=$((PASS + 1))
else
  echo "500 patikra nepavyko"
  FAIL=$((FAIL + 1))
  exit 1
fi

echo "Pavyko: $PASS is $((PASS + FAIL))"
