#!/usr/bin/env bash

KOAS=0
PASS=0
FAIL=0

# status correct test
./failai/http-status.sh 200 | KODAS=$?

if [[ $KODAS -eq 0 ]]; then
  echo "200 patikra pavyko"
  PASS=$((PASS + 1))
else
  echo "200 patikra nepavyko"
  FAIL=$((FAIL + 1))
  exit 1
fi

# status not right test
./failai/http-status.sh 500 | KODAS=$?

if [[ $KODAS -ne 1 ]]; then
  echo "500 patikra pavyko"
  PASS=$((PASS + 1))
else
  echo "500 patikra nepavyko"
  FAIL=$((FAIL + 1))
  exit 1
fi

echo "Pavyko: $PASS is $((PASS + FAIL))"
