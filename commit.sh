#!/usr/bin/env bash
set -euo pipefail

if [ $# -eq 0 ]; then
  read -r -p "Commit message: " msg
else
  msg="$*"
fi

if [ -z "${msg// /}" ]; then
  echo "Empty message. Aborting." >&2
  exit 1
fi

git add .
git status
echo
read -r -p "Commit \"$msg\" and push? [y/N] " ans

case "$ans" in
[yY]) ;;
*)
  git reset -q
  echo "Canceled. Nothing committed."
  exit 0
  ;;
esac

git commit -m "$msg"
git push
