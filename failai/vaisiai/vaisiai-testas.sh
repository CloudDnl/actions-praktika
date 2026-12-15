#!/usr/bin/env bash
#temp comment
S=./vaisiai/vaisiai.sh
PASS=0
FAIL=0

OUT=$("$S" Obuolys Burokas)
KODAS=$?

if [ "$OUT" == $'Pasirinktas vaisius: Obuolys\nPasirinktas vaisius: Burokas' ] && [ "$KODAS" -eq 0 ]; then
  echo "✅ Du vaisiai"
  PASS=$((PASS + 1))
  echo "Praeita: $PASS / $((PASS + FAIL))"
  exit 0
else
  echo "❌ Du vaisiai (kodas $KODAS): $OUT"
  FAIL=$((FAIL + 1))
  echo "Praeita: $PASS / $((PASS + FAIL))"
  exit 1
fi
