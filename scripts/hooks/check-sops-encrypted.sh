#!/bin/sh
# pre-commit hook: every file under secrets/ must be a SOPS-encrypted file.
# For dotenv files, every value must be encrypted (no plaintext line slips in).
set -eu

rc=0
for f in "$@"; do
  case "$f" in
    secrets/*.sops.env | secrets/*.sops.yaml | secrets/*.sops.yml | secrets/*.sops.json) ;;
    *)
      echo "secrets/: only *.sops.(env|yaml|yml|json) files are allowed: $f" >&2
      rc=1
      continue
      ;;
  esac

  if ! grep -q 'ENC\[AES256_GCM' "$f"; then
    echo "Not SOPS-encrypted: $f" >&2
    rc=1
    continue
  fi

  case "$f" in
    *.sops.env)
      plain=$(grep -vE '^(#|$|sops_)' "$f" | grep -vE '^[A-Za-z_][A-Za-z0-9_]*=ENC\[AES256_GCM' || true)
      if [ -n "$plain" ]; then
        echo "Plaintext value(s) in $f (keys shown, values hidden):" >&2
        printf '%s\n' "$plain" | cut -d= -f1 >&2
        rc=1
      fi
      ;;
  esac
done

exit "$rc"
