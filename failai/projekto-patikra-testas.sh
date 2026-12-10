#!/usr/bin/env bash

S=./projekto-patikra.sh
PASS=0
FAIL=0

#1 existing path
OUT=$("$S" projektas README.md config.txt 2>/dev/null)
KODAS=$?

if [ "$OUT" == $'Projektas paruoštas' ] && [ $KODAS -eq 0 ]; then
  echo "✅1 testas: tikėtasi 0, gauta $KODAS"
  PASS=$((PASS + 1))
else
  echo "❌1 testas: tikėtasi 0, gauta $KODAS"
  FAIL=$((FAIL + 1))
fi

#2 fake path
OUT=$("$S" fakeprojektas README.md config.txt 2>/dev/null)
KODAS=$?

if [ "$OUT" == $'Trūksta projekto aplanko arba failų' ] && [ $KODAS -eq 1 ]; then
  echo "✅2 testas: tikėtasi 1, gauta $KODAS"
  PASS=$((PASS + 1))
else
  echo "❌2 testas: tikėtasi 1, gauta $KODAS"
  FAIL=$((FAIL + 1))
fi

#end
echo "Islaikyta $PASS / $((PASS + FAIL))"
if [ "$FAIL" -gt 0 ]; then
  exit 1
fi
