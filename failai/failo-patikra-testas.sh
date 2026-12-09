#!/usr/bin/env bash

S=./failo-patikra.sh
PASS=0
FAIL=0

#1 README is 0
bash "$S" ../README.md >/dev/null
KODAS=$?
if [ "$KODAS" -eq 0 ]; then
  echo "✅Failas yra"
  PASS=$((PASS + 1))
else
  echo "❌Failas nerastas"
  echo "Gauta (KODAS $KODAS): $OUT"
  FAIL=$((FAIL + 1))
fi

#2 File doesn't exist 1
bash "$S" READMEEEEEE.md >/dev/null
KODAS=$?
if [ "$KODAS" -eq 1 ]; then
  echo "✅Failo nera, kodas 1"
  PASS=$((PASS + 1))
else
  echo "❌Failo nera, tiketasi 1"
  echo "Gauta (KODAS $KODAS): $OUT"
  FAIL=$((FAIL + 1))
fi

#end
echo "Islaikyta $PASS / $((PASS + FAIL))"
if [ "$FAIL" -gt 0 ]; then
  exit 1
fi
