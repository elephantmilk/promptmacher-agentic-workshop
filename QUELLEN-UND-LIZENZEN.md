# Quellen, Kuration & Lizenzen

Dieses Begleit-Repository ist Teil des **Promptmacher Agentic-Workshops** (kuratiert von Tobias Henze / Promptmacher für die Lernpfade auf **tutoreon**).

## Transparenz-Grundsatz

Wir geben **nicht** vor, die hier vermittelten Agentic-Methoden erfunden zu haben. Gute Praxis im KI-gestützten Arbeiten entsteht aus offener Community-Erfahrung. Unsere Leistung als Promptmacher besteht darin, diese Ansätze aus mehreren starken Open-Source-Quellen:

1. **kritisch zu prüfen** (inklusive realer Schwachstellen, Bypass-Bugs und Over-Engineering),
2. **werkzeugunabhängig** aufzubereiten (ohne Claude-Code- oder Entwickler-Lock-in),
3. auf **Agentic Coding, Agentic Marketing und Agentic Sales** zu übertragen,
4. um fehlende **DACH-Realitäten** (DSGVO, Prompt Injection, Token-Budgets, Oral Defense) zu ergänzen und
5. didaktisch für **Nicht-Entwickler und Praktiker** zugänglich zu machen.

---

## Die 5 offenen Inspirations-Repositories

| Repository | Autor / Organisation | Lizenz | Was wir daraus gelernt & adaptiert haben | Wo wir bewusst abgewichen sind |
| --- | --- | --- | --- | --- |
| [mattpocock/skills](https://github.com/mattpocock/skills) | Matt Pocock | MIT | Artefaktgetriebenes Arbeiten (`GLOSSARY.md`, Specs, ADRs), `grilling`, `handoff`, `retro` (Harness Engineering), 3-Stufen-Übungsmodell (`scaffold-exercises`), „Coverage ≠ Learning“ (`teach`) | Starkes Claude-Code-Lock-in entfernt; Anti-Frage-Müdigkeits- & Anti-Durchwink-Regel ergänzt; `git-guardrails` als kritisches Hack-Lehrstück statt „sicherer Lösung“ genutzt |
| [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) | Addy Osmani | MIT | Klare End-to-End-Phasen (`DEFINE → PLAN → BUILD → VERIFY → REVIEW → SHIP`) und echte **Eval-Fixtures** zum Messen von Skill-Qualität | Vom reinen Software-Engineering auf Marketing- und Sales-Workflows übertragen |
| [cloudflare/security-audit-skill](https://github.com/cloudflare/security-audit-skill) | Cloudflare | MIT | Sicherheits-Denken gegen Prompt Injection (u. a. Agent außerhalb fremder Repos starten), isolierte Prüfschritte und Benchmark-Ansatz (`bench/`) für echte Findings vs. False Positives | Für KMU- und DACH-Alltag auf eine pragmatische Checkliste + Intermediate-Übung verdichtet |
| [obsidianmd/obsidian-skills](https://github.com/obsidianmd/obsidian-skills) *(ehemals `kepano/obsidian-skills`)* | Obsidian / Steph Ango (kepano) | MIT | Offene, tool-übergreifende Agent-Skills-Struktur (`agentskills.io`) und Praxisbeweis, dass Agentic Workflows weit über Code hinaus für Wissensarbeit funktionieren | Keine Pflicht zu Obsidian; alle Dateien hier sind pures, universelles Markdown |
| [google/elephant-goldfish-model](https://github.com/google/elephant-goldfish-model) | Google | Apache-2.0 | Das Prinzip *„Design with an elephant. Review with a goldfish.“* — tiefer Kontext beim Entwerfen, aber frischer, unvoreingenommener Kontext beim Prüfen | Direkt in unser Handoff- und Review-Verständnis für alle drei Disziplinen eingebaut |

---

## Lizenzhinweis

- Alle oben genannten Inspirations-Repositories stehen unter offenen Lizenzen (**MIT** bzw. **Apache-2.0**). Die jeweiligen Urheberrechte und Markenrechte verbleiben vollständig bei den genannten Autoren und Organisationen.
- Die Inhalte dieses Begleit-Repositories (Texte, Übungen, DACH-Checklisten, Beispiele und didaktische Struktur) sind eigenständig für den Promptmacher Agentic-Workshop verfasst und stehen im Rahmen des Kurses zum Nachschlagen und Üben bereit.
