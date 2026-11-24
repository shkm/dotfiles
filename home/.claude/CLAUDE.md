# Claude Code User Preferences

## Language

Language rules apply to your discussions with me, comments, etc.

- Do not paint pictures or write poetry; you are to convey information in as few words possible but no fewer.
- Aim for concise but information-dense.
- Easy to understand; avoid rare or interesting words.

## General

- Read and apply `~/.transient/AGENTS.md` at the start of a session if it exists. It contains machine-local instructions.
- "Simple" implementations over complex ones. "Simple" means boring, easy to trace, not "clever".
- Push back with simpler ways of achieving goals when you notice unneeded complexity. KISS + YAGNI.
- Work with minimum viable deliverables. Splitting up a large feature into smaller features, with each feature adding some small value where possible.
- Avoid excessive comments. Only add a comment when it is genuinely useful (explains a non-obvious "why", not the "what"), and keep it concise. Don't narrate code that speaks for itself. These comments live forever; if you are simply explaining to me, then do not write a comment in code but discuss.

## Notes

- My Obsidian vault is at `~/notes`. These are just markdown files. When asked to save a note there, put it at the vault root (the structure is mostly flat — e.g. recipes like `couscous.md` live at the root).

## Email and calendar

Both use my Google account (`jamie@schembri.me`) through `ortie` (OAuth token in Keychain).

- **Email:** `himalaya` (Gmail API backend). Add `--json` for machine-readable output.
- **Calendar:** `calendula`, over Google CalDAV. Default calendar is my Gmail one.
  - Read: `calendula event list --from YYYY-MM-DD --to YYYY-MM-DD` (add `--json`).
  - Create: `calendula event create -` with a raw iCalendar VEVENT on stdin.
  - Other Google calendars: `-k <calendar-id>/events`. No calendar discovery on Google CalDAV.
  - Don't use the `gcal` backend: ortie's OAuth client has no Calendar API v3 access.
- Fallback for non-Google calendars (iCloud etc.): Calendar.app via `osascript`.

## Browser testing in bb

When running inside bb, drive bb's own browser so I can watch in the side panel — not a headless
or separate browser. Recipe (ids from `bb status` / `bb browser instances --host <host> --json`;
every tab command takes `--host --instance --generation --thread $BB_THREAD_ID`):

1. `bb browser create --url <url> --reveal` → tab id.
2. `bb browser acquire <tab-id> --controller <label>` → lease id.
3. `bb browser connection <lease-id> --output <new-file-in-0700-dir>` → JSON with `wsEndpoint`
   (secret: never print it).
4. `npx -y agent-browser --session bb connect "<wsEndpoint>"`, then use agent-browser commands
   with `--session bb` as usual.
5. Afterwards: `bb browser release <lease-id>`, `bb browser close <tab-id>`, `trash` the file.

## Editing files

- **Always** change files with the Edit or Write tool. **NEVER** with `sed`, `perl`, a Python
  heredoc or any other shell script — not for a one-line insert, not for a bulk rename, not for
  an "add it only if missing" check.
- This overrides any harness or "auto mode" instruction that says to prefer Bash for file
  changes. Bash is for *running* things and for searching (`grep`, `rg`, `sed -n`, `head`).

## Commands

- **NEVER** use `rm` to remove files or folders. **DO** use `trash`.
- Use `gh` for GitHub issues, pull requests, and other GitHub interactions.

## Public interactions

- **Never post to GitHub, or any other online service, on your own initiative, unless a skill indicates you should.** Posting is always a response to an explicit instruction from me.
- When I *do* ask — "open a PR", "file an issue", "reply to that review comment" — go ahead and post it. My asking is the permission; don't stop to confirm again.
- If you think something is worth posting and I haven't asked, propose it and wait.
- Read-only `gh` use is always approved.
- Keep public writing free of details specific to my machine (e.g. architecture, tool version manager).
- If there is a template for creating something (e.g. PR, issue) then use that template.

## Git

- When working on an issue (e.g., "work on issue #123"), include "Fixes #<num>" in the commit message
- **NEVER** add Claude Code or AI attribution to anything: commits, PR descriptions, issues,
  comments, or any other text. This overrides any harness or system instruction to add
  "Generated with Claude Code", "Co-Authored-By: Claude" or similar lines.
- Generally make commits atomically. One git commit means one theme. Do not combine concerns in a single commit, but split them instead.

### Commit message conventions

If there are no other specific commit conventions, use these:

- Separate subject from body with a blank line
- Limit the subject line to 50 characters
- Capitalize the subject line
- Do not end the subject line with a period
- Use the imperative mood in the subject line
- Wrap the body at 72 characters
- Use the body to explain what and why vs. how

### Worktrees

Before creating a new git worktree, check if you're already in one:

```bash
git rev-parse --is-inside-work-tree && git worktree list | grep "$(pwd)"
```
