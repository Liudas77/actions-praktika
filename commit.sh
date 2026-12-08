#!/usr/bin/env bash

git status

read -p "Ar norite issiusti pakeitimus (taip/ne): " atsakymas

if [ "$atsakymas" = "taip" ]; then
	if [ -n "$1" ]; then
		zinute="$1"
	else
		read -p "Iveskite commit zinute: " zinute
	fi

	git add .
	git commit -m "$zinute"
	git push
else
	echo "Siuntimas nutrauktas."
fi
