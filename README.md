# homelab

A small, quiet, low-power homelab built in a shared flat: a firewalled "bubble"
network behind a router I am not allowed to touch, self-hosted services,
observability, and a lab to learn infrastructure as code and Kubernetes.

Built step by step and in public; each step gets a journal, decision
records, a tag and a write-up.

## Constraints

- Shared flat: no changes to the flat's network, no cable to the ISP box (yet).
- Small space, low noise, low power, second-hand hardware first.
- One machine, one role: DNS does not live on the application server.
- Public repository: no secret in clear, no personal identifier
  ([ADR 0006](docs/adr/0006-make-the-repository-public-on-github.md)).

## Roadmap

| Step | Scope | Status |
|---|---|---|
| 1 | Router / firewall "bubble" (OpenWrt, AdGuard Home, Tailscale) | Design |
| 2 | Control tower: monitoring, logs, alerting, SLOs | Planned |
| 3 | Application server: Debian, Docker Compose, Ansible, Caddy | Planned |
| 4 | Safety net: UPS, 3-2-1 backups, restore drills, postmortems | Planned |
| 5 | Personal devices: Linux, GrapheneOS | Planned |
| 6 | On-demand lab: IaC, Kubernetes, GitOps, security | Planned |
| 7 | OPNsense on a mini PC; the router becomes an access point | Planned |
| 8 | Energy and sensors (Home Assistant, ESPHome) | Planned |
| 9 | Local AI | Planned |

Status: Planned → Design (decisions written) → In progress → Done (tagged).

## Documentation

- [Journal](docs/journal/): what was done at each step, as it happened.
- [Decision records](docs/adr/README.md): why things are built this way.
- [Runbooks](docs/runbooks/README.md): how to install, back up and restore.
- [Postmortems](docs/postmortems/README.md): what broke and what changed.
- [Changelog](CHANGELOG.md): what changed, step by step.

## Layout

| Path | Content |
|---|---|
| `docs/journal/` | One log per setup and step (`repo/`, `router/`, ...) |
| `docs/adr/` | Architecture decision records |
| `docs/runbooks/` | Step-by-step operational procedures |
| `docs/postmortems/` | Real incidents and what changed afterwards |
| `secrets/` | SOPS-encrypted files only |
| `scripts/` | Helper scripts and Git hooks |
| `.github/` | CI (gitleaks on full history, pre-commit) and Dependabot |

## Secrets and privacy

Secrets are encrypted with [SOPS](https://github.com/getsops/sops) and
post-quantum [age](https://age-encryption.org) keys (`.sops.yaml`). Only
values are encrypted; key names stay readable. Two keys can decrypt: a daily
key and an offline rescue key.

Personal identifiers (Wi-Fi names, MAC addresses, public IP, serial
numbers) are blocked on every commit by a hook, from a list kept outside
the repository, and again in CI.

Setting up a clone: [runbook](docs/runbooks/set-up-a-new-clone.md).

## Licenses

- Code: [PolyForm Noncommercial 1.0.0](LICENSES/PolyForm-Noncommercial-1.0.0.txt)
- Documentation, ADRs and articles: [CC BY-NC-SA 4.0](LICENSES/CC-BY-NC-SA-4.0.txt)

This is source-available, not open source. Per-file licensing follows
[REUSE](https://reuse.software) (`REUSE.toml`).

**Text and data mining reservation:** the rights holder expressly reserves
the use of this repository's content for text and data mining, including AI
training (Article 4(3) of Directive (EU) 2019/790).
