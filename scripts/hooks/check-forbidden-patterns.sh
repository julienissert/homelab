#!/bin/sh
# pre-commit hook: block personal identifiers (shared Wi-Fi name, public IP,
# MAC addresses, names...). The list lives OUTSIDE the repo, otherwise the
# list itself would leak them. One literal string per line, # for comments.
set -eu

list="${HOMELAB_FORBIDDEN:-$HOME/.config/homelab/interdits.txt}"

if [ ! -r "$list" ]; then
  echo "Forbidden-pattern list not found: $list" >&2
  echo "Create it (one literal string per line) or set HOMELAB_FORBIDDEN." >&2
  exit 1
fi

found=0
count=0
# Read one pattern per line; skip comments and blank lines. No temp file.
while IFS= read -r pattern || [ -n "$pattern" ]; do
  case "$pattern" in
    '' | \#*) continue ;;
  esac
  case "$pattern" in
    *[![:space:]]*) ;;
    *) continue ;;
  esac
  count=$((count + 1))
  # -I skips binary files, -i ignores case, -F literal string, -n line numbers.
  if grep -nIiF -e "$pattern" -- "$@"; then
    found=1
  fi
done < "$list"

if [ "$count" -eq 0 ]; then
  echo "Forbidden-pattern list is empty: $list" >&2
  exit 1
fi

if [ "$found" -eq 1 ]; then
  echo "Commit blocked: personal identifier found (lines above)." >&2
  exit 1
fi
