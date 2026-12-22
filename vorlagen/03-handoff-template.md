# Vorlage 03: Handoff-Template (Verlustarme Session-Übergabe)

Nutze diese Vorlage, sobald ein Chat lang, unübersichtlich oder träge wird (*Dumb Zone*). Speichere die Übergabe als versionierte Datei im Projektordner — **nicht** flüchtig in `/tmp` — und lies sie **immer selbst gegen**, bevor du den nächsten Agenten startest.

---

## Handoff: [Thema / Arbeitspaket]

- **Datum:** [YYYY-MM-DD]
- **Ziel der nächsten Session:** [1 klarer Satz: Was soll der neue Agent als Erstes tun?]

### 1. Gesicherter Stand (Was ist fertig & verifiziert?)
- ...
- ...

### 2. Relevante Dateien & Kontext-Zeiger
*Nur Pfade/Links, die der neue Agent wirklich öffnen soll:*
- `pfad/zur/datei-a` — [kurz: was steht drin]
- `pfad/zur/datei-b` — [kurz: was steht drin]

### 3. Verworfene Sackgassen & Gründe (PFLICHTFELD!)
*Schützt vor stiller Verlustkompression: Warum wurden Ansätze verworfen, damit der neue Agent sie nicht wiederholt?*
- **Verworfen:** [Ansatz A] — **Grund:** [z. B. rechtlich unzulässig / zu teuer / technisch gescheitert wegen X]
- **Verworfen:** [Ansatz B] — **Grund:** [...]

### 4. Verbindliche Entscheidungen & Nebenbedingungen
- ...

### 5. Offene Punkte & nächster konkreter Schritt
1. [Konkreter Schritt 1]
2. [Konkreter Schritt 2]

### 6. Redaction- & Sicherheits-Check (vor Übergabe abhaken!)
- [ ] Keine API-Keys, Passwörter, Tokens oder Zugangsdaten im Text
- [ ] Keine echten, ungeschwärzten Kundendaten / personenbezogene Daten (PII)
- [ ] Personenbezug auf das Nötigste reduziert (Platzhalter statt Namen), keine Art.-9-Daten (Gesundheit, Religion …)
- [ ] Ablageort mit Löschfrist (Handoff mit Personenbezug wird nach Projektende gelöscht, siehe `DSGVO-LEITFADEN.md`)
- [ ] Alle Zahlen und Fakten gegen die Originalquelle geprüft (nichts dazuerfunden)
- [ ] Ich habe diese Übergabe selbst gelesen und freigegeben
