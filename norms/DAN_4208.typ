#import "../templates/dan_template.typ": *

#show: dan.with(
  norm-id: "DAN 4208",
  ausgabe: "2026-12",
  klassifikation: "30.040 Medien, rein akustisch",
  titel-de: "Podcasts – Verständlichkeit für Personen, die nicht dabei waren",
  titel-en: "Podcasts – Intelligibility for persons who were not present",
  kurzfassung: "Verbietet optische Verweise ohne Beschreibung, kryptische Andeutungen und Insiderwitze der Hosts und begrenzt die Dauer des Vorgeplänkels.",
  schlagworte: ("Podcast", "Audio", "Insider", "Shownotes"),
  ersatz: "„Müsst ihr euch einfach vorstellen“",
)

= Anwendungsbereich

Diese Norm legt Anforderungen an gesprochene Beiträge fest, die ohne Bild verbreitet werden. Sie gilt für alle Podcasts, insbesondere solche, in denen zwei befreundete Männer sich unterhalten.

Sie gilt auch für Podcasts mit zusätzlicher Videofassung. Die Existenz eines Videos entbindet nicht von der Pflicht, an die Person mit den Händen im Spülwasser zu denken.

= Normative Verweisungen

DAN 0042, _Medien-„Studien“ – Warnhinweise und Bauchbinden_

DAN 1905, _Pünktlichkeit – Zeitklassen, Puffer und Ausreden_

= Begriffe

#term[optische Referenz][visual reference][Äußerung, deren Inhalt nur durch Hinsehen zugänglich ist]

#term[Deskription][description][Beschreibung des Gesehenen in Worten, die auch jemand versteht, der gerade Auto fährt]

#term[kryptische Andeutung][cryptic allusion][Hinweis auf einen Sachverhalt, verbunden mit der Mitteilung, dass man darüber nicht sprechen könne]

#term[Host-Insider][in-joke][Witz, dessen Voraussetzung in einer früheren Folge, einem gemeinsamen Urlaub oder einem gelöschten Chatverlauf liegt]

#term[Vorgeplänkel][preamble][Zeit zwischen dem Beginn der Aufnahme und dem Beginn des Themas]

= Anforderungen

== Optische Referenzen

Auf jede optische Referenz muss innerhalb von 5~s eine Deskription folgen. @tab-visual enthält Beispiele.

#data-table(
  [Optische Referenzen und ihre Behebung],
  columns: (1fr, 1.4fr),
  header: ([Nicht konform], [Konform]),
  [„Guck dir das mal an!“ (Lachen, 14 s)], [„Auf dem Foto trägt ein Dackel eine Warnweste.“],
  [„Ungefähr so groß.“], [„Ungefähr so groß wie ein Toaster.“],
  [„Und dann macht der so.“], [„Und dann zuckt er mit den Schultern.“],
  [„Für alle, die uns nur hören: Pech.“], [keine konforme Fassung bekannt],
) <tab-visual>

== Kryptische Andeutungen

Andeutungen müssen entweder aufgelöst oder unterlassen werden. Unzulässig sind insbesondere:

+ „Da darf ich jetzt nicht drüber reden“, sofern das Thema selbst aufgebracht wurde;
+ „Du weißt, wen ich meine“, sofern nur eine Person es weiß;
+ „Da kommt bald was Großes“, sofern es sich um Tassen handelt;
+ „Das erzähl ich dir nachher“, bei laufender Aufnahme.

== Host-Insider

Der Anteil unerklärter Host-Insider ist nach @eq-insider zu ermitteln.

#formula("Q ist gleich t I geteilt durch t ges mal 100 Prozent", $ Q = t_"I" / t_"ges" dot 100 % $) <eq-insider>

#where(
  ([Q], [die Insiderquote in Prozent;]),
  ([t#sub[I]], [die Dauer unerklärter Host-Insider einschließlich des Lachens darüber;]),
  ([t#sub[ges]], [die Gesamtdauer der Folge.]),
)

Die Insiderquote darf 3~% nicht überschreiten. In den ersten 10~min einer Folge muss sie 0~% betragen.

#note[Eine Folge von 60~min enthält damit höchstens 1~min 48~s Insider. Erfahrungsgemäß ist dieser Wert vor der Begrüßung erreicht.]

== Vorgeplänkel

Für das Vorgeplänkel gelten die Grenzwerte nach @tab-preamble.

#data-table(
  [Höchstdauer des Vorgeplänkels],
  columns: (1fr, auto, 1.5fr),
  header: ([Dauer der Folge], [Höchstdauer], [Zulässige Inhalte]),
  [bis 30 min], [60 s], [Begrüßung, Thema],
  [über 30 min bis 90 min], [120 s], [zusätzlich: Wetter],
  [über 90 min], [180 s], [zusätzlich: Wochenende, ein Host],
) <tab-preamble>

Das Thema „Wie wir auf den Namen des Podcasts gekommen sind“ ist je Podcast einmal zulässig.

== Werbung

Der Übergang zur Werbung muss als solcher erkennbar sein. Persönliche Schicksale dürfen nicht unmittelbar in Rabattcodes überführt werden. Zwischen einer emotionalen Aussage und dem Wort „Apropos“ sind mindestens 10~s Abstand einzuhalten.

== Schallereignisse

Kauen, Schlürfen, das Abstellen von Tassen und das Klicken von Kugelschreibern sind auf das betriebsnotwendige Maß zu beschränken. Bei Aufnahmen „heute mal von unterwegs“ muss der Wert der Aussage den Wert des Straßenlärms überwiegen.

= Shownotes

Der Satz „Packen wir euch in die Shownotes“ begründet eine Pflicht. Der Inhalt muss

+ vorhanden sein;
+ auf das Genannte verweisen und nicht auf die eigene Startseite;
+ spätestens beim Erscheinen der nächsten Folge nicht mehr „folgt“ lauten.

Werden Untersuchungen erwähnt („Es gibt da so eine Studie“), gilt zusätzlich DAN 0042.

= Prüfung

Die Prüfung erfolgt durch eine Person, die keinen der Hosts kennt, die vorherige Folge nicht gehört hat und währenddessen Zwiebeln schneidet. Sie muss nach der Folge in zwei Sätzen wiedergeben können, worum es ging.

#warning[Der Einsatz von Stammhörern als Prüfpersonen ist unzulässig. Sie lachen bereits bei der Titelmusik.]

#show: annexes

= Musterdialog

#data-table(
  [Musterdialog vor und nach Anwendung dieser Norm],
  columns: (auto, 1fr, 1fr),
  header: ([Person], [Vorher], [Nachher]),
  [Host 1], [„Boah, dein Pulli heute wieder.“], [„Du trägst einen Pulli mit einem Hirsch darauf.“],
  [Host 2], [„Stichwort Bielefeld!“], [„Den habe ich 2019 in Bielefeld gekauft.“],
  [Host 1], [(lacht 22 s)], [„Verstehe. Kommen wir zum Thema.“],
  [Host 2], [„Nee, das können wir hier nicht erzählen.“], [„Das Thema ist Wärmepumpen.“],
)

Der rechte Dialog ist nachweislich kürzer. Ob er besser ist, liegt außerhalb des Anwendungsbereichs.
