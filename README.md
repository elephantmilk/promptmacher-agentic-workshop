# Promptmacher Agentic-Workshop — Begleit-Repository

Willkommen im Begleit-Repository zu den **Promptmacher Agentic-Lernpfaden auf tutoreon** (Agentic Coding, Agentic Marketing & Agentic Sales).

Dieses Repository ist kein theoretisches Lehrbuch, sondern dein **Werkzeugkasten zum Nachschlagen, Kopieren und Üben** — für die 4-wöchige Kursbegleitung (Beginner & Intermediate) und für den Alltag danach.

---

## Kein Entwickler? So nutzt du dieses Repo in 2 Minuten mit deinem KI-Agenten

Du musst kein Git, kein Terminal und keinen Code beherrschen, um mit diesem Repository zu arbeiten. Heute reicht es, **deinen KI-Agenten auf diesen Ordner zu richten** — der Agent liest automatisch die Datei `AGENTS.md` und weiß sofort, wie er dich als Coach durch die Übungen führt (ohne dir einfach fertige Lösungen hinzuwerfen).

### So startest du (wähle deinen Weg)

1. **Mit Desktop-Agent / IDE (Claude Code, Cursor, Codex, Windsurf):**
   - Lade das Repository herunter (als ZIP entpacken oder klonen) und öffne den Ordner `promptmacher-agentic-repo` in deinem Tool.
   - Starte einen neuen Chat und füge den Startprompt unten ein.
2. **Mit Chat-App (Claude, ChatGPT, Grok) ohne lokalen Ordner:**
   - Lade `AGENTS.md`, `GLOSSARY.md` und den gewünschten Ordner aus `vorlagen/` oder `uebungen/` als Dateien in deinen Chat hoch (oder gib deinem Agenten den Repo-Link, falls er Web-/GitHub-Zugriff hat).
   - Füge den Startprompt unten ein.

### Copy-Paste-Startprompt

```text
Lies zuerst AGENTS.md in diesem Repository. Ich mache den Promptmacher Agentic-Workshop auf tutoreon.
Mein Bereich ist [Marketing / Sales / Coding] und mein Level ist [Beginner / Intermediate].
Führe mich jetzt Schritt für Schritt durch meine erste passende Übung aus uebungen/.
Wichtig: Verrate mir die Musterlösung NICHT vorab, sondern stelle mir Aufgaben, prüfe meinen Versuch ehrlich und frag mich am Ende kurz ab, ob ich es wirklich verstanden habe.
```

---

## Was liegt wo? (Navigationskarte)

| Pfad | Zweck | Wann du es brauchst |
| --- | --- | --- |
| `AGENTS.md` | Spielregeln & Navigationskarte für deinen KI-Agenten | Automatisch beim Start jedes Agenten |
| `GLOSSARY.md` | Deutsch–Englisch-Glossar mit Beispielen aus Coding, Marketing & Sales | Immer, wenn ein Fachbegriff unklar ist |
| `vorlagen/01-grilling-prompt.md` | Strukturierter Rückfragen-Prompt mit Anti-Frage-Müdigkeits-Regel | Bevor du ein vages Briefing an eine KI gibst |
| `vorlagen/02-one-page-spec.md` | Einseitige Spezifikation für Features, Kampagnen & Sales-Workflows | Nach dem Grilling, vor der Umsetzung |
| `vorlagen/03-handoff-template.md` | Verlustarme Übergabe für frische Sessions (inkl. Sackgassen) | Sobald ein Chat lang, träge oder ungenau wird |
| `vorlagen/04-adr-template.md` | Schlankes 3-Kriterien-Entscheidungsprotokoll (ADR) | Bei wichtigen Architektur- oder Prozess-Weichenstellungen |
| `DSGVO-LEITFADEN.md` | Kompletter Datenschutz-Rundumblick (PII, AVV, Drittland, DSFA, MCP-Datenflüsse, AI Act) für Coding, Marketing & Sales | Bevor du echte Personen- oder Kundendaten mit einem Agenten verarbeitest |
| `vorlagen/05-security-dsgvo-checkliste.md` | DACH-Praxischeck: Kundendaten, Prompt Injection, Secrets, Budgets | Vor jedem realen Einsatz mit Firmendaten oder Tools |
| `uebungen/beginner-01-marketing-grilling/` | Übung: Vages Kampagnen-Briefing grillen statt blind generieren | Woche 1–2 (Beginner, Agentic Marketing) |
| `uebungen/beginner-02-sales-handoff/` | Übung: Überfüllten Recherche-Chat verlustarm & sicher übergeben | Woche 2–3 (Beginner, Agentic Sales) |
| `uebungen/intermediate-01-coding-guardrail-hack/` | Übung: Naives Guardrail-Skript knacken, härten & verteidigen | Woche 3–4 (Intermediate, Agentic Coding) |
| `QUELLEN-UND-LIZENZEN.md` | Transparente Quellen, Lizenzen & was Promptmacher ergänzt hat | Zum Nachprüfen & Weiterlesen |

---

## Grundprinzipien dieses Kurses

- **Kein Tool-Lock-in:** Alles hier funktioniert mit Claude, ChatGPT, Cursor, Codex, Grok oder jedem anderen modernen Agenten.
- **Artefakte statt Chat-Friedhof:** Gute Ergebnisse entstehen aus klaren Dateien (Spec, Handoff, ADR, Checkliste) — nicht aus 120-Nachrichten-Chats.
- **Keine Illusion von Kompetenz:** *Gelesen ≠ gekonnt.* Jede Übung folgt dem 3-Stufen-Prinzip (`erklaerung.md` → `aufgabe/` → `musterloesung/`) und endet mit einer kurzen Verständnisprüfung (*Oral Defense*).
- **Datenschutz von Anfang an:** DSGVO steckt in jeder Übung und Vorlage — und gesammelt in `DSGVO-LEITFADEN.md`.
- **Ungeschönte Realität:** Wir zeigen nicht nur, was glänzt, sondern genau dort, wo Agenten nerven, halluzinieren, Budgets verbrennen oder Sicherheitslücken aufreißen.
