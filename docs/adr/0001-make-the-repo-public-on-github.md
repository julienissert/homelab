# 0001. Make the repository public on GitHub

- Status: Accepted
- Date: 2026-12-17

## Context

- The repository holds the homelab's configuration and documentation,
  and is meant to show the work (blog, portfolio).
- Secrets are SOPS-encrypted. Personal identifiers (shared Wi-Fi name,
  MAC addresses, public IP, serial numbers, flatmates) are blocked by a
  pre-commit hook and again in CI.
- First plan: a private GitHub repository for daily work, and later a
  read-only public mirror on a self-hosted Forgejo, after a review of the
  full history.
- GitHub Pages on the free plan only publishes from public repositories.

## Options

1. **Private GitHub only**: nothing leaks by mistake. Nobody sees the
   work; no GitHub Pages on the free plan.
2. **Private GitHub + public Forgejo mirror (first plan)**: one review
   gate before anything is public. Needs a Forgejo server first, and a
   second copy to maintain; the work stays hidden until then.
3. **Public GitHub**: the work is visible as it is built, GitHub Pages
   from the same repository, unlimited free CI minutes. Every push is
   published at once, and a leak can be copied before it is removed.

## Decision

We will make the GitHub repository public, because the work is meant to
be shown as it is built, with the blog on GitHub Pages, and the leak
checks already run on every commit and every push.

## Consequences

- Every push is public: the personal-identifier list must be complete
  before a push, not before a mirror.
- A secret or identifier that reaches GitHub counts as leaked: change it
  at the source, purge the history, write a post-mortem. A purge does not
  undo forks or caches.
- The licences (PolyForm Noncommercial, CC BY-NC-SA, text and data mining
  reservation) state the terms; they do not technically stop copying or
  scraping.
- Repository secrets such as `FORBIDDEN_PATTERNS` are not passed to
  workflows run from forks.
- The Forgejo mirror is no longer needed for visibility; it stays an
  option as an off-GitHub copy.
- Revisit: if a personal identifier leaks, or if the flatmates object to
  the flat's network being described in public.
