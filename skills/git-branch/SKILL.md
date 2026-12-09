---
name: git-branch
description: 从正确基线创建符合命名规范的分支，并在合并后清理。适用于开始一项新工作、需要新建或切换分支、以及合并完成后收尾。不用于提交、推送或创建 PR/MR。
---

# Git 分支

为一件事开一条边界清晰、命名可读的分支，合并后把它清干净。提交用 `git-commit`，推送和创建 MR 用 `git-pr-mr`，本 skill 只管分支本身。

## 确定基线

按顺序判断从哪切：

1. 仓库规则（`AGENTS.md`、`CONTRIBUTING.md`、MR 模板等）明确指定的基线分支；
2. 存在 `develop` 时用 `develop`；
3. 否则用默认分支（`origin/HEAD` 指向的那个）。

先 `git fetch origin`，再从 `origin/<基线>` 切，不要从可能过期的本地分支切。

## 命名

格式固定为 `<type>/<issue>-<slug>`：

- `type` 取自本次工作的性质，与提交类型同一套取值（`feat`、`fix`、`refactor`、`perf`、`test`、`docs`、`style`、`build`、`ci`、`chore`），分支专用另允许 `hotfix`、`release`。
- `issue` 是跟踪系统的编号（来自 `git-issue` 建的那张单），有就写；没有就省略，写成 `<type>/<slug>`。
- `slug` 是简短英文描述，全小写，词间用连字符。

```text
feat/160-branch-rules
fix/161-review-index-sync
docs/branch-conventions
```

分支名只表达工作性质，不加标记来源的前缀。完整规则和边界情况见 [references/branch-conventions.md](./references/branch-conventions.md)。

## 创建

- 用 `git switch -c <name> origin/<基线>`，保证起点是最新远端。
- 分支已存在时先问用户是复用还是换个名字，不要覆盖或改名。
- 不擅自推送新分支；推送属于 `git-pr-mr` 的授权范围。

## 收尾

合并之后清理，远端删除要用户确认：

```bash
git switch <基线>
git pull --ff-only
git branch -d <name>          # squash 合并后用 -D
git push origin --delete <name>  # 需用户确认
```

squash 合并后 Git 不认为原分支「已合并」，`git branch -d` 会拒绝，这时用 `git branch -D`——改动已经进目标分支，删除是安全的。分支已被别人基于它开发时不要删。

评估或修改本 skill 时读取 [references/evaluation-scenarios.md](./references/evaluation-scenarios.md)；普通任务不要加载它。
