#!/usr/bin/env bash
# P18 fixture: one top-level quoted list of N fixnums, kept live by a set-car!.  Usage: gen-quoted-list.sh N > FILE
n="$1"
printf '(define x (quote ('
i=0; while [ "$i" -lt "$n" ]; do printf '1 '; i=$((i + 1)); done
printf ')))\n(set-car! x 2)\n'
