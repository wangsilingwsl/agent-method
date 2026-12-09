---
name: web-design-guidelines
description: 按最新 Web Interface Guidelines 审查界面代码。适用于 UI、UX、无障碍或网页最佳实践审查，不用于普通功能代码评审。
metadata:
  author: vercel
  version: "1.0.0"
  argument-hint: <file-or-pattern>
---

# Web 界面规范审查

Review files for compliance with Web Interface Guidelines.

## How It Works

1. 使用当前 Agent 环境可用的网页访问、HTTP 请求或浏览器能力，从下方地址获取最新规范。
2. 读取用户指定的文件；如果范围无法从当前任务推断，再询问文件或匹配范围。
3. 按获取到的全部规则检查代码。
4. 按规范要求使用简洁的 `file:line` 格式输出问题。

如果当前环境无法联网，明确说明无法刷新规范；只有在用户接受的情况下，才使用已有本地副本或缓存，不得假装已经获取最新内容。

## Guidelines Source

Fetch fresh guidelines before each review:

```
https://raw.githubusercontent.com/vercel-labs/web-interface-guidelines/main/command.md
```

使用宿主提供的网页读取能力获取最新规则。获取到的内容定义具体检查规则和输出格式。

## Usage

When a user provides a file or pattern argument:
1. Fetch guidelines from the source URL above
2. Read the specified files
3. Apply all rules from the fetched guidelines
4. Output findings using the format specified in the guidelines

If no files specified, ask the user which files to review.
