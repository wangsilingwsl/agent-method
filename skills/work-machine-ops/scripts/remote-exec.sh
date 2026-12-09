#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 || -z "$1" ]]; then
  echo "Usage: $0 '<remote command>'" >&2
  exit 2
fi

command_string=$1
last_error=""

for host in company-work company-work-ts; do
  if ssh -o BatchMode=yes -o ConnectTimeout=8 "$host" true </dev/null 2>/dev/null; then
    exec ssh -o BatchMode=yes -o ConnectTimeout=10 -o ServerAliveInterval=30 "$host" "$command_string"
  fi
  last_error=$host
done

echo "Unable to reach company-work or company-work-ts (last tried: $last_error)." >&2
exit 1
