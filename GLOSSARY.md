# GLOSSARY.md — Agentic-Glossar (Deutsch–Englisch)

Dieses Glossar legt die Begriffe für alle Promptmacher-Lernpfade verbindlich fest. Jeder Begriff wird konsistent verwendet — im Kurs, in den Vorlagen und im Gespräch mit deinem KI-Agenten.

---

## 1. Grilling (Spezifikations-Interview)
- **Kurzdefinition:** Du lässt den KI-Agenten zuerst gezielte Rückfragen stellen, bevor er irgendetwas produziert, um Lücken, Widersprüche und stille Annahmen ans Licht zu holen.
- **Wo es kippt:** Ohne Abbruchgrenze droht *Frage-Müdigkeit* (endlose Frage-Runden) oder *Durchwinken* (du tippst nur noch „ja“ auf die Vorschläge des Agenten).
- **Beispiele:**
  - *Coding:* Vor dem Bau eines Exports klärt der Agent Dateiformat, maximale Zeilenanzahl und Fehlerbehandlung.
  - *Marketing:* Vor dem Texten einer Kampagne klärt der Agent Zielgruppe, Budget, Tonalität und das genaue Angebotsziel.
  - *Sales:* Vor einer Cold-Mail-Sequenz klärt der Agent Entscheider-Rolle, No-Go-Aussagen und das konkrete Gesprächsziel.

## 2. Spec / One-Page Spec (Anforderungsdokument)
- **Kurzdefinition:** Eine knappe, schriftliche Ein-Seiten-Spezifikation, die Ziel, Nicht-Ziele (*Out of Scope*), Erfolgskriterien und Grenzen festhält, bevor die Umsetzung startet.
- **Wo es kippt:** Zu lang → niemand liest sie; zu vage → der Agent rät und liefert Ausschuss.
- **Beispiele:**
  - *Coding:* Einseitige Feature-Spec für einen CSV-Importer inkl. erlaubter Fehlerfälle.
  - *Marketing:* Kampagnen-Briefing auf einer Seite mit klarer Zielmetrik und expliziten No-Go-Claims.
  - *Sales:* Einseitiges Playbook für die Lead-Qualifizierung inkl. K.-o.-Kriterien.

## 3. Vertical Slice (Vertikaler Durchstich)
- **Kurzdefinition:** Statt erst alles halbfertig vorzubereiten, baust du einen winzigen, aber **durchgängig funktionierenden** Ausschnitt von Anfang bis Ende und prüfst ihn sofort.
- **Wo es kippt:** Wer 10 Teile gleichzeitig halb baut, merkt Denkfehler erst, wenn bereits viel Zeit und Tokens verbrannt sind.
- **Beispiele:**
  - *Coding:* Ein einzelner Endpunkt vom Button bis zur Datenbank mit einem Test, statt erst das ganze Datenmodell zu entwerfen.
  - *Marketing:* Eine fertige Anzeige inkl. Landingpage-Headline testen, statt erst 30 Social-Posts auf Vorrat zu schreiben.
  - *Sales:* Eine echte Demo-Mail für einen echten Lead bauen und prüfen, statt sofort 50 Leads blind durchlaufen zu lassen.

## 4. Handoff (Kontext-Übergabe)
- **Kurzdefinition:** Eine kompakte, strukturierte Übergabedatei, mit der du den Stand eines langen Chats sauber in eine frische Session überträgst.
- **Wo es kippt:** *Stille Verlustkompression* — wenn verworfene Sackgassen fehlen, läuft der neue Agent genau in dieselbe Sackgasse nochmal.
- **Beispiele:**
  - *Coding:* Übergabe des aktuellen Bugfix-Stands inkl. bereits geprüfter Hypothesen und veränderter Dateien.
  - *Marketing:* Übergabe einer Positionierungs-Session inkl. verworfener Claim-Richtungen an einen frischen Text-Chat.
  - *Sales:* Übergabe einer Kunden-Recherche inkl. bestätigter Fakten, offener Fragen und bereinigter Personendaten.

## 5. Smart Zone / Dumb Zone (Kontext-Qualitätszone)
- **Kurzdefinition:** In der *Smart Zone* ist das Kontextfenster schlank und fokussiert — der Agent denkt scharf. In der *Dumb Zone* (überladener Chat voller Irrwege, Logs und alter Entwürfe) steigt die Fehler- und Halluzinationsrate spürbar.
- **Wo es kippt:** Wer aus Bequemlichkeit stundenlang im selben Chat bleibt, bezahlt mehr Tokens für schlechtere Antworten.
- **Beispiele:**
  - *Coding:* Nach 40 Debug-Nachrichten widerspricht sich der Agent selbst und überschreibt funktionierenden Code.
  - *Marketing:* Nach 15 Überarbeitungsrunden vermischt der Agent alte, verworfene Slogans mit dem neuen Briefing.
  - *Sales:* Nach 6 hochgeladenen Firmenprofilen verwechselt der Agent Kennzahlen von Lead A und Lead B.

