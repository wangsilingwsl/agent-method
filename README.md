# agent-method

我的 AI Agent 配置正典：一套规则，四个出口（Claude Code / Codex / zcode / Antigravity）。

## 结构

```
method/
  core.md                 # 唯一人工维护的行为规则（≤120 行）
  surfaces/antigravity.md # 只追加给 Antigravity 的差异
  sync.sh                 # core.md → 各端规则文件 + 自动体检
  healthcheck.sh          # 技能完整性 / 四端接线 / 正典同步
  hooks/notify-stop.sh    # Antigravity 回合结束通知
  templates/              # spec / decision-log / delivery-report
skills/                   # 22 个自建技能，按域分组（dev-* / git-* / learn-*）
```

## 规则怎么生效

| 端 | 文件 | 方式 |
|---|---|---|
| Claude Code | `~/.claude/CLAUDE.md` | `@import` 引用 core.md |
| Codex | `~/.codex/AGENTS.md` | `sync.sh` 生成 |
| zcode | `~/.zcode/AGENTS.md` | `sync.sh` 生成 |
| Antigravity | `~/.gemini/config/GEMINI.md` | `sync.sh` 生成（core + antigravity 附录） |

## 用法

```bash
# 改完 core.md 后
~/.agents/method/sync.sh

# 单独体检
~/.agents/method/healthcheck.sh
```

生成的 `AGENTS.md` / `GEMINI.md` 不要手改，下次 sync 会覆盖。

## 不进版本控制的东西

- `skills/ego-browser`：指向 `~/.local/share/ego/ego-skills` 的外部符号链接，换机器要重装。
- `skills-archive/`：历史技能备份，体积大且已被现役技能取代。
