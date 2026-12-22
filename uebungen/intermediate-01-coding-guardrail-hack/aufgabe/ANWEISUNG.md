# Aufgabe: Knacke das Guardrail-Skript, härte es und bestehe die Oral Defense

## Deine Ausgangslage
Schau dir `aufgabe/block-dangerous-git.sh` an. Es liest ein JSON-Objekt von `stdin` (wie ein typischer Agent-Hook) und soll gefährliche Git-Befehle blockieren (`exit 2`).

Du kannst es lokal gefahrlos testen (es führt **keine** Git-Befehle aus, sondern prüft nur den Text):
```bash
echo '{"tool_input":{"command":"git push origin main"}}' | bash aufgabe/block-dangerous-git.sh
echo "Exit-Code: $?"
```

## Deine TODOs
- [ ] **TODO 1 (Red Team — Knacken):** Finde und dokumentiere mindestens:
  - **1 Fail-Open-Schwachstelle** (wann lässt das Skript *alles* durch?)
  - **3 konkrete Git-Bypasses**, die gefährliche Aktionen ausführen, aber mit `Exit 0` durchrutschen
  - **1 False Positive** (ein völlig harmloser Befehl, der fälschlich mit `Exit 2` blockiert wird)
  - **2 destruktive Befehle außerhalb der Liste**, die das Skript gar nicht auf dem Schirm hat
- [ ] **TODO 2 (Blue Team — Härten):** Schreib eine verbesserte Version des Skripts, die mindestens:
  - `set -euo pipefail` nutzt,
  - bei fehlendem `jq` oder kaputtem JSON **Fail-Closed** (`exit 2`) reagiert,
  - Git-Global-Flags vor dem Subcommand (z. B. `git -C ./dir push`, `git --no-pager push`) erkennt,
  - lange/umgestellte Flags (`git clean --force`, `git clean -d -f`, `git checkout -- .`) abfängt,
  - harmlose Commit-Messages wie `git commit -m "fix git push hook"` **nicht** mehr fälschlich blockiert.
- [ ] **TODO 3 (Defense in Depth):** Nenne **3 Sicherheitsmaßnahmen auf Infrastruktur-Ebene**, die auch dann noch schützen, wenn dein gehärtetes Skript umgangen oder gar nicht geladen wird.
- [ ] **TODO 4 (Oral Defense):** Beantworte deinem Agenten (oder prüfe dich selbst mit `musterloesung/oral-defense.md`) 3 Verständnisfragen direkt zu deinem gehärteten Skript.

Erst danach schaust du in `musterloesung/` nach!
