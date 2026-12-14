#!/usr/bin/env bash

KODAS=0
PAVYKO=0
KLAIDA=0

.http-statusas.sh 200 2>dev/null || KODAS=$?

if [[ $KODAS -eq 0 ]]; then
	echo "200 patikra pavyko"
else
	echo "200 patikra nerasta"
	exit 1
fi
