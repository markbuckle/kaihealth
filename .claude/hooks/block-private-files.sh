#!/bin/bash
# the Read deny rules in settings.json do not cover the shell, so any command naming these files is refused (cat, git add -f, cp)

INPUT=$(cat)
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // empty')

if echo "$COMMAND" | grep -qE '\.env([^.[:alnum:]_]|$)|\.env[^[:space:]]*\.local|\.local\.sql'; then
  echo "Blocked: this command names an env file or a local seed, which hold real names and secrets." >&2
  exit 2
fi

exit 0
