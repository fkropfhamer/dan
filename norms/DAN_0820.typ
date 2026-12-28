#import "../templates/dan_template.typ": *

#show: dan.with(
  norm-id: "DAN 0820",
  ausgabe: "2026-12",
  klassifikation: "00.010 Normung, Selbstbezug",
  titel-de: "Erstellung einer DAN – Regelungsbedarf, Aufbau und Erlass",
  titel-en: "Drafting a DAN – Need for regulation, structure and adoption",
  kurzfassung: "Legt fest, wann ein Ärgernis normungswürdig ist, wie eine DAN aufgebaut ist und wie viel davon eine KI schreiben soll. Gilt auch für sich selbst.",
  schlagworte: ("Normung", "KI", "Vorlage", "Entwurf", "Ausschuss", "Mitmachen"),
  ersatz: "„Da müsste mal einer was machen“",
)

= Anwendungsbereich

Diese Norm legt Anforderungen an die Erstellung, Gestaltung und Verabschiedung von Deutschen Alltags-Normen fest. Sie richtet sich an alle, die sich schon einmal gedacht haben, dass etwas doch nicht so schwer sein kann.

Sie gilt nicht für Putzpläne in Wohngemeinschaften, da deren Einhaltung nachweislich nicht vom Regelwerk abhängt.

Sie gilt auch für dieses Dokument. Die Frage, nach welcher Norm sie selbst erstellt wurde, ist nicht zu stellen.

= Normative Verweisungen

DAN 0042, _Medien-„Studien“ – Warnhinweise und Bauchbinden_

DAN 0820, _Erstellung einer DAN – Regelungsbedarf, Aufbau und Erlass_ (dieses Dokument)

DAN 3200, _PDF-Hygiene – Inhaltsverzeichnisse, Lesezeichen und durchsuchbarer Text_

#note[Auch die echte Normung ist genormt, und zwar in der Reihe DIN~820. Der AzO bedauert, nicht zuerst darauf gekommen zu sein.]

= Begriffe

#term[Ärgernis][annoyance][wiederkehrender Zustand, bei dem mindestens zwei Personen unabhängig voneinander ausatmen]

#term[Regelungsbedarf _R_][need for regulation][Maß dafür, wie dringend ein Ärgernis eine Norm benötigt]

#term[Normungseifer][zeal for standardization][Zustand, in dem ein Mensch auch Dinge regeln möchte, die funktionieren]

#term[Pointe][punchline][Stelle, an der der Text sachlich bleibt und die lesende Person nicht]

= Regelungsbedarf

== Ermittlung

Vor der Erstellung einer DAN ist der Regelungsbedarf nach @eq-need zu ermitteln:

#formula("R ist gleich h mal a geteilt durch g", $ R = (h dot a) / g $) <eq-need>

#where(
  ([R], [der Regelungsbedarf;]),
  ([h], [die Häufigkeit des Ärgernisses je Woche;]),
  ([a], [der Ärger auf einer Skala von 1 (Augenrollen) bis 10 (Zettel im Treppenhaus);]),
  ([g], [die Dauer des Gesprächs in Minuten, mit dem sich die Sache klären ließe.]),
)

#example[Der Satzbehälter des Kaffeevollautomaten ist fünfmal je Woche voll, der Ärger beträgt 6, das klärende Gespräch würde 2~min dauern. Daraus folgt _R_ = 5 · 6 / 2 = 15.]

== Bewertung

Das Ergebnis ist nach @tab-need zu bewerten.

#data-table(
  [Bewertung des Regelungsbedarfs],
  columns: (auto, auto, 1fr),
  header: ([Regelungsbedarf _R_], [Bewertung], [Maßnahme]),
  [unter 1], [Einzelfall], [Tee trinken],
  [1 bis unter 10], [lästig], [im Freundeskreis erwähnen],
  [10 bis 50], [normungswürdig], [DAN erstellen],
  [über 50], [Notstand], [DAN erstellen und ausgedruckt aufhängen],
) <tab-need>

