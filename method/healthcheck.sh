#!/usr/bin/env bash
# 体系体检：技能库完整性 / 运行时接线 / 正典同步 / 引用存在性。
# 任何一项失败 → 退出码 1。手动运行：~/.agents/method/healthcheck.sh
# sync.sh 在每次同步后自动调用本脚本。
set -u
H="$HOME/.agents"; S="$H/skills"
FAIL=0
bad() { echo "  ✗ $1"; FAIL=1; }

echo "── 1. 正典技能目录（真实目录 + name 一致 + 白名单链接） ──"
for e in "$S"/*; do
  n=$(basename "$e")
  [ "$n" = "README.md" ] && continue
  if [ -L "$e" ]; then
    [ -e "$e" ] || bad "死链接: $n"
    [ "$n" = "ego-browser" ] || bad "非白名单链接: $n（技能目录必须是真实目录）"
    continue
  fi
  [ -d "$e" ] && [ -f "$e/SKILL.md" ] || { bad "缺目录或 SKILL.md: $n"; continue; }
  grep -q "^name: $n$" "$e/SKILL.md" || bad "name 字段与目录名不符: $n"
done

echo "── 2. 运行时技能目录（零死链接 + 名单 ⊆ 正典） ──"
for d in ~/.claude/skills ~/.codex/skills; do
  [ -d "$d" ] || continue
  DEAD=$(find "$d" -maxdepth 1 -type l ! -exec test -e {} \; -print)
  [ -z "$DEAD" ] || bad "$d 存在死链接: $(echo "$DEAD" | tr '\n' ' ')"
  for e in "$d"/* "$d"/.[!.]*; do
    [ -e "$e" ] || [ -L "$e" ] || continue
    n=$(basename "$e")
    { [ "$n" = ".system" ] || [ -e "$S/$n" ]; } || bad "正典外技能: $d/$n"
  done
done

echo "── 3. 四端规则接线 ──"
[ "$(wc -l < ~/.claude/CLAUDE.md | tr -d ' ')" = "2" ] || bad "~/.claude/CLAUDE.md 应为 2 行 @import"
grep -q "@~/.agents/method/core.md" ~/.claude/CLAUDE.md || bad "CLAUDE.md 缺 @import"
LINES=$(wc -l < "$H/method/core.md" | tr -d ' ')
for f in ~/.codex/AGENTS.md ~/.zcode/AGENTS.md ~/.gemini/config/GEMINI.md; do
  head -1 "$f" 2>/dev/null | grep -q "GENERATED" || bad "$f 缺 GENERATED 头（非生成文件）"
  tail -n +2 "$f" 2>/dev/null | head -n "$LINES" | diff -q - "$H/method/core.md" >/dev/null 2>&1 \
    || bad "$f 与 core.md 不同步 → 运行 ~/.agents/method/sync.sh"
done

[ -e "$H/method/surfaces/antigravity.md" ] || bad "缺 Antigravity 附录 surfaces/antigravity.md"

echo "── 4. 正典健康度 ──"
[ "$LINES" -le 120 ] || bad "core.md 已 $LINES 行，超 120 上限"
for sk in dev-align dev-design dev-deliver web-design-guidelines plain-language; do
  [ -e "$S/$sk" ] || bad "core.md 引用的技能不存在: $sk"
done

if [ "$FAIL" = "0" ]; then
  echo "✓ 体检全绿：技能库、四端接线、正典同步、引用完整性均正常"
  exit 0
else
  echo "✗ 体检发现问题，见上方 ✗ 条目"
  exit 1
fi
