# homelab

A small, quiet, low-power homelab built in a shared flat: a firewalled "bubble"
network behind a router I am not allowed to touch, self-hosted services,
observability, and a lab to learn infrastructure as code and Kubernetes.

Built step by step; each step gets a tag, decision records and a write-up.

## Constraints

- Shared flat: no changes to the flat's network, no cable to the ISP box (yet).
- Small space, low noise, low power, second-hand hardware first.
- One machine, one role: DNS does not live on the application server.

## Roadmap

| Step | Scope | Status |
|---|---|---|
| 1 | Router / firewall "bubble" (OpenWrt, AdGuard Home, Tailscale) | Planned |
| 2 | Control tower: monitoring, logs, alerting, SLOs | Planned |
| 3 | Application server: Debian, Docker Compose, Ansible, Caddy | Planned |
| 4 | Safety net: UPS, 3-2-1 backups, restore drills, postmortems | Planned |
| 5 | Personal devices: Linux, GrapheneOS | Planned |
| 6 | On-demand lab: IaC, Kubernetes, GitOps, security | Planned |
| 7 | OPNsense on a mini PC; the router becomes an access point | Planned |
| 8 | Energy and sensors (Home Assistant, ESPHome) | Planned |
| 9 | Local AI | Planned |

## Layout

| Path | Content |
|---|---|
| `docs/adr/` | Architecture decision records |
| `docs/runbooks/` | Step-by-step operational procedures |
| `docs/postmortems/` | Real incidents and what changed afterwards |
| `network/openwrt/` | Router configuration scripts and sanitized exports |
| `secrets/` | SOPS-encrypted files only |
| `scripts/` | Helper scripts and Git hooks |

## Secrets

Secrets are encrypted with [SOPS](https://github.com/getsops/sops) and
post-quantum [age](https://age-encryption.org) keys (`.sops.yaml`). Only
values are encrypted; key names stay readable. Two keys can decrypt: a daily
key and an offline rescue key.

One-time setup per clone:

```sh
pre-commit install
git config diff.sopsdiffer.textconv "sops decrypt"
```

## Licenses

- Code: [PolyForm Noncommercial 1.0.0](LICENSES/PolyForm-Noncommercial-1.0.0.txt)
- Documentation, ADRs and articles: [CC BY-NC-SA 4.0](LICENSES/CC-BY-NC-SA-4.0.txt)

This is source-available, not open source. Per-file licensing follows
[REUSE](https://reuse.software) (`REUSE.toml`).

**Text and data mining reservation:** the rights holder expressly reserves
the use of this repository's content for text and data mining, including AI
training (Article 4(3) of Directive (EU) 2019/790).
