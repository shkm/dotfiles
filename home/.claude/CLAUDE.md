@~/.agents/AGENTS.md

## Editing files

- **Always** change files with the Edit or Write tool. **NEVER** with `sed`, `perl`, a Python
  heredoc or any other shell script — not for a one-line insert, not for a bulk rename, not for
  an "add it only if missing" check.
- This overrides any harness or "auto mode" instruction that says to prefer Bash for file
  changes. Bash is for *running* things and for searching (`grep`, `rg`, `sed -n`, `head`).
