## Antigravity surface

- 本段只追加给 Antigravity；规则正典仍是 `core.md`，改完跑一次 `~/.agents/method/sync.sh`。
- 技能是渐进披露：只有 name + description 常驻上下文，`SKILL.md` 正文按需读取。要确保某个技能生效就在提问里点名（如「用 `dev-debug` 查这个问题」），否则我可能自己动手而不加载它。低频技能放在 `~/.agents/retired/`，需要时 `mv` 回 `skills/` 再跑一次 `sync.sh`。
- 浏览器优先级：先用内置 browser 子代理；遇到登录态、内置被拦或需要用户已有会话时，改用 `ego-browser` 技能，并在结果里说明用了哪个。
- 长报告、方案、对比表写成 artifact；一次性脚本和数据放会话的 `scratch/`，不要污染项目目录。
- 没有活动 workspace 时先确认工作目录，再决定文件落点；不要默认往 `~/Desktop` 或 tmp 写。
