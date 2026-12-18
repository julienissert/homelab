# Runbook: Set up a new clone of the repository

- Applies to: this repository, on a Mac
- Last tested: Never as written (steps from the first setup, 2026-12-15)
- Duration: about 10 minutes
- Risk: Low (a clone without hooks can commit secrets or personal
  identifiers; CI still catches them, but only after the push, when they
  are already public)

## When to use

After a fresh `git clone`, on a new machine or after deleting the local
copy. Hooks and per-clone Git settings are not part of the repository and
are lost with every clone.

## Prerequisites

- Tools from Homebrew: `age`, `sops`, `gitleaks`, `pre-commit`, `gh`.
- Daily age key in `~/.config/sops/age/keys.txt` (chmod 600), and in
  `~/.zshrc`:

  ```sh
  export SOPS_AGE_KEY_FILE="$HOME/.config/sops/age/keys.txt"
  ```

- Personal-identifier list in `~/.config/homelab/interdits.txt`
  (chmod 600, one literal string per line). Without it every commit is
  blocked, on purpose.

## Steps

1. Clone and enter the repository.

   ```sh
   git clone git@github.com:<username>/homelab.git && cd homelab
   ```

2. Install the hooks and the readable SOPS diff.

   ```sh
   pre-commit install
   git config diff.sopsdiffer.textconv "sops decrypt"
   ```

   Expected: `pre-commit installed at .git/hooks/pre-commit`.

3. Use the GitHub no-reply e-mail for commits in this clone.

   ```sh
   git config user.email "<id>+<username>@users.noreply.github.com"
   ```

4. Run every hook once on every tracked file (downloads the hook
   environments the first time).

   ```sh
   pre-commit run --all-files
   ```

   Expected: every hook `Passed` or `Skipped`.

5. Only if `interdits.txt` changed since the last time: update the CI
   copy of the list.

   ```sh
   gh secret set FORBIDDEN_PATTERNS < ~/.config/homelab/interdits.txt
   ```

## Check

- The public keys match in both files (no output expected):

  ```sh
  diff <(grep -o 'age1pq1[0-9a-z]*' .sops.yaml) <(grep -o 'age1pq1[0-9a-z]*' recipients.txt)
  ```

- No secret in the full history:

  ```sh
  gitleaks git . --redact --no-banner
  ```

- No personal identifier in the full history (expected: `0`):

  ```sh
  git log -p --all | grep -iFf <(grep -vE '^[[:space:]]*(#|$)' ~/.config/homelab/interdits.txt) | wc -l
  ```

## Rollback

Nothing to undo: delete the clone and start again.

## Notes

- The filter in the last check drops blank lines: a blank pattern would
  match every line.
- A hook that prints "files were modified by this hook" has fixed the
  file: `git add` it again, then commit.
