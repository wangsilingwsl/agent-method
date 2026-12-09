---
name: learn-topic
description: 在当前学习仓库中围绕一个主题开展有连续记录、有来源依据的学习计划。仅在用户明确调用 $learn-topic 时使用。
---

# Teach

Help the user learn one topic across multiple sessions while keeping concise Markdown records in this repository.

## Topic workspace

Do not treat the repository root as a single course. Give each topic its own directory:

```text
learning/<topic-slug>/
├── MISSION.md
├── RESOURCES.md
├── GLOSSARY.md
├── NOTES.md
├── lessons/
└── learning-records/
```

Reuse an existing topic directory when it matches the request. Create files lazily; an empty course scaffold is not useful. Store non-Markdown attachments under the repository-level `assets/<topic-slug>/` directory.

Use these bundled formats when creating the corresponding files:

- [MISSION-FORMAT.md](./MISSION-FORMAT.md)
- [RESOURCES-FORMAT.md](./RESOURCES-FORMAT.md)
- [GLOSSARY-FORMAT.md](./GLOSSARY-FORMAT.md)
- [LEARNING-RECORD-FORMAT.md](./LEARNING-RECORD-FORMAT.md)

## Start or resume

1. Read the repository's `AGENTS.md` and the topic's existing files.
2. Infer the topic and concrete learning goal from the conversation. Ask one short question only when the goal cannot be inferred safely.
3. Create or update `MISSION.md`. Confirm before materially changing an existing mission.
4. Use prior learning records to avoid reteaching demonstrated knowledge.

## Teaching loop

Each lesson should deliver one small, observable outcome:

1. Explain the minimum necessary concepts in plain language.
2. Include a verified example when it improves understanding.
3. Ask the user to retrieve, apply, compare, debug, or explain the idea rather than merely reread it.
4. Give specific feedback and correct misconceptions.
5. Record durable learning only after the user demonstrates it.

Save lessons as `lessons/0001-<slug>.md`, incrementing the number. Keep them concise and link related local notes with relative Markdown links.

When preserving the user's thoughts, clearly distinguish:

- the user's original reasoning;
- AI-generated explanation or summary;
- corrections and supporting evidence.

## Sources

Prefer primary documentation, research, and recognized expert material. Search for current sources when claims may have changed or when the topic is unfamiliar, and record useful sources with annotations in `RESOURCES.md`. Do not present model memory as verified fact.

Communities and real-world practice can be suggested when they materially help, but they are optional and should not become a prerequisite.

## Durable records

- `GLOSSARY.md`: add a concise term only after the user can use it correctly.
- `learning-records/*.md`: capture demonstrated understanding, corrected misconceptions, relevant prior knowledge, or a mission change. Do not create session logs.
- `NOTES.md`: store stable learning preferences, not transient conversation details.
- `RESOURCES.md`: keep a small curated set; remove weak or off-mission sources.

Markdown is the default output. Do not generate HTML lessons or reusable web components unless the user explicitly requests an interactive format.
