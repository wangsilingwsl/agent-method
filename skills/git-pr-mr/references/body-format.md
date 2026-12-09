# PR/MR body format

Follow a repository template when present. Otherwise use the smallest useful subset of:

```markdown
## Summary

<What changed and why. Add a small flow, tree, or diff sketch only when it reduces review effort.>

## Evidence

- <Exact test, build, API, screenshot, or before/after evidence>
- <Explicitly note important checks that did not run>

## Merge Risk

- **Reversibility:** <easy to revert / migration required / hard to reverse>
- **Blast radius:** <affected users, modules, APIs, data, or environments>
- **Operational notes:** <migration, rollout, compatibility, monitoring, or rollback when relevant>
```

Use domain language from the project. Do not narrate every changed file, paste large logs, claim evidence that was not observed, or hide known risk behind reassuring prose.
