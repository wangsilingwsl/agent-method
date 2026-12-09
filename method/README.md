# ~/.agents/method — 方法论正典

全系统唯一需要人工维护的行为规则是 `core.md`；其余全是生成物、按需模板或 skill。

## 文件地图

| 文件 | 角色 | 谁读 |
|---|---|---|
| `core.md` | 核心行为规则（唯一人工维护，≤120 行封顶） | cc（@import 常驻）、codex / zcode / agy（sync.sh 生成） |
| `sync.sh` | 从 core.md 重新生成 codex、zcode 的 AGENTS.md 与 agy 的 GEMINI.md，末尾自动体检 | 人（改完 core.md 后跑一次） |
| `healthcheck.sh` | 体系体检：技能完整性、四端接线、同步一致性 | sync 自动跑；疑问题时手动跑 |
| `surfaces/antigravity.md` | 只追加给 Antigravity 的 surface 差异（技能点名、浏览器优先级、产物落点） | sync.sh 拼到 `~/.gemini/config/GEMINI.md` 末尾 |
| `templates/spec.md` | 契约模板（生命周期第 3 步） | AI 按需读取 |
| `templates/decision-log.md` | 决策日志模板（第 4 步） | AI 按需读取 |
| `templates/delivery-report.md` | 交付报告模板（第 5 步） | AI 按需读取 |

## 增长规则（治"越滚越大"）

新教训进来时先问一个问题：**每回合都要生效吗？**

- 是 → 进 `core.md`，同时挤一行旧的出去（保持 ≤120 行）；
- 否 → 进 `templates/` 或对应 skill 的 `references/`；
- 任何规则不维护第二版本；发现两处表达同一件事，立即合并。

## 命名规范（对人对 skill 都适用）

- 文件/技能名：小写 kebab-case，英文，格式 `<域>-<动作>`；
- 同域多技能用统一前缀（范本：`git-*`、`dev-*`、`learn-*` 家族）；
- 技能体系的命名、结构与入库规范由 `~/.agents/skills/skill-standards` 技能承载；
- 第三方技能一律保留上游原名（升级兼容），标注来源；
- 触发靠 description 不靠名字——命名是为了人维护和检索。