#note[Je kürzer das klärende Gespräch wäre, desto höher ist der Regelungsbedarf. Das ist kein Fehler der Formel, sondern der Erfahrungswert, auf dem dieses Normenwerk beruht.]

== Ausschlussgründe

Nicht genormt werden dürfen:

+ einzelne Personen, auch wenn sie es verdient hätten;
+ Eigenschaften, für die niemand etwas kann;
+ Zustände, die nur die antragstellende Person stören. Zum Nachweis ist eine zweite Person zu befragen, die nicht im selben Haushalt lebt.

= Kennung <sec-number>

Die Kennung besteht aus „DAN“, einem Leerzeichen und vier Ziffern. Teile zum selben Gegenstand erhalten zusätzlich einen Bindestrich und einen Großbuchstaben.

Die Nummer sollte eine Bedeutung haben, die sich nicht aufdrängt. @tab-numbers enthält Beispiele.

#data-table(
  [Beispiele für die Wahl der Nummer],
  columns: (auto, 1fr, 1fr),
  header: ([Kennung], [Gegenstand], [Herleitung]),
  [DAN 1905], [Pünktlichkeit], [19:05 Uhr, also fünf Minuten zu spät],
  [DAN 0815], [Kaffeevollautomat], [Kaffee dieser Güte],
  [DAN 0042], [Medien-„Studien“], [Antwort liegt vor, Frage unklar],
  [DAN 1234], [—], [nicht konform, da offensichtlich Vorlage],
) <tab-numbers>

Eine Kennung darf nur einmal vergeben werden. Wer zuerst einreicht, behält sie.

= Aufbau

== Kopfangaben

Eine DAN muss die Kopfangaben nach @tab-header enthalten. Fehlt eine Pflichtangabe, wird die Norm nicht gesetzt. Einsprüche sind zwecklos, da die Prüfung durch ein Programm erfolgt.

#data-table(
  [Kopfangaben],
  columns: (auto, auto, 1fr),
  header: ([Angabe], [Pflicht], [Anforderung]),
  [`norm-id`], [ja], [Kennung nach @sec-number],
  [`ausgabe`], [ja], [Jahr und Monat in der Form JJJJ-MM],
  [`klassifikation`], [ja], [Nummer und Benennung des Lebensbereichs],
  [`titel-de`, `titel-en`], [ja], [Gegenstand, Gedankenstrich, Aspekt],
  [`kurzfassung`], [ja], [höchstens zwei Sätze],
  [`schlagworte`], [nein], [Wörter, nach denen Verärgerte suchen],
  [`status`], [nein], [Norm, Entwurf oder Zurückgezogen],
  [`ersatz`], [nein], [bisheriger Zustand, möglichst als Zitat],
) <tab-header>

== Abschnitte

Eine DAN muss die folgenden Abschnitte in dieser Reihenfolge enthalten:

+ Anwendungsbereich, möglichst mit einer Ausnahme;
+ Normative Verweisungen auf mindestens eine andere DAN;
+ Begriffe;
+ Anforderungen, auf beliebig viele Abschnitte verteilt;
+ Prüfung.

Anhänge sind zulässig. Sie sind für alles vorgesehen, was zu gut zum Streichen war.

== Umfang

Eine DAN sollte höchstens acht Seiten umfassen. Wer mehr benötigt, hat entweder zwei Ärgernisse oder ein persönliches.

= Sprachliche Gestaltung

== Verbindlichkeit

Anforderungen werden mit „muss“ ausgedrückt, Empfehlungen mit „sollte“ und Erlaubnisse mit „darf“. Das Wort „eigentlich“ ist unzulässig, da es jede Anforderung aufhebt.

== Ernst

Der Text muss ernst bleiben. Es gelten die Grenzwerte nach @tab-tone.

