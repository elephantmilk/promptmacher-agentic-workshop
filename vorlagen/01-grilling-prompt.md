# Vorlage 01: Grilling-Prompt (mit Anti-Frage-Müdigkeits-Regel)

Nutze diese Vorlage, **bevor** dein Agent Text, Code oder Konzepte produziert. Sie zwingt den Agenten, stille Annahmen und Lücken aufzudecken — ohne dich totzufragen.

---

## Copy-Paste-Prompt

```text
Ich möchte folgendes Vorhaben umsetzen:
[HIER DEIN VAGES BRIEFING / DEINE IDEE EINFÜGEN]

Bevor du irgendetwas erstellst, grille mein Briefing nach diesen Regeln:
1. Stelle mir gezielte Rückfragen zu Lücken, Widersprüchen, Zielgruppe, Erfolgskriterien und No-Gos.
2. Maximal 3–5 Fragen pro Runde. Keine Mehrfachfragen in einem Satz.
3. ANTI-DURCHWINK-REGEL: Formuliere Fragen NICHT so, dass ich überall einfach „ja“ tippen kann. Zeige bei offenen Weichenstellungen 2–3 echte Optionen mit ihrem jeweiligen Nachteil.
4. HIGH-STAKES-MARKER: Markiere Fragen, die irreversible Folgen haben (Kosten, Recht/DSGVO, Architektur, Außenwirkung), ausdrücklich mit [HIGH STAKES].
5. ANTI-FRAGE-MÜDIGKEIT: Nach maximal 2–3 Runden (oder sobald ~80 % Klarheit herrscht) brichst du das Interview ab, fasst alle Entscheidungen als One-Page Spec (siehe vorlagen/02-one-page-spec.md) zusammen und listest verbleibende Annahmen offen auf.

Starte jetzt mit Runde 1.
```

---

## Praxis-Check: Wann du das Grilling sofort abbrechen solltest

- Du tippst zum dritten Mal hintereinander nur „ja, passt“ → **Warnsignal!** Du liest nicht mehr wirklich mit. Lies die letzte Annahme aktiv nach oder geh in einen schnellen Prototyp.
- Die Unklarheit lässt sich im Gespräch nicht lösen (z. B. Design, Tonalität, UI-Gefühl) → Sag dem Agenten: *„Stopp, bau erst eine hässliche 2-Minuten-Skizze, dann reden wir weiter.“*
- Es geht um eine triviale 2-Minuten-Aufgabe → **Kein Grilling!** Sonst betreibst du Prozess-Theater.
