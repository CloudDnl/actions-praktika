#!/usr/bin/env bash
#temp comment
S=./vaisiai/vaisiai.sh
PASS=0
FAIL=0

OUT=$("$S" Obuolys Burokas)
KODAS=$?

if [ "$OUT" == $'Vaisius: Obuolys\nVaisius: Burokas' ] && [ "$KODAS" -eq 0 ]; then
  echo "✅ Du vaisiai"
  PASS=$((PASS + 1))
  exit 0
else
  echo "❌ Du vaisiai (kodas $KODAS): $OUT"
  FAIL=$((FAIL + 1))
  exit 1
fi

echo "Kodas: $PASS / $((PASS + FAIL))"
