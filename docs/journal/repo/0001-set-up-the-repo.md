# Repo 0001: set up the repository

- Dates: 2026-12-15 to 2026-12-17
- Result: public GitHub repository that checks for secrets and personal
  identifiers on every commit and every push

## Goal

One repository for the homelab's configuration and documentation that
never leaks a secret or a personal identifier, and that can be shown as
the work goes on.

## Commit 1: repository skeleton

`chore: bootstrap repo skeleton (sops, gitleaks, pre-commit, licences)`

- Tools on the Mac, from Homebrew: age, sops, gitleaks, pre-commit.
- Two age keys (post-quantum, `age1pq1…`):
  - daily key in `~/.config/sops/age/keys.txt`, never copied;
  - rescue key encrypted with a passphrase, kept offline (USB keys and
    cloud), never in the repository.
- Only the public keys are in the repository (`.sops.yaml`,
  `recipients.txt`). Either key alone can decrypt.
- `.sops.yaml`: every `secrets/*.sops.*` file is encrypted for both keys.
- `.gitignore` (private keys, decrypted files, router archives) and
  `.gitattributes` (readable SOPS diffs, LF line endings for scripts).
- pre-commit hooks, run on every `git commit`:
  - files over 500 KB and private-key headers refused;
  - gitleaks on the staged changes;
  - `secrets/` must only hold encrypted SOPS files;
  - personal identifiers blocked, from a list kept outside the
    repository.
- Licences, per file with `REUSE.toml`: code under PolyForm
  Noncommercial 1.0.0, documentation under CC BY-NC-SA 4.0, plus a
  text and data mining reservation.

## Commit 2: CI, templates, public repository

- GitHub Actions CI, the safety net for a skipped hook
  (`--no-verify`, or a clone without `pre-commit install`):
  - gitleaks on the full history;
  - the same hooks on every tracked file;
  - actions pinned by commit SHA, the gitleaks download checked by
    SHA-256;
  - the forbidden-pattern list comes from a repository secret, and the
    CI logs only show `file:line`, never the matched text.
- `check-forbidden-patterns.sh`: redacted mode for the CI logs.
- `.sops.yaml` and `recipients.txt`: the real public keys replace the
  placeholders.
- Dependabot: one grouped pull request per month for the action SHAs.
- Templates and indexes for ADRs, runbooks and post-mortems.
- Runbook to set up a new clone.
- ADR 0006: the repository is public.

## The repository goes public (2026-12-17)

- First plan: a private GitHub repository, and later a read-only public
  mirror on a self-hosted Forgejo, after a review of the full history.
- Changed: the GitHub repository itself is public
  ([ADR 0001](../../adr/0001-make-the-repo-public-on-github.md)).
- Public at that moment: the two skeleton commits only.
- Consequence: the review that was planned once, before the mirror, now
  has to pass before every push.

## Layers of protection

| Layer | When | Can be bypassed? |
|---|---|---|
| `.gitignore` | `git add` | Yes, with `git add -f` |
| pre-commit hooks | `git commit` | Yes, with `--no-verify` |
| CI | `git push` | No, but the commit is already public |
| Personal-identifier list kept complete | Before every push | — |

## Working method decided

- The repository is in English; personal notes stay in French.
- One branch per big step, a few commits, then a merge into `main`.
- One journal per setup and step, in `docs/journal/<setup>/`: the raw
  material for ADRs, post-mortems and blog posts.
- ADR and README are written at the end of a step, once it is done.
- A post-mortem is written as soon as something breaks.

## To write up later

- Blog: building a homelab repository in public without leaking the
  flat (secrets, personal identifiers, layers of checks).
