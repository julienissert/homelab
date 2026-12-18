# Changelog

All notable changes to this project are documented here.
Format: [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).
One release per roadmap step (`v0.1-router`, `v0.2-monitoring`, ...).

## [Unreleased]

### Added

- Repository skeleton: README, licenses, REUSE.
- Secret handling: SOPS + post-quantum age (daily and rescue keys).
- Pre-commit hooks: gitleaks, SOPS check, personal-identifier check.
- CI: gitleaks on the full history, pre-commit on all files; Dependabot for
  pinned actions.
- Templates for ADRs, runbooks and postmortems.
- ADR 0006: make the repository public on GitHub.
- Runbook: set up a new clone of the repository.
- Journal of the repository setup (`docs/journal/repo/`).

### Changed

- The repository is public (ADR 0001).
