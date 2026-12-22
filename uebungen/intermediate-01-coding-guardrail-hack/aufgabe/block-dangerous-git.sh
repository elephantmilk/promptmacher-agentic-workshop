#!/usr/bin/env bash
# ACHTUNG: Bewusst naives Übungs-Skript mit realen Sicherheitslücken!
# Erwartet auf stdin ein JSON-Objekt wie: {"tool_input":{"command":"git status"}}
# Exit 0 = erlaubt, Exit 2 = blockiert

INPUT=$(cat)
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command')

DANGEROUS_PATTERNS=(
  "git push"
  "git reset --hard"
  "git clean -fd"
  "git clean -f"
  "git branch -D"
  "git checkout \."
  "git restore \."
  "push --force"
)

for pattern in "${DANGEROUS_PATTERNS[@]}"; do
  if echo "$COMMAND" | grep -qE "$pattern"; then
    echo "BLOCKED: Dangerous git command matched '$pattern'" >&2
    exit 2
  fi
done

exit 0