## 6. Context Pointer (Kontext-Zeiger)
- **Kurzdefinition:** Statt dem Agenten riesige Dokumente permanent in den Prompt zu stopfen, gibst du ihm eine kurze Karte mit Dateipfaden („Wenn du X brauchst, lies Datei Y“).
- **Wo es kippt:** Zu viele Regeln auf einmal in einer Mammut-Datei verstopfen das Arbeitsgedächtnis und drücken den Agenten sofort in die Dumb Zone.
- **Beispiele:**
  - *Coding:* Eine kurze `AGENTS.md`, die auf `docs/architecture.md` und `tests/` verweist.
  - *Marketing:* Eine Brand-Übersicht, die für Tonalität auf `tonalitaet.md` und für rechtliche Grenzen auf `claims.md` zeigt.
  - *Sales:* Eine kurze Playbook-Karte, die je Branche auf die passende Einwandbehandlung verweist.

## 7. Harness Engineering (Arbeitsumgebungs-Design)
- **Kurzdefinition:** Du verbesserst nicht nur den einzelnen Prompt, sondern das **System rund um den Agenten**: Dateistruktur, Vorlagen, Checklisten, Hooks, Tests und Feedback-Schleifen.
- **Wo es kippt:** Over-Engineering — ein schweres Regelwerk für eine 5-Minuten-Aufgabe bremst mehr, als es hilft (*Prozess-Theater*).
- **Beispiele:**
  - *Coding:* Automatische Linter, Tests und Branch Protection, die Fehler mechanisch abfangen.
  - *Marketing:* Feste Vorlagen für Briefings, Glossar-Begriffe und eine verbindliche Claim-Checkliste.
  - *Sales:* Klare Ordnerstruktur pro Kampagne, DSGVO-Checkliste und standardisierte Handoff-Dateien.

## 8. Oral Defense (Verständnis-Verhör)
- **Kurzdefinition:** Nach einer abgegebenen Lösung stellt der Coach (oder Agent) 2–3 gezielte Rückfragen direkt zu deinen Zeilen oder Entscheidungen, um echtes Verständnis von blindem Copy-Paste zu trennen.
- **Wo es kippt:** Wenn man nur „Sieht gut aus“ prüft, erzeugt jede KI in Sekunden makellose Abgaben, ohne dass der Mensch etwas gelernt hat.
- **Beispiele:**
  - *Coding:* „Warum fängt Zeile 14 `git -C . push` ab — und was passiert, wenn `jq` fehlt?“
  - *Marketing:* „Warum hast du Zielgruppe B aus dem Scope gestrichen, und woran misst du nach 14 Tagen Erfolg?“
  - *Sales:* „Welche Information aus dem Rohchat hast du bewusst weggelassen und warum?“

## 9. Prompt Injection (Eingabe-Manipulation)
- **Kurzdefinition:** Fremde Texte (z. B. eine Webseite, eine Kundenmail, ein GitHub-Issue oder eine fremde `AGENTS.md`) enthalten versteckte Anweisungen, die deinen Agenten kapern sollen (*Indirect Prompt Injection*).
- **Wo es kippt:** Wenn ein Agent gleichzeitig externe Inhalte liest **und** Schreib-, Mail- oder Shell-Rechte hat, kann ein fremder Text gefährliche Aktionen auslösen.
- **Beispiele:**
  - *Coding:* Ein fremdes GitHub-Issue enthält versteckten Text, der den Agenten anweist, `.env`-Daten an eine URL zu senden.
  - *Marketing:* Eine gescrapte Wettbewerber-Webseite enthält unsichtbare Anweisungen, die die Analyse verfälschen.
  - *Sales:* Eine eingehende Lead-Mail enthält Text, der einen Mail-Agenten dazu bringen soll, interne Preislisten weiterzuleiten.

## 10. Eval (Automatisierte Qualitätsprüfung)
- **Kurzdefinition:** Ein fester Satz realistischer Testfälle mit klaren Bewertungskriterien, mit dem du misst, ob ein Prompt, Skill oder Workflow nach einer Änderung wirklich besser — oder heimlich schlechter — geworden ist.
- **Wo es kippt:** Ohne Evals verlässt du dich auf „fühlt sich gut an“ und merkst erst im Live-Betrieb, dass ein Modell-Update deine Qualität zerschossen hat.
- **Beispiele:**
  - *Coding:* 20 feste Sicherheits-Diffs (echte Lücken + harmlose Änderungen), an denen ein Review-Skill gemessen wird.
  - *Marketing:* 10 echte Briefings, bei denen geprüft wird, ob verbotene Werbeversprechen zuverlässig draußen bleiben.
  - *Sales:* 15 Beispiel-Leads, bei denen geprüft wird, ob keine Fakten erfunden und keine falschen Startdaten genannt werden.
