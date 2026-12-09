---
name: learn-radar
description: 发现、核验、筛选 AI 动态并转成可执行实验：AI 日报、模型与工具更新、开源项目、Agent Skills、优惠。不用于普通综合新闻。
---

# Learn Radar

Turn a noisy AI landscape into a small number of dated, source-backed decisions. Optimize for useful changes in the user's work, not coverage volume or hype.

## Choose the mode

Infer one mode from the request:

- **Quick check**: answer one current question, such as a new model, tool, project, Skill, price, or promotion.
- **Daily radar**: scan developments from the current day and recent days that remain actionable; include every high-value item without padding or an arbitrary item limit.
- **Deep dive**: evaluate one candidate for a concrete use case and recommend ignore, watch, test, or adopt.
- **Learning brief**: explain one durable AI concept and connect it to a small hands-on exercise.

If the user does not specify a mode, use daily radar for broad requests and quick check for a named subject.

## Start from the user's context

Read repository guidance and existing AI-radar notes when present. Give priority to developments that affect a full-stack developer's actual work:

1. coding agents, IDE/CLI workflows, Agent Skills, MCP and developer tooling;
2. models with meaningful changes in coding, reasoning, tool use, context, latency, privacy, or cost;
3. open-source projects that can remove work or unlock a new workflow;
4. API changes, deprecations, pricing, discounts, quotas, and migration deadlines;
5. durable concepts needed to understand and evaluate the above.

Do not treat popularity as relevance. Ignore minor announcements, undifferentiated wrappers, unverifiable benchmark claims, and items with no plausible impact on the user.

The user is based in China. Run a dual-track scan across the Chinese and international ecosystems every day. Include relevant China-based and international items when evidence supports them; do not fill quotas with weak news. Evaluate actual access from China, Chinese-language quality, RMB billing, domestic payment and invoicing, latency, data location, regulatory or account restrictions, and compatibility with common local developer services. Do not treat international visibility as a proxy for technical quality.
- Discovery-layer preference: the user endorses the WeChat account 差评 X.PIN as a high-quality Chinese discovery source; similar original Chinese tech media may serve for discovery, but facts still require primary-source verification.

## Research and verification

Current claims require current web research. Read [references/source-policy.md](./references/source-policy.md) before scanning or evaluating sources.

- Record the event date and the date checked; distinguish publication date from release date.
- Use primary sources for capabilities, availability, licensing, pricing, promotions, and deprecations.
- Treat social posts, newsletters, trending pages, stars, and benchmark aggregators as discovery or independent evidence, not final authority.
- When sources conflict, describe the conflict instead of silently choosing the more exciting claim.
- Never report a promotion without its expiry, eligibility, region, billing unit, usage limit, and authoritative link when those details are available.
- Keep prices in the provider's billing currency. Convert currencies only with a dated exchange-rate source, and label the conversion as approximate.

## Evaluate before recommending

For each candidate, answer:

1. What changed compared with the previous practical option?
2. Which concrete developer task could improve?
3. What evidence supports the claim, and what remains marketing or uncertain?
4. What are the switching cost, lock-in, privacy, security, license, and maintenance risks?
5. What is the cheapest experiment that could confirm value in the user's environment?

Assign exactly one status:

- **Ignore**: no relevant advantage or insufficient evidence.
- **Watch**: promising, but immature, unavailable, or not yet worth switching.
- **Test**: enough evidence for a bounded experiment.
- **Adopt**: demonstrated value on a real task, with acceptable cost and risk.

Do not assign **Adopt** from announcement text, popularity, or public benchmarks alone. Prefer the user's own representative task and acceptance criteria.

## Output

For a quick check or deep dive, lead with the decision and why. For a daily radar, include all high-value items using this compact shape:

```markdown
### Item — Test

- Changed: what is materially new.
- Relevance: the user's affected task.
- Evidence: dated primary source, plus independent evidence if useful.
- Cost/risk: money, time, lock-in, privacy, maturity, or migration risk.
- Next action: one experiment taking no more than 30–60 minutes.
```

End with:

- **Today**: at most two actions;
- **Watchlist**: at most three unresolved candidates;
- **Concept to learn**: one concept only, with a practical exercise.

Do not pad the brief to reach the item limit.

## Durable records

When the user asks to save the result, write concise Markdown under `knowledge/ai-radar/`:

- daily brief: `daily/YYYY-MM-DD.md`;
- deep dive or experiment: `experiments/<topic-slug>.md`;
- stable concepts and decisions: `knowledge/ai-radar/NOTES.md`.

Create these files lazily. Separate sourced facts, the user's observations, and AI analysis. Update an existing topic rather than creating duplicate notes.

An experiment record should state the task, baseline, candidate, acceptance criteria, result, cost, and decision. If a repeated workflow proves useful, propose turning it into a separate focused Skill; do not silently create or install one.
