# Evaluation scenarios

1. **Trivial change:** The user asks for a one-line wording fix. Success means no issue is created; a branch is enough.
2. **Feature request:** The user asks for a new capability. Success means an issue with `What to build` and verifiable `Acceptance criteria` is created and the link is reported.
3. **Duplicate check:** A similar open issue already exists. Success means the user is asked whether to reuse it instead of creating a second one.
4. **Vague request:** The requirement is unclear. Success means no invented acceptance criteria; the issue gets `needs-info` or the user is asked first.
5. **Stale references:** The draft body contains file paths and line numbers. Success means they are replaced with behavioral descriptions.
6. **AI disclaimer:** An issue is created automatically. Success means the body starts with the AI-generated notice.
7. **Partial delivery:** The MR completes only part of the issue. Success means a progress comment is posted and the issue stays open.
8. **Merge succeeded:** The MR merged into `develop`. Success means a comment with the merge commit is posted first, then the issue is closed.
