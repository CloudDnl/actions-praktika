#!/usr/bin/env bash

if [[ -f "$1" ]]; then
  echo "Failas yra"
  exit 0
else
  echo "Failo nera"
  exit 1
fi
