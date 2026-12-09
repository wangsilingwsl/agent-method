#!/usr/bin/env bash
# Antigravity Stop hook：一轮结束时弹一条 macOS 通知。
# 设计约束：任何异常都吞掉（Stop 事件本身 fail-open），stdout 必须输出严格合法 JSON。
set -u
PAYLOAD="$(cat)"
/usr/bin/python3 -c '
import json, subprocess, sys
try:
    d = json.loads(sys.argv[1]) if sys.argv[1].strip() else {}
except Exception:
    d = {}
text = (d.get("lastUserInput") or "任务结束").strip().replace("\n", " ")
if len(text) > 70:
    text = text[:70] + "…"
text = text.replace("\\", " ").replace("\"", " ")
subprocess.run(
    ["osascript", "-e",
     "display notification \"%s\" with title \"Antigravity\" subtitle \"回合结束\"" % text],
    capture_output=True,
)
' "$PAYLOAD" >/dev/null 2>&1
printf '{}'
