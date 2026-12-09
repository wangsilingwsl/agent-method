#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 || $# -gt 2 ]]; then
  echo "Usage: $0 <slug> [absolute-base]" >&2
  exit 2
fi

raw_slug=$1
base=${2:-${PROJECT_ROOT:-$HOME/develop}/_codex}

if [[ "$base" != /* ]]; then
  echo "Output base must be an absolute path: $base" >&2
  exit 2
fi

slug=$(printf '%s' "$raw_slug" | tr '[:upper:]' '[:lower:]' | tr -cs 'a-z0-9._-' '-')
slug=${slug#-}
slug=${slug%-}
[[ -n "$slug" ]] || slug=task

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
base_q=$(printf '%q' "$base")
slug_q=$(printf '%q' "$slug")
remote_cmd="set -eu; umask 027; base=$base_q; slug=$slug_q; dir=\"\$base/\$(date +%Y%m%d-%H%M%S)-\$slug\"; mkdir -p \"\$dir\"; realpath \"\$dir\""
"$script_dir/remote-exec.sh" "$remote_cmd"
