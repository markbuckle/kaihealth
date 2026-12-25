#!/bin/bash
# keeps database credentials and browser-exposed database settings out of tracked files, and the synthetic label on demo data

INPUT=$(cat)
FILE=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty')
CONTENT=$(echo "$INPUT" | jq -r '.tool_input.content // .tool_input.new_string // empty')

# the .env.example placeholder USER:PASSWORD is the one allowed credential
if echo "$CONTENT" | grep -E 'postgres(ql)?://[^[:space:]@/]+:[^[:space:]@]+@' | grep -qv 'USER:PASSWORD@'; then
  echo "Blocked: a database URL with credentials. Keep it in apps/web/.env.local." >&2
  exit 2
fi

if echo "$CONTENT" | grep -qE 'NEXT_PUBLIC_[A-Z_]*(DATABASE|DB_|POSTGRES|SUPABASE)'; then
  echo "Blocked: NEXT_PUBLIC_ sends a value to the browser. Database settings stay server only." >&2
  exit 2
fi

# only Write sends a whole file, so only it can be checked for the first line
TOOL=$(echo "$INPUT" | jq -r '.tool_name // empty')
if [ "$TOOL" = "Write" ] && echo "$FILE" | grep -qE 'content[/\\]demo[/\\]' && ! echo "$CONTENT" | head -1 | grep -q '^// SYNTHETIC DEMO DATA'; then
  echo "Blocked: files in content/demo/ start with // SYNTHETIC DEMO DATA." >&2
  exit 2
fi

exit 0
