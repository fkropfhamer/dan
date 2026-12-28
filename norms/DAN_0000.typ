#import "../templates/dan_template.typ": *

#show: dan.with(
  norm-id: "DAN 0000",
  ausgabe: "2026-12",
  klassifikation: "40.010 Digitales, Zugang",
  titel-de: "Passwörter – Einheitspasswort, Komplexität und Klebezettel",
  titel-en: "Passwords – Universal password, complexity and sticky notes",
  kurzfassung: "Schreibt ein einziges Passwort für alle Konten vor, regelt dessen Aufbewahrung auf Klebezetteln und beschreibt das Anmeldeverfahren über „Passwort vergessen“.",
  schlagworte: ("Passwort", "Klebezettel", "Sonderzeichen", "Anmeldung", "IT-Sicherheit"),
  ersatz: "„Hab ich mir irgendwo aufgeschrieben“",
)

= Anwendungsbereich

Diese Norm legt Anforderungen an die Bildung, Verwendung und Aufbewahrung von Passwörtern fest. Sie beschreibt den Stand der Technik, wie er in Büros, Arztpraxen und bei Verwandten tatsächlich angetroffen wird.

Sie gilt nicht für die Geheimzahl der Bankkarte. Diese befindet sich bereits im selben Portemonnaie.

#note[Die Kennung dieser Norm wurde werkseitig voreingestellt und nie geändert.]

#warning[Die Anwendung dieser Norm führt zum Verlust von Konten. Der Verlust betrifft alle Konten gleichzeitig und ist damit einheitlich.]

= Normative Verweisungen

DAN 0820, _Erstellung einer DAN – Regelungsbedarf, Aufbau und Erlass_

DAN 3200, _PDF-Hygiene – Inhaltsverzeichnisse, Lesezeichen und durchsuchbarer Text_

= Begriffe

#term[Einheitspasswort][universal password][Passwort, das überall gilt und das alle kennen]

#term[Klebezettel][sticky note][analoger Passwortspeicher mit unbegrenzter Akkulaufzeit]

#term[Komplexitätsanforderung][complexity requirement][Regel, die erst angezeigt wird, nachdem gegen sie verstoßen wurde]

#term[Passwort-vergessen-Verfahren][password reset procedure][übliches Anmeldeverfahren]

= Einheitspasswort

== Anzahl

Für alle Konten muss dasselbe Passwort verwendet werden. Die Anzahl der zu merkenden Passwörter ergibt sich nach @eq-count:

#formula("P ist gleich K geteilt durch K", $ P = K / K $) <eq-count>

#where(
  ([P], [die Anzahl der zu merkenden Passwörter;]),
  ([K], [die Anzahl der Konten, mit _K_ ≥ 1.]),
)

#example[Bei 143 Konten ergibt sich _P_ = 143 / 143 = 1. Das Ergebnis ist von der Anzahl der Konten unabhängig, was den Rechenaufwand bei Neuanmeldungen erheblich senkt.]

== Bildung

Das Einheitspasswort ist schrittweise zu bilden, bis die Komplexitätsanforderung des jeweiligen Anbieters erfüllt ist. @tab-creation zeigt den Regelfall.

#data-table(
  [Bildung des Einheitspassworts],
  columns: (auto, auto, 1fr),
  header: ([Schritt], [Eingabe], [Rückmeldung des Anbieters]),
  [1], [`sommer`], [Mindestens ein Großbuchstabe erforderlich],
  [2], [`Sommer`], [Mindestens eine Ziffer erforderlich],
  [3], [`Sommer1`], [Mindestens ein Sonderzeichen erforderlich],
  [4], [`Sommer1!`], [Passwort sehr sicher],
  [5], [`Sommer1!` (Wiederholung)], [Die Passwörter stimmen nicht überein],
) <tab-creation>

Das Ausrufezeichen steht am Ende. Andere Sonderzeichen sind zulässig, wurden aber bisher nicht beobachtet.

== Regelmäßige Änderung

Verlangt ein Anbieter eine regelmäßige Änderung, ist die Ziffer um 1 zu erhöhen. Nach `Sommer9!` folgt `Sommer10!`. Die Jahreszeit darf beibehalten werden.

Wird das neue Passwort abgelehnt, weil es dem alten zu ähnlich ist, sind beide Passwörter aufzuschreiben, damit die Ähnlichkeit künftig geprüft werden kann.

= Aufbewahrung

== Zulässige Orte

Das Einheitspasswort muss auf einem Klebezettel aufbewahrt werden. Zulässig sind die Orte nach @tab-places; @fig-places zeigt die Einbaulage.

#data-table(
  [Aufbewahrungsorte],
  columns: (auto, auto, auto, 1.2fr),
  header: ([Ort], [Lage], [Bewertung], [Bemerkung]),
  [P1], [am Bildschirmrand], [Regelfall], [kurze Wege, auch für Besuch],
  [P2], [unter der Tastatur], [erhöhte Sicherheit], [Dort sieht niemand nach, außer allen],
  [P3], [in der obersten Schublade], [zulässig], [nur mit der Aufschrift „Passwörter“],
  [P4], [Datei `Passwörter_neu.xlsx`], [bedingt zulässig], [Desktop, oben links],
  [P5], [im Gedächtnis], [unzulässig], [keine Vertretungsregelung],
) <tab-places>

