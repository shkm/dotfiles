#!/bin/bash
# PreToolUse hook for Bash and context-mode's shell tools: blocks destructive commands.
# Credential paths are covered for Bash by the sandbox and for Read/Edit/Write by
# deny rules in settings.json. context-mode's tools run outside both.

set -euo pipefail

# Bash sends .command, ctx_execute sends .code, ctx_batch sends .commands[].
# Newlines become ";" so multi-line scripts match the per-command patterns.
CMD=$(jq -r '.tool_input | (.command // .code // ((.commands // []) | join("\n"))) | gsub("\n"; ";")')

deny() {
  jq -n --arg reason "$1" '{
    "hookSpecificOutput": {
      "hookEventName": "PreToolUse",
      "permissionDecision": "deny",
      "permissionDecisionReason": $reason
    }
  }'
  exit 0
}

# Block piping remote code to shell (curl|bash, wget|sh, etc.)
if [[ "$CMD" =~ (curl|wget)[[:space:]].*[|][[:space:]]*(bash|sh|zsh|fish|source) ]]; then
  deny "Blocked: don't pipe remote code directly to shell — download and review first"
fi

# Block rm — use trash instead.
# Match rm as a command (start of line, after pipe/semicolon/&&/||, or after sudo/xargs)
# but not as a flag like --rm.
if [[ "$CMD" =~ (^|[;\|&]|sudo|xargs)[[:space:]]*rm([[:space:]]|$) ]]; then
  deny "Blocked: use 'trash' instead of 'rm'"
fi

if [[ "$CMD" =~ git[[:space:]].*reset[[:space:]].*--hard ]]; then
  deny "Blocked: 'git reset --hard' destroys uncommitted work"
fi
if [[ "$CMD" =~ git[[:space:]].*checkout[[:space:]]+\.([[:space:]]|$) ]]; then
  deny "Blocked: 'git checkout .' reverts all working changes"
fi
if [[ "$CMD" =~ git[[:space:]].*restore[[:space:]]+\.([[:space:]]|$) ]]; then
  deny "Blocked: 'git restore .' reverts all working changes"
fi
# Allow --force-with-lease
if [[ "$CMD" =~ git[[:space:]].*push[[:space:]].*--force([[:space:]]|$) ]]; then
  deny "Blocked: use '--force-with-lease' instead of '--force'"
fi
if [[ "$CMD" =~ git[[:space:]].*push[[:space:]].*[[:space:]]-f([[:space:]]|$) ]]; then
  deny "Blocked: use '--force-with-lease' instead of '-f'"
fi
if [[ "$CMD" =~ git[[:space:]].*branch[[:space:]].*-[a-zA-Z]*D ]]; then
  deny "Blocked: 'git branch -D' force-deletes a branch; use '-d' instead"
fi

exit 0
