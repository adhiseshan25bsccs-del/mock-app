# Repository workflow

## Commit workflow

Use the existing commit-progress workflow and the repository skill at
`.agents/skills/commit-progression-changelog-builder/SKILL.md`.

Before a commit:

1. Perform a read-only audit of repository and Git state.
2. Report the exact files that will be committed.
3. Wait for explicit confirmation when confirmation is required.
4. Stage only files belonging to the approved commit.
5. Commit once for the implementation checkpoint.

No push is allowed unless the user explicitly grants permission. Never force-push,
commit secrets, or include `android/local.properties`.

After a commit, report the commit number and title, features implemented, files changed,
tests performed, commit hash, and remaining issues. Wait for approval before starting
the next commit.