#drawing(
  [Einbaulage der Klebezettel],
  "Arbeitsplatz von vorn: Bildschirm mit Klebezettel P1 am rechten unteren Rand, darunter eine Tastatur, unter der ein Klebezettel P2 hervorschaut",
  box(width: 130mm, height: 74mm, {
    set text(9pt)
    let outline-stroke = 0.8pt + black
    let sticky(x, y, angle, content) = place(dx: x, dy: y, rotate(angle, rect(
      width: 17mm, height: 17mm, inset: 1.5mm, stroke: 0.6pt, fill: rgb("#f6e58d"),
      align(center + horizon, text(8pt, content)),
    )))
    let callout(x, y, length, label) = {
      place(dx: x, dy: y, line(length: length, stroke: 0.5pt))
      place(dx: x + length + 1.5mm, dy: y - 1.6mm, text(weight: "bold", label))
    }
    // Monitor
    place(dx: 22mm, dy: 0mm, rect(width: 72mm, height: 43mm, stroke: outline-stroke))
    place(dx: 25mm, dy: 3mm, rect(width: 66mm, height: 37mm, stroke: 0.4pt))
    place(dx: 33mm, dy: 13mm, box(width: 40mm)[Passwort:])
    place(dx: 33mm, dy: 18mm, rect(width: 34mm, height: 6mm, stroke: 0.5pt, inset: 1.5mm, align(horizon)[● ● ● ● ● ● ● ●]))
    place(dx: 53mm, dy: 43mm, rect(width: 10mm, height: 5mm, stroke: outline-stroke))
    place(dx: 44mm, dy: 48mm, rect(width: 28mm, height: 1.6mm, stroke: outline-stroke))
    sticky(82mm, 28mm, 5deg)[Sommer1!]
    callout(100mm, 36mm, 14mm)[P1]
    // Keyboard, drawn over the second note
    sticky(76mm, 55mm, -8deg)[Sommer1!]
    place(dx: 22mm, dy: 54mm, rect(width: 62mm, height: 18mm, stroke: outline-stroke, fill: white))
    for row in range(3) {
      for column in range(12) {
        place(dx: 24mm + column * 4.9mm, dy: 56mm + row * 4mm, rect(width: 4mm, height: 3.2mm, stroke: 0.4pt))
      }
    }
    place(dx: 38mm, dy: 68mm, rect(width: 28mm, height: 2.6mm, stroke: 0.4pt))
    callout(94mm, 63mm, 20mm)[P2]
  }),
) <fig-places>

== Ausführung des Klebezettels

Der Klebezettel muss

+ gelb sein;
+ in Druckbuchstaben beschriftet sein, wobei _l_, _I_ und _1_ unterscheidbar sein sollten;
+ in Videokonferenzen lesbar sein, damit bei Abwesenheit geholfen werden kann;
+ nach Ablösen durch Alterung innerhalb eines Arbeitstags mit Klebeband befestigt werden.

Durchgestrichene frühere Passwörter dürfen auf dem Klebezettel verbleiben. Sie dokumentieren die Entwicklung.

= Anmeldung

== Fehlversuche

Bei Ablehnung des Passworts ist nach @tab-attempts zu verfahren.

#data-table(
  [Verfahren bei Fehlversuchen],
  columns: (auto, 1fr, 1fr),
  header: ([Versuch], [Maßnahme], [Ergebnis]),
  [1], [Passwort eingeben], [falsch],
  [2], [dasselbe Passwort eingeben, langsamer], [falsch],
  [3], [dasselbe Passwort eingeben, mit Nachdruck], [falsch, Feststelltaste war aktiv],
  [4], [Passwort-vergessen-Verfahren einleiten], [E-Mail liegt im Spam-Ordner],
  [5], [Einheitspasswort als neues Passwort setzen], [„Darf nicht dem bisherigen Passwort entsprechen“],
) <tab-attempts>

#note[Mit Versuch 5 ist nachgewiesen, dass das Passwort von Anfang an richtig war.]

== Sicherheitsfragen

Sicherheitsfragen sind wahrheitsgemäß zu beantworten. Der Name des ersten Haustiers sollte zuvor öffentlich bekannt gemacht worden sein, vorzugsweise mit Foto.

= Weitergabe

Das Einheitspasswort darf nur an Personen weitergegeben werden, die danach fragen. Die Weitergabe muss mit dem Hinweis „Aber nicht weitersagen“ erfolgen. Damit gilt es als vertraulich.

= Prüfung

Eine Person, die den Arbeitsplatz nicht kennt, wird vor den Bildschirm gesetzt. Die Prüfung ist bestanden, wenn sie sich innerhalb von 60~s anmelden kann. Bei Ausführung nach P2 gelten 90~s, da die Tastatur anzuheben ist.
