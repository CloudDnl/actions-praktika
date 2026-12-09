#!/usr/bin/env bash

if [[ -d "$1" ]]; then
  echo "Aplankalas yra"
  exit 0
else
  echo "Aplankalo nera"
  exit 1
fi
