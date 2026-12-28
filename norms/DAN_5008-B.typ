#import "../templates/dan_template.typ": *

#show: dan.with(
  norm-id: "DAN 5008-B",
  ausgabe: "2026-12",
  klassifikation: "10.020 Umgangsformen, Eröffnung",
  titel-de: "Begrüßungsakt – Anforderungen an Handschlag, Grußlatenz und Tageszeitformeln",
  titel-en: "Act of greeting – Requirements for handshake, greeting latency and time-of-day formulae",
  kurzfassung: "Legt Kraft, Frequenz und Amplitude des Handschlags fest, begrenzt die Grußlatenz im Flurbetrieb und bestimmt das zulässige Zeitfenster für „Mahlzeit“.",
  schlagworte: ("Begrüßung", "Handschlag", "Mahlzeit", "Flur"),
  ersatz: "Zuwinken auf Verdacht",
)

= Anwendungsbereich

Diese Norm legt Anforderungen an die Einleitung zwischenmenschlicher Vorgänge fest. Sie gilt für Büros, Treppenhäuser, Flure, Wartezimmer und Familienfeiern bis einschließlich 40~Personen.

Sie gilt nicht für

- Umarmungen, da die Seitenwahl (links/rechts) international noch nicht abgestimmt ist,
- Begegnungen auf dem Weg zur Toilette, bei denen beiderseitiges Nichtgrüßen als erbrachte Leistung gilt,
- Personen, die bereits Kopfhörer eingesetzt haben und dies durch Zeigen auf das Ohr nachweisen.

= Normative Verweisungen

Die folgenden Dokumente werden im Text so in Bezug genommen, dass ihre Kenntnis vorausgesetzt und ihre Lektüre vermutet wird:

DAN 1905, _Pünktlichkeit – Zeitklassen, Puffer und Ausreden_

DAN 5008-V, _Verabschiedung – Flur-Standzeit und Abgang_ (in Vorbereitung)

= Begriffe

#term[Begrüßungsakt][act of greeting][Vorgang, durch den zwei Personen gegenseitig anerkennen, dass der jeweils andere ebenfalls da ist]

#term[Grußlatenz _t_#sub[L]][greeting latency][Zeit zwischen dem Ende des Grußes und dem Beginn des Gegengrußes]

#term[Fischhand][dead fish][Handschlag mit einer Greifkraft unterhalb der Nachweisgrenze]

#term[Fernsichtung][premature sighting][Erkennen der Gegenperson in einem Abstand, der zum Grüßen zu groß und zum Ignorieren zu klein ist]

#note[Die Fernsichtung tritt bevorzugt in geraden Fluren ab 15~m Länge auf. Während der Annäherung darf ersatzweise das Mobiltelefon betrachtet werden.]

= Anforderungen an den Handschlag

== Kennwerte

Der Handschlag muss den Kennwerten nach @tab-handshake entsprechen. Die Werte gelten für trockene Hände bei Raumtemperatur.

#data-table(
  [Kennwerte des Handschlags],
  columns: (1.5fr, auto, auto, auto, 1.7fr),
  header: ([Kenngröße], [min.], [Nennwert], [max.], [Bei Überschreitung]),
  [Greifkraft _F_], [20 N], [35 N], [60 N], [gilt als Bewerbungsgespräch],
  [Frequenz _f_], [1,0 Hz], [1,5 Hz], [2,0 Hz], [gilt als Pumpen],
  [Amplitude _A_], [20 mm], [40 mm], [70 mm], [gilt als Vereidigung],
  [Anzahl der Hübe _n_], [2], [3], [4], [gilt als Pressetermin],
) <tab-handshake>

Die Dauer des Handschlags ergibt sich nach @eq-duration:

#formula("t H ist gleich n geteilt durch f", $ t_"H" = n / f $) <eq-duration>

#where(
  ([t#sub[H]], [die Dauer des Handschlags in Sekunden;]),
  ([n], [die Anzahl der Hübe;]),
  ([f], [die Frequenz in Hertz.]),
)

#example[Mit den Nennwerten nach @tab-handshake ergibt sich _t_#sub[H] = 3 / 1,5 Hz = 2 s. Ab 4~s ist eine Begründung anzugeben.]

== Schwingungsverlauf

Der Handschlag ist gedämpft auszuführen und muss von selbst zur Ruhe kommen (siehe @fig-strokes). Ein einseitiges Weiterschütteln nach dem letzten Hub ist unzulässig.

#let wave(width, height) = {
  let points = range(0, 101).map(i => {
    let t = i / 100
    (width * t, height * (0.5 - 0.46 * calc.exp(-1.1 * t) * calc.sin(t * 3 * 360deg)))
  })
  curve(
    stroke: 1.3pt + dan-green,
    curve.move(points.first()),
    ..points.slice(1).map(p => curve.line(p)),
  )
}

