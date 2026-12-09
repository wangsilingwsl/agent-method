# AI Radar Source Policy

Use this reference whenever current information is researched.

## Source tiers

### Tier A — authoritative

Use these to verify claims:

- vendor changelogs, model cards, documentation, pricing and deprecation pages;
- a project's repository, releases, license, security policy and maintainer statements;
- original papers and their official code or project pages;
- official product status and terms pages.

Examples of useful starting points:

- OpenAI API changelog: <https://developers.openai.com/api/docs/changelog>
- OpenAI API pricing: <https://developers.openai.com/api/docs/pricing>
- Anthropic pricing: <https://docs.anthropic.com/en/docs/about-claude/pricing>
- Anthropic model deprecations: <https://docs.anthropic.com/en/docs/about-claude/model-deprecations>
- Gemini API release notes: <https://ai.google.dev/gemini-api/docs/changelog>
- Gemini API pricing: <https://ai.google.dev/gemini-api/docs/pricing>
- GitHub product changelog: <https://github.blog/changelog/>
- Agent Skills specification: <https://agentskills.io/specification>

For the Chinese ecosystem, also check current official pages from DeepSeek, Qwen and Alibaba Model Studio, Moonshot/Kimi, Zhipu/BigModel, ByteDance Volcano Engine/Doubao, Baidu Qianfan/ERNIE, Tencent Cloud/Hunyuan, ModelScope, and the product's own repository or release notes. Verified starting points include:

- DeepSeek updates: <https://api-docs.deepseek.com/zh-cn/updates/>
- DeepSeek models and pricing: <https://api-docs.deepseek.com/zh-cn/quick_start/pricing/>
- Qwen Code updates: <https://qwenlm.github.io/qwen-code-docs/zh/blog/updates/>
- Qwen Code repository: <https://github.com/QwenLM/qwen-code>
- ModelScope: <https://modelscope.cn/>

Search for the current canonical page instead of assuming a saved URL still exists.

### Tier B — discovery and independent comparison

Use these to find candidates or challenge vendor claims:

- GitHub Trending: <https://github.com/trending>
- Hugging Face Trending Papers: <https://huggingface.co/papers/trending>
- Hacker News and other technical communities;
- independent benchmarks such as Artificial Analysis;
- respected practitioner write-ups with reproducible artifacts.

These sources can establish interest or offer comparative evidence, but they do not override official availability, price, license, or product terms.

### Tier C — leads only

Social posts, short videos, newsletters, ranking articles, screenshots, affiliate comparisons, and unsourced benchmark tables are leads. Trace material claims back to Tier A or clearly label them unverified.

## GitHub project checks

Stars are a discovery signal, not a quality score. Inspect:

- what problem the project solves and whether it duplicates an existing tool;
- recent releases and meaningful commit activity;
- license and commercial-use implications;
- contributor and maintainer concentration;
- unresolved correctness, security, and maintenance issues;
- documentation, examples, tests, release process and upgrade path;
- required credentials, telemetry, network access and data exposure;
- integration and removal cost.

For an Agent Skill, inspect every instruction, script, dependency and requested permission before recommending installation. Look especially for secret access, remote code execution, destructive commands, hidden downloads, external writes and instruction injection.

## Model and tool comparison

Do not collapse quality into one leaderboard number. Compare against the task:

- success rate and correctness;
- total time and human intervention;
- input, cached-input and output cost;
- tool-call, environment or subscription fees;
- latency and rate limits;
- context limits and reliability over long tasks;
- privacy, retention and data-sharing terms;
- availability by account, region and API or subscription plan.

Prefer a small private evaluation set drawn from the user's real work. Keep inputs safe to share with the evaluated provider.

For a user in China, record separately whether a product has a mainland service, requires an overseas account or payment method, is reliably reachable, offers RMB billing or invoices, and stores or processes code outside the expected region. A domestic provider is not automatically safer; verify its privacy terms, telemetry, project indexing, training-data use, and enterprise isolation claims.

## Price and promotion checks

Record:

- exact product or model and whether the price is API, subscription or reseller pricing;
- currency, tax status and region;
- billing unit and relevant input/output/cache/tool charges;
- rate limits, quotas, minimums and eligibility;
- promotion start, end and post-promotion price;
- whether a discount requires data sharing, annual commitment, credits or a new account;
- date checked and the authoritative source.

Compare cost per completed task, not only price per token. A cheaper model that requires more retries or supervision may cost more overall.
