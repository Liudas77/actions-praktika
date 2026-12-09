#!/usr/bin/env bash

./failai/failo-patikra.sh README.md

if [ $? -ne 0 ]; then
	echo "Klaida: README.md turejo buti rastas"
	exit 1
fi

./failai/failo-patikra.sh neegzistuojantis-failas.txt
if [ $? -ne 1 ]; then
	echo "KLAIDA: neegzistuojantis failas neturejo buti rastas"
	exit 1
fi

echo "Visi testai pavyko"
exit 0