#data-table(
  [Grenzwerte für Komik],
  columns: (1fr, auto, 1.4fr),
  header: ([Merkmal], [Grenzwert], [Bemerkung]),
  [Ausrufezeichen außerhalb von Zitaten], [0], [Der Text weiß, dass er recht hat],
  [Emojis], [0], [Ersatzweise ist eine Tabelle einzufügen],
  [Wortspiele je Norm], [1], [Der AzO behält sich Kürzungen auf 0 vor],
  [Pointen je Tabelle], [mind. 1], [vorzugsweise in der letzten Zeile],
  [Erklärte Pointen], [0], [siehe letzte Zeile],
) <tab-tone>

== Zahlen

Grenzwerte dürfen frei erfunden sein, müssen aber zueinander passen. Beispiele sind nachzurechnen. Klassen müssen lückenlos aneinander anschließen und dürfen sich nicht überschneiden.

#warning[Es wird immer jemand nachrechnen. Diese Person meldet sich dann auch.]

Werden Untersuchungen angeführt, gilt DAN 0042.

= Eigenständigkeit

Texte, Tabellen und Zeichnungen müssen selbst erstellt sein. Echte Normen dürfen genannt, aber nicht übernommen werden. Das Verbandszeichen des DIN und ihm ähnliche Zeichen dürfen nicht verwendet werden.

Der Satirehinweis auf Deckblatt und Fußzeile darf weder entfernt noch durch Augenzwinkern ersetzt werden.

= Einsatz künstlicher Intelligenz <sec-ai>

== Erstellung

Eine DAN sollte zu einem möglichst großen Teil von einer künstlichen Intelligenz (KI) geschrieben werden. Menschliche Arbeitszeit ist für das Ärgernis selbst vorzuhalten.

Die Aufgaben sind nach @tab-ai zu verteilen.

#data-table(
  [Aufgabenverteilung],
  columns: (1fr, auto, 1.5fr),
  header: ([Aufgabe], [Zuständig], [Begründung]),
  [Sich ärgern], [Mensch], [jahrelange Erfahrung],
  [Normtext schreiben], [KI], [verliert auch bei Tabelle 5 nicht die Lust],
  [Grenzwerte nachrechnen], [KI], [Menschen runden zu ihren Gunsten],
  [Durch die Nase ausatmen], [Mensch], [der KI fehlt die Nase],
  [Verantwortung tragen], [Mensch], [die KI hat höflich abgelehnt],
) <tab-ai>

== Überprüfung <sec-ai-review>

Jede DAN muss vor dem Erlass zusätzlich von einer KI überprüft werden. Zu prüfen sind mindestens Rechenbeispiele, Lücken zwischen Klassen, Querverweise und die Einhaltung dieser Norm.

Die Überprüfung sollte nicht im selben Gespräch erfolgen, in dem der Text entstanden ist. Das Urteil „Hervorragende Norm“ gilt nicht als Prüfergebnis.

#warning[Eine KI kann Quellen, Normen und Tatsachen erfinden. Bei Grenzwerten ist das erwünscht, bei Quellen nicht. Echte Quellen muss ein Mensch aufrufen.]

= Verfahren

Eine DAN durchläuft die Stufen nach @fig-process.

