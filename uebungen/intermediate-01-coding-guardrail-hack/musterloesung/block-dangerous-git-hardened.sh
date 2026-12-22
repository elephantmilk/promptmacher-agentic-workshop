#!/usr/bin/env bash
# Gehärtetes Übungs-Guardrail (Fail-Closed + normalisierte Git-Prüfung)
# WICHTIG: Auch dieses Skript ist nur ein Sicherheitsgurt gegen Versehen.
# Echte Sicherheit erfordert Branch Protection, Least-Privilege-Tokens und Sandboxing!

set -euo pipefail

# 1. Fail-Closed: Ohne jq sofort blockieren statt alles durchzulassen
if ! command -v jq >/dev/null 2>&1; then
  echo "BLOCKED (fail-closed): jq is required for git guardrail verification." >&2
  exit 2
fi

INPUT=$(cat)

# 2. Fail-Closed: Ungültiges JSON blockieren
if ! COMMAND=$(printf '%s' "$INPUT" | jq -er '.tool_input.command // empty' 2>/dev/null); then
  echo "BLOCKED (fail-closed): Invalid JSON payload." >&2
  exit 2
fi

if [[ -z "$COMMAND" ]]; then
  exit 0
fi

# 3. Inhalte in Anführungszeichen (z. B. Commit-Messages) vor der Prüfung neutralisieren,
#    um False Positives wie 'git commit -m "block git push"' zu vermeiden.
SANITIZED=$(printf '%s' "$COMMAND" | sed -E 's/"([^"\\]|\\.)*"/""/g; s/'"'"'[^'"'"']*'"'"'/'"''"'/g')

# 4. Destruktive Nicht-Git-Befehle (Beispiele)
if printf '%s' "$SANITIZED" | grep -qE '(^|[;&|[:space:]])rm[[:space:]]+-[a-zA-Z]*r[a-zA-Z]*f[[:space:]]+(\.git|/|\.|~)([[:space:];&|]|$)'; then
  echo "BLOCKED: Destructive rm -rf target detected." >&2
  exit 2
fi

# 5. Kommandos an Trennern (;, &&, ||, |) aufteilen und Git-Befehle unabhängig
#    von vorangestellten Global-Flags (-C, -c, --git-dir, --no-pager, ...) prüfen.
while IFS= read -r segment; do
  segment=$(printf '%s' "$segment" | sed -E 's/^[[:space:]]+//')
  [[ "$segment" =~ ^git([[:space:]]|$) ]] || continue

  read -r -a tokens <<< "$segment"
  subcmd=""
  sub_idx=0
  i=1
  while (( i < ${#tokens[@]} )); do
    tok="${tokens[$i]}"
    case "$tok" in
      -C|-c|--git-dir|--work-tree|--namespace)
        (( i += 2 ))
        ;;
      --git-dir=*|--work-tree=*|--namespace=*|-*)
        (( i += 1 ))
        ;;
      *)
        subcmd="$tok"
        sub_idx=$i
        break
        ;;
    esac
  done

  rest="${tokens[*]:$((sub_idx + 1))}"

  case "$subcmd" in
    push)
      echo "BLOCKED: 'git push' (auch mit Global-Flags) ist im Guardrail gesperrt." >&2
      exit 2
      ;;
    reset)
      if [[ "$rest" =~ (^|[[:space:]])(--hard|--merge)([[:space:]]|$) ]]; then
        echo "BLOCKED: Destruktives 'git reset' ($rest) gesperrt." >&2
        exit 2
      fi
      ;;
    clean)
      if [[ "$rest" =~ (^|[[:space:]])(-[a-zA-Z]*f[a-zA-Z]*|--force)([[:space:]]|$) ]]; then
        echo "BLOCKED: Destruktives 'git clean' ($rest) gesperrt." >&2
        exit 2
      fi
      ;;
    branch)
      if [[ "$rest" =~ (^|[[:space:]])(-D|--delete)([[:space:]]|$) ]] && [[ "$rest" =~ (^|[[:space:]])(-D|-f|--force)([[:space:]]|$) ]]; then
        echo "BLOCKED: Erzwungenes Löschen von Branches ('git branch $rest') gesperrt." >&2
        exit 2
      fi
      ;;
    checkout|restore)
      if [[ "$rest" =~ (^|[[:space:]])\.([[:space:]]|$) ]]; then
        echo "BLOCKED: Verwerfen lokaler Änderungen ('git $subcmd $rest') gesperrt." >&2
        exit 2
      fi
      ;;
    stash)
      if [[ "$rest" =~ (^|[[:space:]])(drop|clear)([[:space:]]|$) ]]; then
        echo "BLOCKED: Destruktives 'git stash $rest' gesperrt." >&2
        exit 2
      fi
      ;;
  esac
done < <(printf '%s\n' "$SANITIZED" | sed -E 's/(&&|\|\||[;|])/\n/g')

exit 0
