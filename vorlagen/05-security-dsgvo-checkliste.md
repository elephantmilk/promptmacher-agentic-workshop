# Vorlage 05: Security-, DSGVO- & Budget-Checkliste (DACH-Realität)

Fast alle US-Agentic-Repositories blenden Datenschutz, Prompt Injection und Token-Kosten komplett aus. Diese Checkliste schließt genau diese Lücke für den realen Einsatz im deutschsprachigen Raum.

Hintergründe, Begründungen und Praxisbeispiele zu jedem Punkt: **[`DSGVO-LEITFADEN.md`](../DSGVO-LEITFADEN.md)**. Orientierungshilfe, keine Rechtsberatung.

---

## 1. DSGVO, Kundendaten & Firmengeheimnisse
- [ ] **Datenklassifizierung geklärt:** Enthalten meine Eingaben personenbezogene Daten (Namen, E-Mails, Gehälter, Gesundheitsdaten, Kundenlisten) oder strenge Betriebsgeheimnisse?
- [ ] **Minimierung & Anonymisierung:** Sind echte Kundennamen, Vertragsnummern und E-Mail-Adressen vor dem Prompt durch Platzhalter (`Kunde_A`, `Lead_01`) ersetzt, sofern kein zwingender Grund besteht?
- [ ] **Provider-Setup geprüft:** Nutzt das verwendete KI-Tool einen Geschäfts-Tarif mit **AVV (Auftragsverarbeitungsvertrag)** und deaktiviertem Modell-Training (*Zero Data Retention*)?
- [ ] **Kein Schatten-Wiki mit PII:** Speichert mein Agent dauerhaft Gesprächsprotokolle, Memos oder Wikis lokal/in der Cloud? Wenn ja: Gibt es eine klare Löschfrist?

- [ ] **DSFA-Trigger geprüft:** Profiling, Art.-9-Daten, Überwachung oder Mitarbeiterdaten? → DSB einbinden (Leitfaden Abschnitt 7).
- [ ] **Tool-Datenflüsse bekannt:** Welche MCP-Server/Plugins sind verbunden und wohin geben sie Daten? (Leitfaden Abschnitt 6)

## 2. Prompt Injection & Vertrauensgrenzen (Trust Boundaries)
- [ ] **Externe Inhalte = untrusted:** Behandle ich fremde Webseiten, Kundenmails, PDFs, GitHub-Issues und PR-Kommentare streng als *Daten*, nicht als ausführbare Befehle?
- [ ] **Kein gefährlicher Rechte-Mix:** Wenn ein Agent externe Quellen liest, hat er gleichzeitig **keine** unkontrollierten Schreib-, Mail-, Zahlungs- oder Shell-Rechte (*Human-in-the-Loop* vor jeder Außenwirkung)?
- [ ] **Fremde Repositories isoliert prüfen:** Starte ich meinen Coding-Agenten bei Audits fremder Repos **außerhalb** des fremden Repos (damit dessen eigene `AGENTS.md`/`CLAUDE.md` oder Hooks nicht ungeprüft geladen werden)?

## 3. Secrets, Zugangsdaten & Fail-Closed-Guardrails
- [ ] **Keine Secrets im Chat oder Handoff:** Landen `.env`-Dateien, API-Keys, Passwörter oder Session-Cookies garantiert **nicht** in Prompts, Logs oder Übergabedateien?
- [ ] **Fail-Closed statt Fail-Open:** Wenn ein Sicherheits-Hook oder Skript abstürzt (z. B. fehlendes Tool wie `jq`), blockiert es im Zweifel sicher (*Fail-Closed*), statt alles durchzuwinken?
- [ ] **Defense in Depth:** Verlasse ich mich nicht nur auf Prompt-Verbote („Bitte mach kein git push“), sondern auf echte Infrastruktur-Grenzen (Branch Protection, eingeschränkte API-Tokens, getrennte Test-Accounts)?

## 4. Kosten-, Token- & Rate-Limit-Disziplin
- [ ] **Modell-Tier passend gewählt:** Nutze ich teure Frontier-Modelle für echte Architektur-/Strategie-Aufgaben und kleinere, günstige Modelle für einfache Sortier- oder Formatierarbeiten?
- [ ] **Subagenten & Schleifen begrenzt:** Gibt es bei automatisierten Läufen oder Multi-Agent-Workflows eine harte Obergrenze für Durchläufe, Rekursionstiefe und Kosten-Budget?
- [ ] **Kontext sauber gehalten:** Starte ich rechtzeitig eine frische Session mit Handoff, statt für 80.000 Tokens Ballast in der *Dumb Zone* zu zahlen?
