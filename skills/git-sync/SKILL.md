---
name: git-sync
description: 安全地把远端更新同步到当前分支，保住本地改动、选对 rebase 或 merge、处理冲突，并检查同步后的影响面。适用于拉取最新代码、分支落后于主线、合并前更新分支。不用于提交、推送或创建 PR/MR。
---

# Git 同步

同步本身一条命令就够，这个 skill 的价值在两头：拉之前别丢东西，拉之后别漏动作。

## 硬性边界

- 不用 `git reset --hard`、`git checkout -- .`、`git clean -fd` 清掉本地改动。本地改动一律先保住。
- 不用 `git fetch` + `git reset --hard origin/<branch>` 覆盖式同步。
- 不擅自切分支，当前在哪个分支就同步哪个。
- 不擅自执行数据库迁移、不擅自重启服务。
- 用了 `git stash` 就必须恢复，并确认恢复成功；恢复不了要立刻说明，给出 `git stash list`。

## 1. 拉前自检

```bash
git branch --show-current
git status --short
git stash list
```

确认三件事：当前在哪个分支、有没有未提交改动、有没有遗留 stash。有遗留 stash 先问用户怎么处理，别往上叠新的。

## 2. 保住本地改动

有未提交改动时，按这个顺序选，不要默认 stash：

1. 已经是一个完整的事情 → 先走 `git-commit` 提交，再同步。
2. 做到一半不好提交 → `git stash push -u -m "git-sync 临时保存 <日期时间>"`，记下这条，第 7 步恢复。
3. 可丢弃的调试残留 → 由用户确认后丢弃，不要代替用户决定。

工作区干净就直接往下走。

## 3. 先看远端进来了什么

只 fetch，不合并：

```bash
git fetch origin
git log --oneline HEAD..origin/$(git branch --show-current)
git diff --stat HEAD..origin/$(git branch --show-current)
```

反向看本地有没有未推送的提交：

```bash
git log --oneline origin/$(git branch --show-current)..HEAD
```

两边都有提交说明历史分叉了，下一步要提醒用户。远端没有新提交就直接说明已是最新。

## 4. 选同步方式

| 情况 | 做法 |
| --- | --- |
| 特性分支，只有自己在用 | rebase，保持历史线性 |
| 特性分支，已推送且别人可能基于它开发 | merge，不改写已有历史 |
| 共享分支（`develop`、`main`） | 只允许快进或 merge，**禁止 rebase** |
| 用户明确要保留合并记录 | merge |

特性分支接入主线最新改动：

```bash
git fetch origin
git rebase origin/<基线>
```

同步本分支在远端的更新（同一分支，只有自己在推）：

```bash
git pull --rebase origin <当前分支>
```

**为什么默认用 rebase：** 多人同时推 `develop` 时，默认 merge 会堆出大量无信息量的合并提交，污染历史。但 rebase 会改写提交历史，所以只在没被别人依赖的分支上用。

## 5. 冲突处理

```bash
git status --short
git diff --name-only --diff-filter=U
```

- 逐个看冲突内容，判断双方意图再合；看不出意图就问用户，不要猜。
- `package-lock.json`、`pom.xml` 这类生成物或依赖清单冲突，取远端版本后本地重装，不要手工缝。
- 合完 `git add <file>`，全部处理完再 `git rebase --continue`。
- 局面判断不了就用 `git rebase --abort` 退回原状，把情况说清交给用户，不要硬推。

## 6. 同步后的影响面检查

看这次拉进来的 diff 触发了什么跟进动作：

```bash
git diff --stat ORIG_HEAD..HEAD
```

| 变化的文件 | 跟进动作 |
| --- | --- |
| 新增数据库迁移脚本 | 读一遍内容并列出破坏性语句；完整规则见 `git-pr-mr` 的合并闸门 |
| `pom.xml`、`package.json`、lock 文件 | 需要重新安装依赖 |
| 配置文件新增了环境变量引用 | 提醒补齐变量，否则启动或运行时报错 |
| 构建脚本、CI 配置 | 提醒构建或流水线方式可能已变 |
| 仓库规范文档 | 简要说明改了什么，后续按新规范 |

迁移和依赖安装都不要自动执行，列成清单交给用户决定。

## 7. 恢复 stash

前面存过就必须恢复：

```bash
git stash pop
```

恢复出冲突按第 5 步处理，并说明 `pop` 冲突时 stash 条目不会自动删除，需要确认后手动 `git stash drop`。恢复完再 `git status --short` 确认改动都回来了。

## 报告

四段，简短：拉进来什么、有没有冲突怎么处理、需要用户跟进什么、本地改动是否已恢复。

评估或修改本 skill 时读取 [references/evaluation-scenarios.md](./references/evaluation-scenarios.md)；普通任务不要加载它。
