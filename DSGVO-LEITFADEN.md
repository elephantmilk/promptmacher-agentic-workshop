# DSGVO-LEITFADEN — Datenschutz-Rundumblick für Agentic Coding, Marketing & Sales

> **Wichtig:** Dieser Leitfaden ist eine praxisnahe Orientierung für den Arbeitsalltag mit KI-Agenten im DACH-Raum. Er ersetzt **keine Rechtsberatung** und nicht die Prüfung durch deine:n Datenschutzbeauftragte:n (DSB) im Einzelfall. Stand der Rechtslage: Ende 2026. Prüfe Fristen und Pflichten vor dem Live-Einsatz selbst nach.

Kurzversion zum Abhaken: `vorlagen/05-security-dsgvo-checkliste.md`. Hier steht das *Warum* und das *Wie*.

---

## 0. Die 60-Sekunden-Regel
Bevor du etwas in einen Prompt, ein Tool oder einen Agenten gibst, frag dich:
1. **Ist da eine Person erkennbar?** (direkt oder über Umwege) → personenbezogene Daten.
2. **Brauche ich die Person für die Aufgabe wirklich?** Wenn nein → anonymisieren oder Platzhalter.
3. **Wohin fließen die Daten?** (Anbieter, Land, Training, Speicherdauer, angebundene Tools)
4. **Darf ich das?** (Rechtsgrundlage, Vertrag mit dem Anbieter)

Wenn du eine der vier Fragen nicht beantworten kannst: **Stopp**, erst klären.

---

## 1. Was sind personenbezogene Daten — und was ist besonders heikel?
- **Personenbezogen (Art. 4 Nr. 1 DSGVO):** alles, was sich auf eine identifizierte oder identifizierbare Person bezieht: Name, E-Mail, Telefonnummer, IP-Adresse, Kunden-ID, Gesprächsnotiz, Stimmaufnahme, Foto, Bewegungsdaten. Auch „pseudonym“ (Kunden-ID statt Name) bleibt personenbezogen, solange jemand die Zuordnung herstellen kann.
- **Besondere Kategorien (Art. 9 DSGVO):** Gesundheit, ethnische Herkunft, politische Meinung, Religion, Gewerkschaftszugehörigkeit, genetische und biometrische Daten, Sexualleben/Orientierung. Hier gilt grundsätzlich ein Verarbeitungsverbot mit engen Ausnahmen. **In der Praxis: gehört nicht in Standard-KI-Workflows.**
- **Typische versteckte Treffer:**
  - *Coding:* Produktions-Datenbank-Dump zum Debuggen, Logs mit E-Mails und IPs, Testdaten aus echten Kundensätzen.
  - *Marketing:* Newsletter-Listen, Tracking-Daten, Kommentare/DMs echter Personen, Kundenstimmen ohne Freigabe.
  - *Sales:* CRM-Exporte, Gesprächsnotizen („Kunde ist gerade in Elternzeit / krank“ → schnell Art. 9-nah), LinkedIn-Profile, Anrufaufzeichnungen.
- **Geschäftsgeheimnisse** (Preislisten, Kalkulationen, Quellcode) sind nicht DSGVO, aber genauso schutzbedürftig (GeschGehG, Verträge, NDAs). Die gleichen Tool-Regeln gelten.

## 2. Rechtsgrundlage & Datenminimierung
- **Jede Verarbeitung braucht eine Rechtsgrundlage (Art. 6 DSGVO).** Im Agentic-Alltag meist relevant:
  - *Vertrag* (lit. b) — du verarbeitest Daten, um einen Vertrag mit der Person zu erfüllen.
  - *Berechtigtes Interesse* (lit. f) — mit dokumentierter Abwägung; trägt z. B. vieles in B2B-Recherche, aber nicht alles.
  - *Einwilligung* (lit. a) — z. B. für Newsletter; muss freiwillig, informiert und widerrufbar sein.
- **Zweckbindung:** Daten, die für Zweck A erhoben wurden (Support-Ticket), nicht einfach für Zweck B (KI-Training, Werbe-Personalisierung) nutzen.
- **Datenminimierung (Art. 5 Abs. 1 lit. c):** Nur so viel wie nötig. Für fast alle KI-Aufgaben reichen Platzhalter: `Kunde_A`, `Lead_07`, `max@example.com`.
- **Werbe-Sonderrecht beachten (UWG § 7):** Kalt-E-Mails an Personen ohne Einwilligung sind in Deutschland auch im B2B riskant; ein KI-Agent, der „automatisch Leads anschreibt“, ändert daran nichts. **Kein automatischer Versand ohne menschliche Freigabe und geprüfte Grundlage.**

