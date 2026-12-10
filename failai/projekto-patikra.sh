#!/usr/bin/env bash

if [ "$#" -ne 3 ]; then
	echo "Naudojimas: ./projekto-patikra.sh <aplankas> <failas1> <failas2>"
	exit 1
fi

aplankas="$1"
failas1="$2"
failas2="$3"

if [ -d "$aplankas" ] && [ -f "$aplankas/$failas1" ] && [ -f "$aplankas/nustatymai.txt" ]; then
	echo "Projektas paruostas"
	exit 0
else
	echo "Truksta aplanko arba failu"
	exit 1
fi
