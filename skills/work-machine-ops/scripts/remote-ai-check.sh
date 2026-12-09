#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)

"$script_dir/remote-exec.sh" 'set -eu
export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"
printf "== CC Switch ==\n"
systemctl --user is-active cc-switch-proxy.service
ss -ltnp | grep "127.0.0.1:15721"

printf "\n== Codex / Command Code ==\n"
tmp=$(mktemp -d)
trap "python3 -c \"import shutil,sys; shutil.rmtree(sys.argv[1], ignore_errors=True)\" \"$tmp\"" EXIT
printf "CODEX_SKILL_OK_44f2\n" > "$tmp/hello.txt"
set +e
out=$(timeout 120 codex-work exec --ephemeral --sandbox read-only --skip-git-repo-check -C "$tmp" "Use a shell command to read ./hello.txt and reply exactly its contents." 2>&1)
rc=$?
set -e
printf "%s\n" "$out"
test "$rc" -eq 0
grep -q "CODEX_SKILL_OK_44f2" <<<"$out"
rm -rf "$tmp"
trap - EXIT
printf "codex-ai-ok\n"

printf "\n== Claude / CC Switch / Command Code ==\n"
tmp=$(mktemp -d)
trap "python3 -c \"import shutil,sys; shutil.rmtree(sys.argv[1], ignore_errors=True)\" \"$tmp\"" EXIT
printf "CLAUDE_SKILL_OK_8c17\n" > "$tmp/hello.txt"
cd "$tmp"
set +e
out=$(timeout 120 claude -p --permission-mode plan --permission-prompts none "Use the Read tool to read ./hello.txt and reply exactly its contents." 2>&1)
rc=$?
set -e
cd "$HOME"
printf "%s\n" "$out"
test "$rc" -eq 0
grep -q "CLAUDE_SKILL_OK_8c17" <<<"$out"
rm -rf "$tmp"
trap - EXIT
printf "claude-ai-ok\n"
'
