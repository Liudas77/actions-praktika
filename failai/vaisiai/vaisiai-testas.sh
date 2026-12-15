#!/usr/bin/env bash

S=./vaisiai.sh
PASS=0
FAIL=0

OUT=$("$S" Obuolys Burokas)
KODAS=$?

if [ "$OUT" == $'Pasirinktas vaisius: Obuolys\nVaisius: Burokas' ] && [ "$KODAS" -eq 0 ]; then
  echo "✅ Du vaisiai"
  PASS=$((PASS + 1))
  exit 0
else
  echo "❌ Du vaisiai (kodas $KODAS): $OUT"
  FAIL=$((FAIL + 1))
  exit 1
fi

echo "Kodas: $PASS / $((PASS + FAIL))"

OUT=$("$S" Obuolys)
KODAS=$?
if [ "$OUT" == "Pasirinktas vaisius: Obuolys" ] && [ "$KODAS" -eq 0 ]; then
  echo "✓ Vienas vaisius"
  PASS=$((PASS + 1))
else
  echo "✗ Vienas vaisius (kodas $KODAS): $OUT"
  FAIL=$((FAIL + 1))
fi


if [ "$FAIL" -gt 0 ]; then
	exit 1
fi
