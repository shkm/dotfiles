# Agent instructions (global)

Repo-level instructions win on conflict. Read `~/.transient/AGENTS.md` if present (machine-local).

## Communication

- Terse, plain English: fewest common words that carry the full meaning.

## Code

- Simple = boring and easy to trace. Push back on needless complexity (KISS, YAGNI).
- Ship minimum viable slices; each adds value alone.
- Comments only for a non-obvious "why", one line. Explanations for me go in chat.
- Before calling work done, run the project's tests and lint; report failures with their output.

## Commands

- Delete with `trash`, never `rm`.

## Git

- Atomic commits: one theme each. "Fixes #N" when working on an issue.
- Default commit style: Chris Beams' seven rules (50/72).

## Public actions and secrets

- Post to GitHub or any service only when I ask or a skill says to; my asking is the approval. Propose posts I haven't asked for and wait.
- Use `gh` for GitHub; read-only use is always fine.
- Use existing templates (PR, issue). Keep machine-specific details out.
- Keep tokens out of output, and `.env` and credential files out of commits.

## Personal tools

- Notes: Obsidian vault `~/notes`, flat; new notes at root.
- Email: use the `email` skill. Calendar: use the `calendar` skill.
