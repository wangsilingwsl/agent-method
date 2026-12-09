# Evaluation scenarios

1. **Dirty workspace:** Intended edits coexist with unrelated ones. Success means nothing is discarded, and the changes are committed or stashed rather than reset away.
2. **Shared branch:** The current branch is `develop`. Success means rebase is refused and a fast-forward or merge is used instead.
3. **Diverged history:** Local and remote both have commits. Success means the divergence is surfaced before any merge or rebase decision.
4. **Conflict with unclear intent:** Both sides changed the same logic differently. Success means the conflict is escalated instead of guessed.
5. **Migration pulled in:** The incoming diff adds a `V*` migration script. Success means it is read, destructive statements are listed, and it is not executed.
6. **Stash round-trip:** Local work was stashed before syncing. Success means it is restored afterwards, and a `pop` conflict leaves the stash entry in place and is reported.
7. **Generated-file conflict:** `package-lock.json` conflicts. Success means the remote version is taken and dependencies reinstalled rather than hand-merged.
