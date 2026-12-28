---
title: Technik und Daten
description: Wie die Normblätter entstehen und wie man die Daten aus norms.json verwendet.
---

## Vom Quelltext zum PDF

Jede Norm ist eine Textdatei für das Satzsystem [Typst](https://typst.app/). Eine gemeinsame Vorlage sorgt für Deckblatt, Verzeichnis, Tabellen und Formeln. Bei jeder Änderung läuft derselbe Ablauf:

1. Die Kopfangaben jeder Norm werden ausgelesen und geprüft. Fehlt etwas, bricht der Vorgang ab.
2. Typst setzt die PDFs nach PDF/UA-1, dem Standard für barrierefreie PDF-Dateien. Jede Formel und jedes Bild braucht dafür einen Vorlesetext.
3. Aus derselben Quelle entsteht der Volltext für die Webseite.
3. Aus den Kopfangaben entsteht die Datei `norms.json`.
5. [Hugo](https://gohugo.io/) baut daraus diese Webseite.

Alle Werkzeuge sind über [Nix](https://nixos.org/) auf feste Versionen gesetzt. Der Bau läuft deshalb auf dem eigenen Rechner genauso wie auf GitHub. Die Anleitung steht im {{< repo "Repository" "" >}}.

## Die Schnittstelle norms.json

Alle Normen gibt es auch maschinenlesbar, falls die Kaffeemaschine sie einmal selbst nachschlagen soll. Die Datei <a href="../norms.json">norms.json</a> ist frei abrufbar, ohne Anmeldung und ohne Schlüssel.

Ein Eintrag sieht gekürzt so aus:

```json
{
  "norm-id": "DAN 1905",
  "ausgabe": "2026-12",
  "klassifikation": "20.010 Zeit, Einhaltung",
  "titel-de": "Pünktlichkeit – Zeitklassen, Puffer und Ausreden",
  "titel-en": "Punctuality – Time classes, buffers and excuses",
  "status": "Norm",
  "pages": 6,
  "pdf": "https://…/pdf/DAN_1905.pdf"
}
```

| Feld | Inhalt |
|---|---|
| `norm-id` | Kennung |
| `ausgabe` | Jahr und Monat, `JJJJ-MM` |
| `klassifikation` | AKS-Nummer und Benennung |
| `titel-de`, `titel-en` | Titel auf Deutsch und Englisch |
| `kurzfassung` | ein bis zwei Sätze |
| `schlagworte` | Liste von Suchbegriffen |
| `status` | `Norm`, `Entwurf` oder `Zurückgezogen` |
| `ersatz` | was bisher galt |
| `pages` | Seitenzahl des PDFs |
| `url`, `pdf`, `preview` | Adressen von Webseite, PDF und Bild des Deckblatts |

Die Einträge stehen in der Liste `standards`, ihre Anzahl in `count`. Im Terminal genügt zum Beispiel:

```sh
jq -r '.standards[] | ."norm-id" + "  " + ."titel-de"' norms.json
```
