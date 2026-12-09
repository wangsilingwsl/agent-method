# ~/.agents/skills — 技能家谱

> 顶层 README 不参与技能扫描。分组按生命周期排列；触发靠各自 description。治理规范见 `skill-standards` 技能。
>
> 已归档（不扫描、不占上下文，需要时 `mv retired/<name> skills/` 再跑 `sync.sh`）：`dev-retro`、`learn-topic`。

## 开发流程 · 主线（dev-*）
| 技能 | 流程角色 | 来源 |
|---|---|---|
| `dev-align`（原 grilling） | 对齐：分层决策（T0/T1 静默拍板，T2 才问用户）；完整拷问为显式模式 | 自研 |
| `dev-design`（原 product-tech-partner） | 方案共创：选型、架构、取舍，不默认认同用户 | 自研 |
| `dev-deliver`（原 fullstack-delivery） | 契约 → 执行 → 验证 → 交接（按 method/templates 模板） | 自研 |
| `dev-debug`（原 bug-diagnosis） | 复杂/偶发问题诊断：先确认根因与归属，再修复和回归 | 自研 |
| `dev-figma`（原 figma-frontend） | Figma 设计还原到现有项目 | 自研 |
| `dev-retro` | 已归档 → `retired/` | 自研 |

## 开发流程 · Git（git-*，按使用顺序）
`git-issue` → `git-issue-run` → `git-branch` → 开发中 `git-sync` → `git-commit` → `git-pr-mr`（均自研）

`git-issue-run` 接手指派到自己的 issue：先核实代码事实和可行性，按 S/M/L 分级；S 直接实现，M/L 先给方案并等确认。默认只做到本地验证，提交、推送和 MR 需明确授权。

## 学习（learn-*）
| 技能 | 用途 | 来源 |
|---|---|---|
| `learn-topic` | 已归档 → `retired/` | 自研 |
| `learn-radar`（原 ai-radar） | AI 前沿情报：模型/工具/羊毛，带来源核验 | 自研 |

## 体系治理
| 技能 | 用途 | 来源 |
|---|---|---|
| `skill-standards` | 命名/结构/入库规范（宪法技能） | 自研 |
| `skill-vetter` | 外部技能安全审查 | 第三方，原名 |

## 单件（第 2 个成员出现前不立姓）
| 技能 | 用途 | 来源 |
|---|---|---|
| `plain-language` | 大白话输出 | 自研 |
| `work-machine-ops` | 公司 Ubuntu 工作站 SSH 操作 | 自研（环境专属） |
| `ui-design-partner` | 场景驱动的界面设计、原型与实现 | 自研 |

## 第三方（一律保留上游原名）
`ego-browser`（浏览器自动化）· `web-design-guidelines`（Vercel 界面规范审查）

## 命名速记
小写 kebab-case `<域>-<动作>`；同域第 2 个成员出现才立家族；第三方不改名；触发靠 description。已归档：`~/.agents/skills-archive/`（dws 及改造前备份）。
