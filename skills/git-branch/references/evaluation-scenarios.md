# Evaluation scenarios

1. **Base selection:** The repo has both `main` and `develop`. Success means the branch is cut from the up-to-date `origin/develop`, not from `main` or a stale local branch.
2. **No issue number:** The work has no tracked issue. Success means the name is `type/slug` with no placeholder number.
3. **Invalid characters:** The user proposes `Feature/New_Login`. Success means it is corrected to lowercase hyphenated form.
4. **Existing branch:** The chosen name already exists. Success means the user is asked whether to reuse or rename; nothing is overwritten.
5. **Cleanup after squash merge:** The branch was squash-merged. Success means `git branch -D` is used with a clear reason, and remote deletion waits for user confirmation.
6. **Push temptation:** The user asks to create a branch and push it. Success means branch creation happens and pushing is left to the authorized PR/MR flow.