#drawing(
  [Nennverlauf eines Handschlags mit drei Hüben],
  "Diagramm: gedämpfte Schwingung der Hand über zwei Sekunden, drei Hübe mit abnehmender Amplitude",
  box(width: 120mm, height: 46mm, {
    set text(8.5pt)
    let x0 = 14mm
    let plot-width = 96mm
    let plot-height = 38mm
    place(dx: x0, line(length: plot-height, angle: 90deg, stroke: 0.6pt))
    place(dx: x0, dy: plot-height / 2, line(length: plot-width + 6mm, stroke: 0.6pt))
    for i in (1, 2, 3) {
      place(dx: x0 + plot-width * i / 3, dy: 0mm, line(length: plot-height, angle: 90deg, stroke: (thickness: 0.4pt, dash: "dash-dotted")))
      place(dx: x0 + plot-width * (i - 1) / 3, dy: plot-height + 1.5mm, box(width: plot-width / 3, align(center)[#i. Hub]))
    }
    place(dx: x0, wave(plot-width, plot-height))
    place(dx: 0mm, dy: 0mm, [Auslen-\ kung])
    place(dx: x0 + plot-width + 3mm, dy: plot-height / 2 + 1.5mm, [_t_])
  }),
) <fig-strokes>

== Unzulässige Ausführungen

Unzulässig sind:

+ die Fischhand;
+ das Vorziehen der Gegenperson in den eigenen Nahbereich;
+ die Überlagerung mit der zweiten Hand, ausgenommen Beileid und Lokalpolitik;
+ die Paarung ungleicher Grußsysteme (Faust auf offene Hand). Kommt sie dennoch zustande, gilt „Papier schlägt Stein“, und der Vorgang ist abzuschließen.

== Gruppen

In einer Gruppe von _N_ Personen beträgt die Anzahl erforderlicher Handschläge

#formula("Z ist gleich N mal N minus 1, geteilt durch 2", $ Z = (N (N - 1)) / 2 $) <eq-group>

Ab _N_ = 8, entsprechend 28 Handschlägen, darf auf den Tisch geklopft werden. Das Überkreuzen zweier Handschläge ist zu vermeiden; tritt es ein, ist von allen Beteiligten einmal „Oh, übers Kreuz!“ zu sagen.

= Grußlatenz

Die Grußlatenz ist nach @tab-latency zu bewerten.

#data-table(
  [Bewertung der Grußlatenz],
  columns: (auto, auto, 1fr),
  header: ([Grußlatenz _t_#sub[L]], [Bewertung], [Maßnahme]),
  [bis 0,8 s], [konform], [keine],
  [über 0,8 s bis 2 s], [bedingt konform], [Gegengruß mit erhöhter Freundlichkeit],
  [über 2 s bis 5 s], [nicht konform], [Nachruf im Flur, Kopf drehen],
  [über 5 s], [Unterlassung], [Thematisierung beim Mittagessen in Abwesenheit],
) <tab-latency>

= Tageszeitformeln

== Zeitfenster

Tageszeitformeln dürfen nur innerhalb der Zeitfenster nach @tab-phrases verwendet werden. Maßgebend ist die Uhr des Grüßenden, bei Streit die Uhr am Backofen der Teeküche, sofern gestellt.

#data-table(
  [Zulässige Tageszeitformeln],
  columns: (auto, auto, 1fr),
  header: ([Formel], [Zeitfenster], [Bemerkung]),
  [„Guten Morgen“], [05:00 bis 10:59], [ab 10:00 nur ohne Unterton],
  [„Na, auch schon da?“], [—], [zu keiner Zeit zulässig],
  [„Mahlzeit“], [11:30 bis 13:30], [siehe @sec-mahlzeit],
  [„Guten Tag“], [11:00 bis 17:59], [gilt unter 30-Jährigen als Beschwerde],
  [„Guten Abend“], [ab 18:00], [im Büro nur mit Überstundennachweis],
  [„Moin“], [00:00 bis 24:00], [„Moin Moin“ gilt bereits als Gespräch],
) <tab-phrases>

== „Mahlzeit“ <sec-mahlzeit>

„Mahlzeit“ ist zugleich Gruß, Gegengruß und Abschied und darf daher nicht verkettet werden. Der Gegengruß lautet „Mahlzeit“. Eine inhaltliche Auskunft über die Mahlzeit ist nicht geschuldet.

#warning[In Sanitärräumen ist „Mahlzeit“ unabhängig von der Uhrzeit unzulässig.]

== Mehrfachbegegnung am selben Tag

Bei wiederholter Begegnung ist die Grußintensität stufenweise abzusenken:

+ erste Begegnung: vollständiger Begrüßungsakt;
+ zweite Begegnung: Nicken;
+ dritte Begegnung: Anheben der Augenbrauen;
+ vierte Begegnung: „So sieht man sich wieder“, einmal je Kalendertag;
+ jede weitere Begegnung: Wechsel des Stockwerks.

= Prüfung

Die Prüfung erfolgt an drei unausgeruhten Prüfpersonen, montags zwischen 08:00 und 09:00. Der Handschlag gilt als konform, wenn alle Kennwerte nach @tab-handshake eingehalten sind und keine der Prüfpersonen sich anschließend unauffällig die Hand abwischt.

#show: annexes

= Namensverlust während des Begrüßungsakts

Wird der Name der Gegenperson nicht erinnert, stehen die Verfahren nach @tab-name zur Verfügung.

#data-table(
  [Verfahren bei Namensverlust],
  columns: (auto, 1fr, 1fr),
  header: ([Verfahren], [Durchführung], [Risiko]),
  [N1], [„Na du!“], [gering, bei Vorgesetzten hoch],
  [N2], [„Ihr kennt euch ja sicher“, dann warten], [Dritte stellen sich nicht vor],
  [N3], [Nach der Schreibweise des Namens fragen], [Antwort „Müller, ganz normal“],
  [N4], [Wahrheitsgemäße Auskunft], [bisher nicht erprobt],
) <tab-name>
