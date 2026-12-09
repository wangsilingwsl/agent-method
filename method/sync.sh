#!/usr/bin/env bash
# 从 core.md 重新生成 codex / zcode / Antigravity 的全局规则文件
# （cc 侧通过 ~/.claude/CLAUDE.md 的 @import 自动引用，无需生成）
set -euo pipefail
SRC="$HOME/.agents/method/core.md"
# 各端专属附录（可选）：只放 surface 差异，不污染正典
EXTRA="$HOME/.agents/method/surfaces/antigravity.md"

write() {
  local dst="$1" extra="$2"
  mkdir -p "$(dirname "$dst")"
  {
    echo "<!-- GENERATED from ~/.agents/method/core.md — DO NOT EDIT. Edit core.md, then run: ~/.agents/method/sync.sh -->"
    cat "$SRC"
    if [ -n "$extra" ] && [ -f "$extra" ]; then
      echo
      cat "$extra"
    fi
  } > "$dst"
  echo "synced: $dst ($(wc -l < "$dst" | tr -d ' ') lines)"
}

write "$HOME/.codex/AGENTS.md" ""
write "$HOME/.zcode/AGENTS.md" ""
write "$HOME/.gemini/config/GEMINI.md" "$EXTRA"
# 同步后自动体检，任何一项异常直接失败，防止"改完即坏"
exec bash "$HOME/.agents/method/healthcheck.sh"

