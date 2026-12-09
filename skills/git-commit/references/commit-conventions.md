# Commit Conventions

Status: **Confirmed by the user on 2026-09-30.**

Use the convention below. A repository-level rule overrides it only when stricter or explicitly selected by the user.

## Atomicity

- One commit should represent one logical change and be independently reviewable.
- Do not mix features, fixes, broad cleanup, generated artifacts, or unrelated notes merely to obtain a clean working tree.
- Include tests and documentation that directly belong to the same change.
- If the staged diff cannot be summarized accurately with one subject, split it.

## Subject format

```text
<type>(<scope>): <中文主题>
```

The parentheses and scope are required for every commit, including documentation, test, style, build, CI, chore, and revert commits.

Examples:

```text
feat(radar): 增加双轨扫描
fix(api): 修复状态覆盖
docs(repo): 补充开发说明
refactor(db): 合并校验
fix(contract): 合同概览对齐图表色
```

## Allowed types

| Type | Use when |
| --- | --- |
| `feat` | Adding user-visible capability or a meaningful new workflow |
| `fix` | Correcting faulty behavior |
| `refactor` | Changing structure without intended behavior change |
| `perf` | Improving measured or well-founded performance |
| `test` | Adding or correcting tests without production behavior changes |
| `docs` | Changing documentation only |
| `style` | Formatting-only change with no behavior change |
| `build` | Changing dependencies, packaging, or build configuration |
| `ci` | Changing CI/CD configuration or automation |
| `chore` | Repository maintenance not covered above |
| `revert` | Reverting an earlier commit |

Choose the type from the user-visible outcome, not from the file extension. Avoid `chore` when a more specific type applies.

## Required scope

- Always include exactly one scope in parentheses, including for repository-wide changes.
- Use one short lowercase kebab-case domain such as `api`, `auth`, `ui`, `repo`, `radar`, or `skills`.
- Do not list several scopes or use filenames as scopes unless the filename is a stable project concept.

## Subject rules

- Use an English Conventional Commit type and scope with a concise Chinese theme.
- Describe the completed outcome, not the activity: prefer “增加失败重试” over “修改重试代码”.
- Do not end with a period or other terminal punctuation.
- Keep the complete subject line at 32 characters or fewer, counting every type, parenthesis, scope, punctuation, space, Latin letter, number, and Chinese character as one Unicode code point.
- Prefer 20 characters or fewer. Extend beyond 20 only when the shorter form would lose the affected page or business object and make the outcome ambiguous. Do not use the extra length for implementation details.
- Prefer `fix(contract): 合同概览对齐图表色` over `fix(contract): 对齐图表色` because the former identifies the affected page.
- Use one line only. Do not include issue references, test results, filenames, or implementation details in the subject.

## Body and footer

Prefer a single subject line with no body. Add a body only when a reviewer cannot safely understand a breaking change, migration requirement, material risk, or non-obvious tradeoff from the subject and diff.

- Separate the body from the subject with one blank line.
- Explain why and impact rather than narrating the diff.
- Wrap ordinary prose at 72 characters when practical; do not break URLs, code, or identifiers merely to satisfy wrapping.
- Put issue references and metadata in the footer, for example `Refs: #123` or `Closes: #123`.
- For a breaking change, add `!` after type/scope and a `BREAKING CHANGE:` footer describing migration:

```text
feat(api)!: 调整响应

BREAKING CHANGE: `data.user` 已移动到 `data.account`，调用方需要同步更新。
```

## Commit gate

Create the commit only when all applicable conditions pass:

- intended scope is unambiguous and unrelated user changes remain unstaged;
- staged diff has been reviewed and contains no suspected secrets or accidental artifacts;
- changed code follows repository conventions;
- no material redundant code, dead code, duplicated logic, stale comments, or commented-out code remains in the intended change;
- relevant formatter, lint, type, test, build, or other checks pass;
- each material acceptance criterion is either supported by evidence or explicitly reported as unverified;
- commit subject contains the required scope and is no longer than 32 Unicode code points;
- known residual risks and uncommitted changes can be reported accurately.

If a gate fails, do not commit. Fix only in-scope issues, or report the blocker and request direction when the necessary fix would expand the task.

## 相关

分支命名规则见 `git-branch` skill 的 `references/branch-conventions.md`：`<type>/<issue>-<slug>`。分支的 type 与上面的提交类型是同一套取值，改动其中一个取值表时两边要同步。
