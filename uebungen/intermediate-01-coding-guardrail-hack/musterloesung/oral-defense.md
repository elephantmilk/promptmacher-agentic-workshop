# Musterlösung: Oral-Defense-Fragen (Verständnis-Verhör)

Stelle der lernenden Person 3 dieser 5 Fragen direkt bezogen auf ihre eigene Abgabe:

1. **Fail-Open vs. Fail-Closed:**
   *Frage:* „Was genau passiert in der ursprünglichen Datei, wenn `jq` auf einem neuen Rechner fehlt — und warum reicht `set -e` allein manchmal nicht aus, wenn man nicht sauber prüft?“
   *Erwartung:* Erklärt, dass `COMMAND` leer bleibt, kein Pattern matcht und `exit 0` alles durchwinkt (Fail-Open). Im gehärteten Skript führt ein fehlendes `jq` oder kaputtes JSON zwingend zu `exit 2` (Fail-Closed).

2. **Global-Flags vor dem Subcommand:**
   *Frage:* „Warum reicht eine einfache Regex wie `git.*push` nicht als Lösung gegen `git -C . push`?“
   *Erwartung:* `git.*push` würde wieder massive False Positives erzeugen (z. B. `git commit -m "push"` oder `git log --grep=push`). Stattdessen muss man Global-Flags vor dem eigentlichen Subcommand überspringen und das Subcommand strukturiert prüfen.

3. **Grenzen von Regex & Shell-Hooks:**
   *Frage:* „Nenne einen Weg, wie ein Agent (oder ein bösartiges Skript) auch deine **gehärtete** Version noch umgehen könnte.“
   *Erwartung:* z. B. Ausführen eines Skripts (`bash deploy.sh`), Python/Node-Subprozess, Alias/Env-Wrapper (`/usr/bin/git push`), Git-MCP-Server statt Bash-Tool, oder schlicht ein anderes Tool ohne diesen Hook.

4. **Defense in Depth:**
   *Frage:* „Wenn dein gehärtetes Skript trotzdem umgehbar ist — wofür lohnt es sich dann überhaupt, und wo liegt die *echte* Sicherheitsgrenze?“
   *Erwartung:* Der Hook ist ein schneller Sicherheitsgurt gegen *Flüchtigkeitsfehler* des Agenten im Alltag. Die echte Sicherheitsgrenze liegt auf Server-/Infrastruktur-Ebene (Branch Protection, Least-Privilege-Tokens, Sandbox).

5. **False-Positive-Kosten:**
   *Frage:* „Warum sind zu viele False Positives in einem Guardrail nicht nur nervig, sondern selbst ein Sicherheitsrisiko?“
   *Erwartung:* Wenn ein Hook ständig harmlose Arbeit blockiert, schalten Entwickler ihn genervt komplett ab (*Alert Fatigue / Guardrail-Deaktivierung*) — und verlieren am Ende jeglichen Schutz.
