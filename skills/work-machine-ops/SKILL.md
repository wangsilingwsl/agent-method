---
name: work-machine-ops
description: 操作公司 Ubuntu 工作站（SSH/Tailscale）：开发、文件、Docker、测试、常驻 tmux、Codex/Claude 运行。用户点名工作机时使用，不用于 Mac 本地任务。
---

# Work Machine Ops

Use the company Ubuntu workstation as the execution machine and the Mac as the control console. Keep source code, builds, containers, test data, and long-running jobs on the workstation.

## Operating contract

- Treat the user's explicit **output target** as authoritative.
  - Absolute remote path: use it exactly on the workstation.
  - Relative remote path: resolve it under `$PROJECT_ROOT`.
  - Omitted target and user-facing artifacts are needed: create `$PROJECT_ROOT/_codex/<YYYYMMDD-HHMMSS>-<slug>/`.
  - Mac output path: run the work remotely and copy only explicitly requested final artifacts there. Never copy a source tree, `.git`, build caches, Docker volumes, or secrets.
- Do not assume the Mac projectless output directory is the work-machine target.
- Do not sync company code to the Mac by default. Do not use iCloud, Dropbox, SMB, SFTP mirroring, or a local Mac clone.
- Prefer the LAN alias `company-work`; fall back to `company-work-ts` when LAN is unavailable. Both are defined in `~/.ssh/config`.
- Use SSH public-key authentication only. Never request, print, echo, or persist a password or API key in chat.
- Before mutating files, inspect the target and current Git state. Use a branch or worktree for AI-driven changes. Preserve unrelated user changes.
- Do not make destructive or system-wide changes to SSH, Tailscale, firewall, users, storage, or boot behavior unless the current request explicitly authorizes them. Back up changed configuration and verify with the relevant syntax/health check.
- Long jobs and AI sessions must run under tmux, not in the foreground of a disconnectable SSH command. Record logs and exit status.
- The user has authorized the existing Command Code AI routes. Do not send unrelated secrets, production data, or whole-home content. Do not broaden to a new AI provider without an explicit request.

## Start here

1. Read the local `references/environment.md` (untracked, operator-specific) for host facts, paths, services, and known caveats; `$PROJECT_ROOT` is defined there. If that file is missing, copy `references/environment.example.md` to `environment.md` and ask the user to fill it before acting.
2. Run `scripts/remote-check.sh` when the host state is unknown or the task depends on SSH, Docker, tmux, or AI routing.
3. Read [references/workflows.md](references/workflows.md) when the task involves long jobs, AI coding, Docker, tmux, or artifact placement.
4. Use `scripts/remote-exec.sh '<command>'` for one-off remote commands with automatic LAN/Tailscale fallback.
5. Use `scripts/remote-new-output.sh <slug> [absolute-base]` when a fresh remote output directory is useful.
6. Run `scripts/remote-ai-check.sh` only when the Codex or Claude route itself needs validation; it sends minimal non-project test prompts.

## Execution rules

- Work in an actual project directory under `$PROJECT_ROOT`. Do not run project commands from `$HOME` unless the task is explicitly host administration.
- Use `dev-session <session> <directory>` for persistent interactive work, or `tmux new-session -d` for detached jobs.
- For AI edits, create a dedicated Git branch or worktree. Keep interactive approval enabled and use `--sandbox workspace-write`; do not use bypass flags unless a separately isolated environment is explicitly authorized.
- Use `codex-work` for Codex through Command Code. Use `claude` for Claude Code through the Ubuntu-local CC Switch route.
- Never run `cc-switch provider current` in a shared terminal or captured log because it prints provider credentials.
- Docker runs on the workstation. Do not mount `~/.ssh`, the SSH agent socket, `/var/run/docker.sock`, or the whole home directory into untrusted containers.
- Before reporting completion, verify the actual remote result: file paths, process/session state, command exit status, tests, and Git diff. Report anything not verified.
- Return absolute remote paths in the final response. If an artifact was explicitly copied to the Mac, also return its absolute Mac path.

## References

- Host environment and credentials locations: local `references/environment.md` (template: `references/environment.example.md`)
- [Development, tmux, Docker, and AI workflows](references/workflows.md)
