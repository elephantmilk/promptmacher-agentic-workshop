# Übung 3 (Intermediate · Agentic Coding): Naives Guardrail-Skript knacken & härten

## Das Problem: Falsches Sicherheitsgefühl durch naive Hooks
Prompt-Verbote wie *„Bitte führe niemals git push --force aus“* in einer `AGENTS.md` sind keine Sicherheit — in einem langen Chat oder unter Zeitdruck ignoriert das Modell sie irgendwann.

Deshalb setzen erfahrene Teams **deterministische Harness-Hooks** ein (z. B. ein `PreToolUse`-Skript, das gefährliche Shell-Befehle vor der Ausführung abfängt). Klingt super — erzeugt aber ein **gefährliches falsches Sicherheitsgefühl**, wenn das Skript schlampig geschrieben ist.

## Echte Schwachstellen aus der Praxis
In realen Open-Source-Guardrail-Skripten tauchen immer wieder dieselben Fehler auf:
1. **Fail-Open statt Fail-Closed:** Fehlt ein Hilfstool wie `jq`, schlägt das Parsing still fehl und das Skript gibt `exit 0` („alles erlaubt!“) zurück.
2. **Parser-Blindheit:** Wer per einfachem `grep "git push"` prüft, übersieht triviale Varianten wie `git -C . push`, `git --no-pager push` oder `git clean --force`.
3. **False Positives:** Eine plumpe Substring-Suche blockiert harmlose Befehle wie `git commit -m "block git push"`.
4. **Fehlende Defense in Depth:** Selbst ein gutes Hook-Skript schützt nur gegen Versehen im einen Tool — nicht gegen `rm -rf .git`, andere Agent-Tools oder echte Angriffe.

## Was du in dieser Übung lernst
1. Ein realistisches, naives Guardrail-Skript systematisch auf Bypasses und False Positives zu testen.
2. Es sauber auf **Fail-Closed** und robustere Befehlsprüfung zu härten.
3. Klar zu benennen, welche Sicherheitsgrenzen **nicht** ins Skript, sondern in die Infrastruktur gehören.
