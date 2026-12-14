#!/usr/bin/env bash

PASS=0
FAIL=0

# test 1: expected to FAIL
./failai/http-status.sh 200 >/dev/null 2>&1
KODAS=$?
if [[ $KODAS -eq 0 ]]; then
  echo "1 testas pavyko (kodas $KODAS)"
  PASS=$((PASS + 1))
else
  echo "1 testas nepavyko (kodas $KODAS)"
  FAIL=$((FAIL + 1))
fi

# test 2: expected to PASS
./failai/http-status.sh 500 >/dev/null 2>&1
KODAS=$?
if [[ $KODAS -ne 0 ]]; then
  echo "2 testas pavyko (kodas $KODAS)"
  PASS=$((PASS + 1))
else
  echo "2 testas nepavyko (kodas $KODAS)"
  FAIL=$((FAIL + 1))
fi

echo "Pavyko: $PASS | Nepavyko: $FAIL"

[[ $FAIL -gt 0 ]] && exit 1
exit 0
