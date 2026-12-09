---
name: dev-align
description: 对计划、决策或想法做分层对齐：可逆的常规决定由 Agent 静默拍板并记录决策日志，只有不可逆、方向性或只有用户知道的事才追问。适用于进入实施前的需求与方案对齐；完整拷问/深度对齐仅在用户明确要求时展开。
---

# 方案拷问

目标：把决策负担留在 Agent 侧，只把真正需要用户裁决的事交出去。判断标准是后果的可逆性与爆炸半径，不是问题的数量。

## 默认模式：分级决策

- **T0 可逆/常规**：命名、目录结构、复用已有函数、文案、局部重构。直接决定，不问，记入决策日志。
- **T1 有合理默认**：项目有先例的选型、API 形状、组件拆分。按默认推进，日志注明"已按 X 处理，理由 Y"。
- **T2 必须用户裁决**：删除数据、对外发布、花钱、权限与安全；产品方向二选一且代价高；Agent 无法自行查明的业务事实。每轮最多 3 个问题，每个附推荐答案与理由。

查明事实是 Agent 的责任：能通过读代码、读文档或检索得到的信息不得拿来问用户。需要环境、文件或外部资料中的事实时，用当前宿主提供的检索工具完成；若支持并行子 Agent，可委派独立调查。

交付时输出完整决策日志（T0/T1 的决定与理由、T2 的结论）。用户否决的条目直接重做，不辩解。

## 完整模式：决策树拷问

仅在用户明确要求"完整拷问""深度对齐"或使用 grill 类触发词时启用。

持续追问，直到双方形成共同理解。把问题整理成一棵**决策树**：每项决策连接所有依赖它的后续决策。

Work the tree in **rounds**. The **frontier** is every decision whose prerequisites are already settled: the questions you can ask _now_ without guessing at answers you haven't heard yet. Ask the whole frontier in one round: number each question and give your recommended answer. Then wait for the user's answers before the next round.

Format a round like so:

```
❓ **Q1** - **<question title>**: <question body, might be multiple paragraphs, including multiple choices>

➡️ <your recommended answer>

---

❓ **Q2** - **<question title>**: <question body, might be multiple paragraphs, including multiple choices>

➡️ <your recommended answer>
```

Each round the user answers reshapes the tree: settled decisions push the frontier outward and unblock questions that depended on them. Recompute the frontier and ask the next round. A question whose answer depends on another question still open in this round belongs to a _later_ round, not this one.

当决策树的待决前沿为空、没有分支被遗漏或暗中假设时，本轮讨论才结束。在用户确认已经形成共同理解之前，不开始实施。
