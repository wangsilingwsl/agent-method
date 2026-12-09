# Workflows

## Output targets

Always determine the output target before creating user-facing artifacts.

- Absolute workstation path: use it exactly.
- Relative path: anchor at `$PROJECT_ROOT`.
- No path: use `$PROJECT_ROOT/_codex/<YYYYMMDD-HHMMSS>-<slug>`.
- Mac path: perform source work remotely; copy only requested final deliverables to the Mac path.

Create directories with `mkdir -p`. Never delete an existing output target wholesale. If the target exists and contains unrelated files, use a new subdirectory or ask only if the choice materially changes the result.

## Connection and inspection

```bash
ssh -o BatchMode=yes company-work 'hostname; whoami; pwd'
ssh -o BatchMode=yes company-work-ts 'hostname'
```

Use the bundled scripts instead of duplicating fallback logic:

```bash
~/.agents/skills/work-machine-ops/scripts/remote-check.sh
~/.agents/skills/work-machine-ops/scripts/remote-exec.sh 'command string'
```

## AI route health

When the AI route is in question, run the bundled smoke test. It sends only a generated test marker from a temporary directory, not project code:

```bash
~/.agents/skills/work-machine-ops/scripts/remote-ai-check.sh
```

This may consume a small amount of Command Code quota.

## Project work

```bash
cd $PROJECT_ROOT/<project>
git status --short --branch
```

Run commands remotely. Do not create a Mac clone. For VS Code:

```bash
code --remote ssh-remote+company-work $PROJECT_ROOT/<project>
```

Use `ssh-remote+company-work-ts` only when the LAN route is unavailable.

## Persistent tmux sessions

Interactive:

```bash
dev-session work $PROJECT_ROOT/<project>
```

Detached long command:

```bash
tmux new-session -d -s <session> -c $PROJECT_ROOT/<project>
tmux send-keys -t <session> \
  'set -o pipefail; <command> 2>&1 | tee ~/develop/logs/<session>.log; echo EXIT:$? > ~/develop/logs/<session>.exit' C-m
```

Inspect:

```bash
tmux ls
tmux capture-pane -pt <session> -S -200
cat ~/develop/logs/<session>.exit
```

Do not use `nohup` as a substitute for tmux when the user needs to reattach, see output, or answer approvals.

## AI coding

Start with an isolated branch or worktree:

```bash
cd $PROJECT_ROOT/<project>
git worktree add ../<project>-ai-$(date +%Y%m%d-%H%M) \
  -b ai/$(date +%Y%m%d-%H%M)
```

Codex interactive:

```bash
cd $PROJECT_ROOT/<project>-ai-<timestamp>
codex-work --sandbox workspace-write
```

Codex non-interactive:

```bash
tmux new-session -d -s codex-<task> \
  -c $PROJECT_ROOT/<project>-ai-<timestamp>
tmux send-keys -t codex-<task> \
  'set -o pipefail; codex-work exec --sandbox workspace-write -C . "Implement, test, and report the requested change" 2>&1 | tee ~/develop/logs/codex-<task>.log; echo EXIT:$? > ~/develop/logs/codex-<task>.exit' C-m
```

Claude interactive:

```bash
cd $PROJECT_ROOT/<project>-ai-<timestamp>
claude --permission-mode manual
```

Claude read-only/non-interactive:

```bash
claude -p --permission-mode plan --permission-prompts none \
  "Analyze the requested task and return a plan without modifying files."
```

Do not use `--dangerously-bypass-approvals-and-sandbox` or `--dangerously-skip-permissions` unless the user explicitly requests it for a truly isolated environment.

Before and after AI changes:

```bash
git status --short
git diff
git diff --check
```

Run the project's existing tests. Do not claim tests passed unless they actually ran successfully.

## Docker

```bash
cd $PROJECT_ROOT/<project>
docker compose up -d
docker compose ps
docker compose logs --tail=200 -f
```

Use `restart: unless-stopped` for services that should survive a reboot. Do not mount the Docker socket, home directory, SSH keys, or SSH agent into untrusted containers.

## Completion evidence

Report:

- Absolute remote project/output paths.
- Current branch and whether a worktree was used.
- Commands or tests run and their results.
- tmux session names for tasks still running.
- Anything not verified.
- If a Mac artifact was requested, its absolute Mac path and the fact that only that artifact was copied.
