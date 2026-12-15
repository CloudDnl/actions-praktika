#!/usr/bin/env bash
S=./vaisiai/vaisiai.sh
PASS=0
FAIL=0

# Patikra 1: du vaisiai (sena, nepakeista logika)
OUT=$("$S" Obuolys Burokas)
KODAS=$?

if [ "$OUT" == $'Pasirinktas vaisius: Obuolys\nPasirinktas vaisius: Burokas' ] && [ "$KODAS" -eq 0 ]; then
  echo "✅ Du vaisiai"
  PASS=$((PASS + 1))
else
  echo "❌ Du vaisiai (kodas $KODAS): $OUT"
  FAIL=$((FAIL + 1))
fi

# Patikra 2: vienas vaisius Obuolys (nauja)
OUT=$("$S" Obuolys)
KODAS=$?

if [ "$OUT" == "Pasirinktas vaisius: Obuolys" ] && [ "$KODAS" -eq 0 ]; then
  echo "✅ Obuolys"
  PASS=$((PASS + 1))
else
  echo "❌ Obuolys (kodas $KODAS): $OUT"
  FAIL=$((FAIL + 1))
fi

echo "Praeita: $PASS / $((PASS + FAIL))"

# Nesėkmės atveju nenulinis kodas
[ "$FAIL" -eq 0 ] || exit 1
exit 0
