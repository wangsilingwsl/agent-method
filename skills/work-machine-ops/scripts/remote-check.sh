#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)

"$script_dir/remote-exec.sh" 'set -eu
export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"
printf "host="; hostname
printf "user="; whoami
printf "os="; . /etc/os-release; printf "%s\n" "$PRETTY_NAME"
printf "uptime="; uptime -p
printf "threads="; nproc
printf "memory="; free -h | awk "NR==2 {print \$2 \" total, \" \$7 \" available\"}"
printf "disk="; df -h / | awk "NR==2 {print \$4 \" available on /\"}"
printf "linger="; loginctl show-user "$USER" -p Linger | cut -d= -f2
printf "ssh="; systemctl is-active ssh
printf "tailscale="; tailscale status --json 2>/dev/null | python3 -c "import json,sys; d=json.load(sys.stdin); print(d.get(\"BackendState\",\"unknown\"))" 2>/dev/null || echo unknown
printf "tmux="; tmux -V 2>/dev/null || echo missing
printf "docker="; docker info --format "{{.ServerVersion}}" 2>/dev/null || echo unavailable
printf "codex="; codex --version 2>/dev/null || echo missing
printf "codex_work="; codex-work --version 2>/dev/null || echo missing
printf "claude="; claude --version 2>/dev/null || echo missing
printf "cc_switch="; cc-switch --version 2>/dev/null || echo missing
printf "cc_switch_proxy="; systemctl --user is-active cc-switch-proxy.service 2>/dev/null || echo inactive
printf "cc_switch_port="; ss -ltnp 2>/dev/null | grep -q "127.0.0.1:15721" && echo listening || echo closed
'