## 3. Anbieter: AVV, Drittlandtransfer, ZDR — und warum Consumer-Accounts tabu sind
- **AVV (Auftragsverarbeitungsvertrag, Art. 28):** Gibst du personenbezogene Daten an einen KI-Anbieter, verarbeitet der sie in deinem Auftrag. Dafür brauchst du einen AVV / DPA. Business-/Enterprise-/API-Tarife der großen Anbieter bieten das in der Regel an; **kostenlose Consumer-Accounts typischerweise nicht.**
- **Drittlandtransfer (Art. 44 ff.):** Server oder Zugriff außerhalb der EU/des EWR (z. B. USA) brauchen eine Grundlage, etwa das EU-US Data Privacy Framework (Anbieter muss zertifiziert sein) oder Standardvertragsklauseln. Prüfe die Liste der Unterauftragsverarbeiter des Anbieters. Wo verfügbar: EU-Datenresidenz wählen.
- **Training & Speicherung:** Klären, ob Eingaben zum Modelltraining genutzt werden (bei Business-Tarifen meist standardmäßig aus, bei Consumer oft an) und wie lange Prompts/Logs gespeichert werden. **ZDR (Zero Data Retention)** gibt es bei einigen Anbietern nur auf Antrag oder für bestimmte Tarife.
- **Faustregel:**
  | Account-Typ | Personenbezogene Kundendaten? |
  |---|---|
  | Privater Free/Plus-Account | Nein |
  | Business/Team/Enterprise mit AVV, Training aus | Ja, mit Datenminimierung |
  | API mit AVV, EU-Region, ggf. ZDR | Ja, mit Datenminimierung |
  | Lokales Modell auf eigener Hardware | Ja — aber TOMs bleiben deine Pflicht |

## 4. Betroffenenrechte, Verarbeitungsverzeichnis, TOMs
- **Betroffenenrechte (Art. 15–22):** Auskunft, Berichtigung, Löschung, Widerspruch. Frag dich bei jedem Agent-Workflow: *Kann ich auf Anfrage sagen, wo die Daten dieser Person überall gelandet sind — und sie löschen?* Agent-Memories, Chat-Verläufe, Handoff-Dateien, Vektor-Datenbanken und Logs zählen mit.
- **Verarbeitungsverzeichnis (VVT, Art. 30):** Neue KI-Tools mit Personendaten gehören ins VVT (Zweck, Datenarten, Empfänger, Löschfristen, Drittland).
- **TOMs (technisch-organisatorische Maßnahmen, Art. 32):** z. B. Zugriffsrechte nach Least Privilege, getrennte Test-/Produktionsdaten, Verschlüsselung, Protokollierung, Secrets nicht in Prompts, Löschkonzept für Agent-Artefakte.
- **Automatisierte Einzelentscheidungen (Art. 22):** Lässt du einen Agenten allein über Menschen entscheiden (Bewerber aussortieren, Kredit/Rabatt ablehnen), gelten strenge Regeln. Mensch in der Schleife einbauen.

## 5. Privacy by Design im Agent-Workflow (Art. 25)
Konkrete Muster, die du ab heute nutzen kannst:
1. **Platzhalter-Prinzip:** Echte Namen vor dem Prompt ersetzen, Ergebnis lokal zurückmappen.
2. **Synthetische Testdaten:** Für Coding & Demos immer Fake-Daten (Faker-Bibliotheken, `example.com`).
3. **Öffentlich ≠ frei verwendbar:** Auch öffentlich auffindbare Daten (Impressum, LinkedIn) sind personenbezogen. Nur nutzen, was für den Zweck nötig ist, und Quelle notieren.
4. **Kurze Lebensdauer:** Handoffs, Exporte, Memories mit Personenbezug nach Projektende löschen.
5. **Redaction-Gate vor jeder Übergabe:** siehe `vorlagen/03-handoff-template.md`, Abschnitt 6.

