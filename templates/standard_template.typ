// Starter file: cp templates/standard_template.typ norms/DAN_1234.typ
#import "../templates/dan_template.typ": *

#show: dan.with(
  norm-id: "DAN 1234",
  ausgabe: "2026-12",
  klassifikation: "10.000 Umgangsformen, allgemein",
  titel-de: "Gegenstand – Was daran zu regeln ist",
  titel-en: "Subject – What needs regulating about it",
  kurzfassung: "Ein bis zwei Sätze. Erscheint auf Deckblatt, Webseite und in norms.json.",
  schlagworte: ("Stichwort",),
  status: "Entwurf",
  ersatz: "den bisherigen Zustand",
)

= Anwendungsbereich

Diese Norm gilt für … Sie gilt nicht für …

= Normative Verweisungen

DAN 5008-B, _Begrüßungsakt_

= Begriffe

#term[Benennung][term][Definition ohne Artikel am Anfang und ohne Punkt am Ende]

= Anforderungen

Es gelten die Werte nach @tab-values.

#data-table(
  [Kennwerte],
  columns: (1fr, auto),
  header: ([Kenngröße], [Grenzwert]),
  [Geduld], [3 min],
) <tab-values>

#formula("G ist gleich t durch n", $ G = t / n $)

#where(
  ([G], [die Geduld je Person;]),
  ([t], [die Zeit in Minuten;]),
  ([n], [die Anzahl der Personen.]),
)

= Prüfung

Die Prüfung erfolgt …

#show: annexes

= Weitere Beobachtungen

Text.
