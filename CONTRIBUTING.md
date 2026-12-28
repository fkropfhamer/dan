# Geschäftsordnung des AzO

Normen entstehen durch Pull Requests. Der Pull Request ist die Sitzung des Normungsausschusses, die Review-Kommentare sind das Protokoll.

Verbindlich ist [DAN 0820](norms/DAN_0820.typ). Das Folgende ist die Kurzfassung für Eilige.

## Eine Norm einreichen

1. Kennung wählen. Das Arbeitsprogramm steht in [`site/data/work_programme.yaml`](site/data/work_programme.yaml), freie Themen sind willkommen.
2. Vorlage kopieren. Der Dateiname entspricht der Kennung mit Unterstrich:
   ```sh
   cp templates/standard_template.typ norms/DAN_1702.typ
   ```
3. Schreiben, möglichst weitgehend mit KI, und mit `nix-shell --run make` prüfen. Danach den Text in einem neuen Gespräch von einer KI gegenlesen lassen (DAN 0820, Einsatz künstlicher Intelligenz).
4. Den Eintrag aus dem Arbeitsprogramm löschen und einen Pull Request stellen. Die fertigen PDFs hängen dort als Artefakt `standards-pdf`.

## Kopfangaben

| Angabe | Form | Pflicht |
|---|---|---|
| `norm-id` | `DAN 1234` oder `DAN 1234-B` | ja |
| `ausgabe` | `JJJJ-MM` | ja |
| `klassifikation` | AKS-Nummer und Benennung | ja |
| `titel-de`, `titel-en` | `Gegenstand – Aspekt` | ja |
| `kurzfassung` | ein bis zwei Sätze | ja |
| `schlagworte` | Liste für die Suche | nein |
| `status` | `Norm`, `Entwurf`, `Zurückgezogen` | nein |
| `ersatz` | was bisher galt | nein |

Der Alltags-Klassifikations-Schlüssel (AKS) kennt bisher die Gruppen 00 Normung, 10 Umgangsformen, 20 Zeit, 30 Medien und 40 Digitales. Neue Gruppen dürfen eröffnet werden.

## Stil

- Der Text bleibt ernst. Die Komik entsteht aus der Genauigkeit, nicht aus Ausrufezeichen.
- „muss“ ist eine Anforderung, „sollte“ eine Empfehlung, „darf“ eine Erlaubnis.
- Grenzwerte und Formeln müssen rechnerisch stimmen.
- Formelzeichen im Fließtext als `_t_#sub[L]` setzen, abgesetzte Formeln mit `#formula("Vorlesetext", $ … $)`. Ohne Vorlesetext bricht der Bau ab, weil die PDFs PDF/UA-1 erfüllen.

## Code

Normtexte sind deutsch. Alles Technische ist englisch: Kommentare, Bezeichner, Dateinamen, Fehlermeldungen. Ausgenommen sind die Kopfangaben, sie gehören zum Dokumentformat.

## Rechtliches

- Keine Texte, Tabellen oder Bilder aus echten Normen. Titel nennen und verlinken ist in Ordnung.
- Kein DIN-Verbandszeichen und nichts, was ihm ähnlich sieht.
- Der Satirehinweis auf Deckblatt, Fußzeile und Webseite bleibt stehen.
- Keine realen Privatpersonen.
- Beiträge stehen unter der [MIT-Lizenz](LICENSE), Normtexte eingeschlossen.

## Commit-Nachrichten

Form: `<Vorgang>(<Kennung>): <Sachverhalt>`

| Vorgang | Bedeutung |
|---|---|
| `Erlass` | neue Norm |
| `Änderung` | inhaltliche Änderung |
| `Berichtigung` | Fehlerkorrektur |
| `Zurückziehung` | Norm entfällt |
| `Verwaltung` | Vorlage, Bau, Webseite |

```
Erlass(DAN 1702): Ablage des Warentrennstabs geregelt
Berichtigung(DAN 5008-B): Greifkraft von kN auf N korrigiert
Verwaltung: Zuständigkeiten im Makefile neu geordnet
```
