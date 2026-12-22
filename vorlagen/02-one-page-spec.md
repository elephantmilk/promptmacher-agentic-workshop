# Vorlage 02: One-Page Spec (Coding, Marketing & Sales)

Eine gute Spec passt auf **eine Bildschirmseite**. Was nicht darauf steht, wird nicht gebaut — genau das schützt vor Ausufern und teuren Missverständnissen.

---

## Spezifikation: [Titel des Vorhabens]

- **Datum / Verantwortlich:** [YYYY-MM-DD / Name]
- **Bereich:** [ ] Coding  [ ] Marketing  [ ] Sales
- **Status:** [ ] Entwurf  [ ] Freigegeben  [ ] Umgesetzt

### 1. Ausgangslage & Schmerz (Warum machen wir das?)
*2–3 Sätze: Welches konkrete Problem lösen wir — und für wen?*
- ...

### 2. Ziel & Erfolgskriterium („Done when“)
*Woran messen wir objektiv, dass es funktioniert?*
- [ ] ...
- [ ] ...

### 3. Explizite Nicht-Ziele (Out of Scope)
*Was machen wir bewusst NICHT, um Fokus und Zeit zu schützen?*
- Nicht enthalten: ...
- Bewusst verschoben: ...

### 4. Fakten, Quellen & Grenzen (Nur real stuff)
*Welche bestehenden Dateien, Zahlen, Angebote oder rechtlichen Grenzen gelten verbindlich?*
- Erlaubte Quellen: ...
- Verbindliche Grenzen (z. B. DSGVO, verbotene Claims, Budget, technische Limits): ...

### 4a. Datenschutz-Kurzcheck (Details: `DSGVO-LEITFADEN.md`)
- [ ] Personenbezogene Daten im Spiel? Wenn ja: welche, und geht es auch mit Platzhaltern/Fake-Daten?
- [ ] Rechtsgrundlage & Zweck klar (z. B. Vertrag, berechtigtes Interesse, Einwilligung)?
- [ ] Tool/Anbieter mit AVV, Training aus, Drittland geklärt? Kein Consumer-Account für Kundendaten.
- [ ] DSFA-Trigger (Profiling, Art.-9-Daten, Mitarbeiterdaten)? → DSB einbinden.

### 5. Erster Vertical Slice (Kleinster testbarer Durchstich)
*Was ist das kleinste vorzeigbare Ergebnis, das wir zuerst prüfen?*
- ...

### 6. Offene Risiken & Annahmen
*Was wissen wir noch nicht sicher? Wer entscheidet darüber?*
- Annahme: ... (Risiko, falls falsch: ...)

---

## Ausfüll-Hilfe nach Bereich

| Abschnitt | Coding-Beispiel | Marketing-Beispiel | Sales-Beispiel |
| --- | --- | --- | --- |
| **Done when** | CSV-Import verarbeitet 1.000 Zeilen ohne Crash, 5 Unit-Tests grün | 1 Landingpage + 2 Ad-Varianten live, CTR > 2 % nach 14 Tagen | 10 personalisierte Erst-Mails aus öffentlichen Quellen, 0 erfundene Fakten |
| **Out of Scope** | Kein Excel-Export, keine Rollenverwaltung | Keine TikTok-Videos, kein bezahltes Retargeting | Kein automatischer Versand, kein CRM-Sync |
| **Grenzen** | Keine Secrets im Log, max. 10 MB Upload | Keine Heilsversprechen, keine „in Sekunden“-Claims | Kein Versand ohne Freigabe, nur öffentliche Website-Daten |
