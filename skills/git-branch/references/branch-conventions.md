# Branch Conventions

Status: **Confirmed by the user on 2026-11-01.**

仓库自己的分支规则（`AGENTS.md`、`CONTRIBUTING.md`、MR 模板）优先；仓库没有规定时才用下面这套。

## 格式

```text
<type>/<issue>-<slug>
```

三段都可以从一个真实分支名里读出来：这条分支是什么性质、对应哪张票、做什么。

## type 取值

| Type | 用途 |
| --- | --- |
| `feat` | 新功能、需求开发 |
| `fix` | 缺陷修复 |
| `refactor` | 重构，不改变行为 |
| `perf` | 性能优化 |
| `test` | 测试增改 |
| `docs` | 文档 |
| `style` | 格式、文案、样式 |
| `build` | 依赖、打包、构建配置 |
| `ci` | CI/CD 配置与自动化 |
| `chore` | 上述之外的仓库维护 |
| `hotfix` | 紧急修复，面向发布分支 |
| `release` | 发布准备分支 |

type 与提交类型是同一套取值，判断依据是**工作性质**，不是改了哪些文件。能用更具体的类型就不要用 `chore`。

## issue 号

- 有跟踪系统编号就写，放在 slug 前：`fix/161-review-index-sync`。
- 没有就省略，`type/` 直接接 slug：`docs/branch-conventions`。
- 不要把一个分支挂到多张票上。跨多张票通常说明这本该拆成多条分支。

## slug

- 只用小写字母、数字、连字符。
- 不用空格、下划线、大写、中文。
- 不出现连续连字符，不以连字符开头或结尾。
- 简短：两到四个词说清做什么，不写实现细节。`fix/161-review-index-sync` 好过 `fix/161-fix-the-bug-where-review-index-was-not-synced`。

## 主干分支

`main`、`master`、`develop` 不带前缀，也不作为工作分支直接开发。任何改动都应该经过一条具名分支和一次 MR。

## 基线

- 默认从 `develop` 切；没有 `develop` 就从默认分支切。
- 切之前先 `git fetch origin`，从 `origin/<基线>` 起，不用可能过期的本地分支。
- 仓库规则另有规定时以仓库为准。

## 不要做的事

- 不加标记来源或工具的前缀（例如按 Agent 名字加前缀）。分支名只表达工作性质。
- 分支推送到远端、且别人已经基于它开发之后，不改名、不 rebase。
- 不从一条特性分支切另一条特性分支来蹭改动；需要前置改动就等它合并进基线，或明确说明依赖关系。