## 6. MCP-Server, Plugins & Tool-Datenflüsse
Agenten mit Tools (MCP-Server, Browser, Mail, CRM, Drive) machen Datenflüsse unsichtbar:
- **Jedes angebundene Tool ist ein Datenempfänger.** Ein CRM-MCP gibt Kundendaten an das Modell; ein Web-Tool schickt Suchanfragen an Dritte.
- **Rechte-Mix prüfen:** Ein Agent, der fremde Inhalte liest (Mails, Webseiten) *und* senden/schreiben darf, ist ein Datenabfluss-Risiko durch Prompt Injection.
- **Inventar führen:** Welche Tools/MCP-Server sind verbunden, mit welchen Scopes, wohin gehen die Daten? Unnötige Verbindungen trennen.
- **Community-MCP-Server/Skills aus fremden Repos** vor Einsatz prüfen: Wer betreibt sie, wohin telefonieren sie?

## 7. Wann brauchst du eine DSFA? (Art. 35)
Eine Datenschutz-Folgenabschätzung ist Pflicht bei voraussichtlich hohem Risiko. Typische Trigger im KI-Kontext (vgl. DSK-Positivliste):
- systematische Bewertung/Profiling von Personen (Lead-Scoring mit Persönlichkeitsmerkmalen, Mitarbeiter-Leistungsbewertung);
- umfangreiche Verarbeitung von Art.-9-Daten;
- Überwachung (z. B. Gesprächsanalyse von Callcenter-Aufnahmen);
- neue Technologien mit Personendaten in großem Umfang;
- Kombination vieler Datenquellen zu Personenprofilen.
**Wenn ein Punkt zutrifft: DSB einbinden, bevor du baust.** Bei Mitarbeiterdaten außerdem: Betriebsrat (§ 87 Abs. 1 Nr. 6 BetrVG).

## 8. EU AI Act — Kurz-Einordnung
- Die KI-Verordnung (EU 2024/1689) gilt gestaffelt: Verbote seit Feb. 2025, KI-Kompetenzpflicht (Art. 4, „AI Literacy“) für Betreiber seit Feb. 2025, Pflichten für General-Purpose-Modelle seit Aug. 2025, Hochrisiko-Pflichten weitgehend ab Aug. 2026/2027 (der Zeitplan ist politisch in Bewegung — aktuellen Stand prüfen).
- **Für die meisten Agentic-Workflows in Coding, Marketing, Sales** bist du „Betreiber“ eines Systems mit geringem oder begrenztem Risiko. Relevant: Mitarbeitende schulen (AI Literacy), **Transparenz** bei KI-generierten Inhalten/Chatbots (Art. 50).
- **Hochrisiko** wird es z. B. bei KI für Personalauswahl, Mitarbeiterbewertung, Kreditwürdigkeit. Dann gelten deutlich strengere Pflichten.
- Der AI Act **ersetzt die DSGVO nicht** — beide gelten parallel.

## 9. Szenarien nach Disziplin (Do / Don't)
| | Don't | Do |
|---|---|---|
| **Coding** | Prod-DB-Dump in den Chat kopieren, um einen Bug zu finden | Schema + 3 synthetische Datensätze; Fehler reproduzieren ohne Echtdaten |
| **Coding** | `.env` / Logs mit Kunden-E-Mails im Agent-Kontext | Logs vorher filtern, Secrets nie im Repo/Prompt |
| **Marketing** | Newsletter-Liste hochladen „für personalisierte Betreffzeilen“ | Segmente beschreiben (Branche, Rolle), Personalisierung im eigenen System |
| **Marketing** | Kundenstimme erfinden oder ohne Freigabe nutzen | Nur freigegebene echte Zitate, KI-Bilder kennzeichnen |
| **Sales** | CRM-Export mit Notizen in Consumer-Chat | Business-Account mit AVV, nur Firmendaten + öffentliche Rolle |
| **Sales** | Agent schickt Kalt-Mails automatisch | Agent entwirft, Mensch prüft Grundlage und versendet |

## 10. Wenn doch etwas passiert ist
- Kundendaten im falschen Tool gelandet? **Nicht vertuschen.** Verlauf löschen (sofern möglich), Vorfall intern melden, DSB einbinden. Eine Datenpanne kann eine Meldepflicht an die Aufsichtsbehörde **binnen 72 Stunden** auslösen (Art. 33).
- Secret geleakt? Sofort widerrufen/rotieren — Löschen der Nachricht reicht nicht.

## Weiterführende offizielle Quellen
- DSGVO-Volltext: https://eur-lex.europa.eu/eli/reg/2016/679/oj
- EU AI Act: https://eur-lex.europa.eu/eli/reg/2024/1689/oj
- Datenschutzkonferenz (DSK), Orientierungshilfe KI und Datenschutz: https://www.datenschutzkonferenz-online.de/
