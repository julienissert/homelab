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
  # -H file name, -n line number, -I skip binary, -i ignore case, -F literal.
  if [ "${HOMELAB_FORBIDDEN_REDACT:-0}" = 1 ]; then
    # CI logs: print file:line only, never the matched text.
    hits=$(grep -HnIiF -e "$pattern" -- "$@" | cut -d: -f1,2)
  else
    hits=$(grep -HnIiF -e "$pattern" -- "$@") || true
  fi
  if [ -n "$hits" ]; then
    printf '%s\n' "$hits"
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