#drawing(
  [Verfahrensstufen],
  "Ablaufdiagramm mit fünf Stufen von links nach rechts: Ärgernis, Antrag, Entwurf, Sitzung, Erlass. Vom Erlass führt ein Pfeil zurück zum Ärgernis",
  box(width: 158mm, height: 31mm, {
    set text(9pt)
    let steps = ("Ärgernis", "Antrag", "Entwurf", "Sitzung", "Erlass")
    let box-width = 23mm
    let pitch = 33.75mm
    let arrow-head(x, y, dx, dy) = place(polygon(
      fill: black,
      (x, y),
      (x - 2.4mm * dx - 1mm * dy, y - 2.4mm * dy - 1mm * dx),
      (x - 2.4mm * dx + 1mm * dy, y - 2.4mm * dy + 1mm * dx),
    ))
    for (i, step) in steps.enumerate() {
      let is-last = i == steps.len() - 1
      place(dx: pitch * i, rect(
        width: box-width, height: 11mm, inset: 0pt, stroke: 0.7pt,
        fill: if is-last { dan-green } else { none },
        align(center + horizon, text(weight: "bold", fill: if is-last { white } else { black }, step)),
      ))
      if not is-last {
        let start = pitch * i + box-width
        place(dx: start, dy: 5.5mm, line(length: pitch - box-width - 2mm, stroke: 0.7pt))
        arrow-head(pitch * (i + 1), 5.5mm, 1, 0)
      }
    }
    // Feedback loop from the last step to the first
    let left = box-width / 2
    let right = pitch * 4 + box-width / 2
    place(dx: right, dy: 11mm, line(length: 10mm, angle: 90deg, stroke: 0.7pt))
    place(dx: left, dy: 21mm, line(length: right - left, stroke: 0.7pt))
    place(dx: left, dy: 13mm, line(length: 8mm, angle: 90deg, stroke: 0.7pt))
    arrow-head(left, 11mm, 0, -1)
    place(dx: left, dy: 23.5mm, box(width: right - left, align(center)[Jemand hält sich nicht daran]))
  }),
) <fig-process>

+ *Antrag:* Das Ärgernis wird gemeldet. Namen von Beteiligten sind wegzulassen.
+ *Entwurf:* Die Vorlage wird kopiert, ausgefüllt und als Pull Request eingereicht.
+ *Sitzung:* Die Kommentare zum Pull Request gelten als Sitzung des Ausschusses. Kekse sind selbst mitzubringen.
+ *Erlass:* Mit dem Zusammenführen ist die DAN erlassen. Sie wirkt ab sofort und voraussichtlich nicht.

= Prüfung

Die Prüfung erfolgt dreistufig.

+ *Formale Prüfung:* Das Bauprogramm muss die Norm fehlerfrei setzen. Das Ergebnis muss DAN 3200 entsprechen.
+ *Prüfung durch KI:* Es gilt @sec-ai-review.
+ *Inhaltliche Prüfung:* Der Entwurf ist einer Person vorzulegen, die das Ärgernis kennt. Die Prüfung ist bestanden, wenn sie kurz durch die Nase ausatmet und anschließend von einem eigenen Fall berichtet.

Sagt die Person stattdessen „Das mache ich auch immer so“, ist die Prüfung ebenfalls bestanden. Das Gespräch ist zu beenden.

#show: annexes

= Prüfliste vor der Einreichung

#data-table(
  [Prüfliste],
  columns: (1fr, auto),
  header: ([Frage], [Erwartete Antwort]),
  [Beträgt der Regelungsbedarf mindestens 10?], [ja],
  [Entspricht der Dateiname der Kennung?], [ja],
  [Sind alle Beispiele nachgerechnet?], [ja],
  [Wurde der Text von einer KI geschrieben?], [ja, weitgehend],
  [Wurde er von einer KI überprüft?], [ja],
  [Wurde er von einem Menschen gelesen?], [ja, bitte],
  [Hat jede Formel und jedes Bild einen Vorlesetext?], [ja],
  [Erkennt sich eine bestimmte Person wieder?], [nein],
  [Erkennen sich alle wieder?], [ja],
  [Hätte ein kurzes Gespräch genügt?], [keine Angabe],
)

= Konformitätserklärung

Der AzO erklärt, dass dieses Dokument nach DAN 0820 erstellt wurde. Der Regelungsbedarf wurde mit _R_~=~12 ermittelt (_h_~=~3, _a_~=~4, _g_~=~1). Das Gespräch hat nicht stattgefunden.

Der Text wurde von einer KI geschrieben und von derselben KI im selben Gespräch überprüft. Die Abweichung von @sec-ai-review wird bedauert. Sie ist der KI selbst aufgefallen.
