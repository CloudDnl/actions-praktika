#!/usr/bin/env bash

S=./scripts/sveikas.sh
PASS=0
FAIL=0

echo "Testas: $S"

#1 name check
OUT=$("$S" Ona 2>/dev/null)
KODAS=$?

if [ "$OUT" == $'sveiki, Ona\nPasveikintas: 1' ] && [ $KODAS -eq 0 ]; then
  echo "✅Isvestis sutapo"
  PASS=$((PASS + 1))
else
  echo "❌Isvestis nesutapo"
  echo "Gauta (KODAS $KODAS): $OUT"
  FAIL=$((FAIL + 1))
fi

#2 no arg check
OUT=$("$S" 2>/dev/null)
KODAS=$?

if [ -z "$OUT" ] && [ "$KODAS" -eq 2 ]; then
  echo "✅Be argumento: stdout tuscias, kodas 2"
  PASS=$((PASS + 1))
else
  echo "❌Be argumento: tiketasi tuscio stdout ir kodas 2"
  echo "Gauta (KODAS $KODAS): $OUT"
  FAIL=$((FAIL + 1))
fi

#3 instruction works
if ! printf '%s\n' "$OUT" | grep -q "naudojimas"; then
  echo "✅Instrukcija veikia"
  PASS=$((PASS + 1))
else
  echo "❌Instrukcija veikia"
  echo "Gauta: $OUT"
  FAIL=$((FAIL + 1))
fi

#end
echo "Islaikyta $PASS / $((PASS + FAIL))"
if [ "$FAIL" -gt 0 ]; then
  exit 1
fi
