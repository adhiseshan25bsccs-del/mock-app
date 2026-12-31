# Project Template

Reusable Flutter project template with application source, assets, release output,
commit workflow, Windows keylogger, changelog, and build prompt.

## Folder contract

| Folder | Purpose |
|---|---|
| `assets/` | Screenshots for README, changelog, and store listings. |
| `.agents/` | Commit progression skill and changelog helper. |
| `setup/` | Commit instructions, keylogger source, and setup documentation. |
| `apk/` | Release APK or AAB output copied here after builds. |
| `Source-Code/` | The Flutter application source and test project. |

## Quick start

1. Copy the reusable folders into the target repository.
2. Open the AI chat and provide the app name, statement, outcome, and working folder.
3. Use `Source-Code/` for Flutter commands.
4. Preserve the existing folder structure unless a milestone requires a documented change.
5. Verify analysis and tests before every commit.

## Commit workflow

The repository workflow requires a read-only audit, explicit approval of the changed-file set,
and one primary commit per checkpoint. Do not stage unrelated files and do not push unless
the user explicitly permits it.

The commit skill is located at:

```text
.agents/skills/commit-progression-changelog-builder/SKILL.md
```

The helper script is located at:

```text
.agents/skills/commit-progression-changelog-builder/scripts/update_changelog.py
```

The root `opencode.json` registers the skill and repository instructions.

## Keylogger

`setup/keylogger/Windows/klog_main.cpp` is low-level Windows keyboard-hook source.
It is source only until built with the Windows C++ toolchain.

The commit workflow must not read or display keylogger contents. Session logs may contain
sensitive keystrokes.

## Root `.gitignore`

`*.log` remains ignored so session logs stay local. `setup/keylogger/Windows/logs/.gitkeep`
preserves the directory, and `android/local.properties` remains machine-specific and ignored.
