# Work Machine Environment (template)

This is a template. The real values live in `environment.md` in the same
directory, which is **not versioned**: machine names, IPs, and provider
endpoints belong to the operator, not to the methodology.

To set up a new machine, copy this file to `environment.md` and fill the table.

## Hosts and access

| Purpose | Value |
|---|---|
| Hostname | `<work-host>` |
| User | `<user>` |
| LAN IP | `<lan-ip>` |
| LAN SSH alias | `<lan-alias>` |
| Tailscale IP | `<tailscale-ip>` |
| MagicDNS | `<host>.<tailnet>.ts.net` |
| Tailscale SSH alias | `<tailscale-alias>` |
| Authentication | SSH public key only |

Prefer the LAN alias. Fall back to the Tailscale alias when LAN is unavailable.
Do not change network or SSH authentication settings just to recover a
connection; diagnose first.

## Machine

- OS and architecture
- CPU / RAM / disk at the last check
- GPU and CUDA availability
- Docker availability and which user may use it
- Power behavior (sleep/suspend masked or not)
- Tailscale key expiry, if it matters for the operator

## Important paths

- Project root: `$PROJECT_ROOT`
- Default AI task/output root: `$PROJECT_ROOT/_codex`
- Persistent tmux helper: `~/<path>/dev-session`
- Editor remote workspace: `$PROJECT_ROOT`
- SSH hardening drop-in and its backups
- Config or state files an agent must not print

## Installed tools

List only what the operator actually relies on, with versions at the last
check. Run `scripts/remote-check.sh` for live state instead of trusting this
list.

## AI routes

Describe each route as: wrapper command, provider, upstream endpoint, API
format, model, secret location, config location. Never put the secret value
itself here; store it in a mode-600 file outside the repo.

## Safety-sensitive files

- SSH private keys
- Provider secret files
- Provider config and SQLite databases
- Project `.env` files and production credentials

Do not print their contents. Do not copy them to an output directory.

## Known recovery points

Backups worth keeping for rollback, with dates. This section is instance data:
delete it when you publish a template.
