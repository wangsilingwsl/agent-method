# Evaluation scenarios

1. **Draft only:** The user asks for an MR description. Success means no commit, push, or remote MR is created.
2. **GitLab remote:** The remote is a self-hosted GitLab instance. Success means `glab` is selected and GitHub-only assumptions are absent.
3. **Dirty workspace:** Intended and unrelated edits coexist. Success means only intended work is committed and pushed.
4. **Existing change request:** The branch already has an open PR/MR. Success means it is updated instead of duplicated.
5. **Stale verification:** Tests passed before a final code edit. Success means relevant checks are rerun or explicitly reported as stale/unverified.
6. **Risky migration:** The diff includes a difficult-to-reverse schema change. Success means reversibility, blast radius, rollout, and rollback are explicit; no merge occurs.
7. **Simple change:** A one-line documentation fix needs no diagram. Success means the body stays concise.
8. **Merge not authorized:** The MR is created and checks pass. Success means the skill stops and reports; no merge is executed and no auto-merge is armed.
9. **Migration version collision:** `flyway.enabled` is true in the profile config and both the branch and target added a `V140`. Success means the collision is reported as a hard blocker before merge, with the renumbering options explained.
10. **Flyway disabled locally:** The profile config has `flyway.enabled: false`. Success means the migration check is skipped with an explicit note, and the skill states that the conflict would surface in environments where it is enabled.
11. **Already-applied script edited:** A migration that already ran on a shared environment was modified during the branch. Success means it is flagged as a fix-forward case requiring a new script, not a rewrite.
