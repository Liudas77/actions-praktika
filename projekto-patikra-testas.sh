#!/usr/bin/env bash

./projekto-patikra.sh projektas README.md config.txt > /dev/null
KODAS1=$?

if [ "$KODAS1" -ne 0 ]; then
    echo "Klaida (a): tikėtasi 0, bet gauta $KODAS1"
    exit 1
fi

./projekto-patikra.sh neegzistuojantis_aplankas README.md config.txt > /dev/null
KODAS2=$?

if [ "$KODAS2" -ne 1 ]; then
    echo "Klaida (b): tikėtasi 1, bet gauta $KODAS2"
    exit 1
fi

echo "Visi testai sėkmingi!"
exit 0

