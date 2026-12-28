#import "../templates/dan_template.typ": *

#show: dan.with(
  norm-id: "DAN 0042",
  ausgabe: "2026-12",
  klassifikation: "30.010 Medien, Behauptungen",
  titel-de: "Medien-„Studien“ – Warnhinweise und Bauchbinden",
  titel-en: "Media “studies” – Warning notices and lower thirds",
  kurzfassung: "Schreibt Warnhinweise und Bauchbinden für Berichte über Kleinststichproben, Eigenumfragen und Pseudowissenschaft vor und regelt den Gebrauch von „Forscher haben herausgefunden“.",
  schlagworte: ("Studie", "Stichprobe", "Bauchbinde", "Statistik", "Medien"),
  ersatz: "„Eine Studie zeigt“",
)

= Anwendungsbereich

Diese Norm gilt für Berichte in Presse, Rundfunk und sozialen Medien, die sich auf eine Studie, Umfrage, Untersuchung oder einen Bekannten mit Fachkenntnis berufen.

Sie bewertet nicht die Forschung, sondern was auf dem Weg vom Fachartikel zur Überschrift mit ihr geschieht.

= Normative Verweisungen

DAN 3200, _PDF-Hygiene – Inhaltsverzeichnisse, Lesezeichen und durchsuchbarer Text_

DAN 4208, _Podcasts – Verständlichkeit für Personen, die nicht dabei waren_

= Begriffe

#term[Studie][study][Untersuchung mit beschriebener Methode, die jemand gelesen hat]

#term[„Studie“][“study”][Pressemitteilung mit Prozentzeichen]

#term[Kleinststichprobe][minuscule sample][Stichprobe, deren Mitglieder an einem Tisch Platz fänden]

#term[Bauchbinde][lower third][Einblendung im unteren Bilddrittel, die nach dieser Norm erstmals der Aufklärung dient]

#term[Auftraggeberwunder][sponsor miracle][Übereinstimmung zwischen dem Ergebnis einer Untersuchung und dem Sortiment des Auftraggebers]

= Stichprobenklassen

== Statistische Unsicherheit

Der größte statistische Fehler einer Prozentangabe ist für einfache Zufallsstichproben nach @eq-error abzuschätzen (Vertrauensniveau 95~%):

#formula("e ist ungefähr gleich 1 geteilt durch Wurzel n", $ e approx 1 / sqrt(n) $) <eq-error>

#where(
  ([e], [die Fehlerspanne nach oben und unten, als Anteil;]),
  ([n], [die Anzahl der befragten Personen.]),
)

#note[Diese Formel gilt auch außerhalb dieses Normenwerks und darf im Ernstfall verwendet werden. Sie setzt eine Zufallsauswahl voraus; „wer gerade in der Fußgängerzone war“ ist keine.]

== Einteilung und Kennzeichnung

Berichte sind nach @tab-samples einzustufen und zu kennzeichnen.

#data-table(
  [Stichprobenklassen und Kennzeichnung],
  columns: (auto, auto, auto, 1fr),
  header: ([Klasse], [Umfang _n_], [Fehlerspanne _e_], [Pflichtkennzeichnung]),
  [S0], [1], [entfällt], [„Das ist eine Anekdote.“],
  [S1], [2 bis 29], [über ± 18 %], [„Passt in einen Linienbus.“],
  [S2], [30 bis 99], [± 18 % bis ± 10 %], [„Passt in zwei Linienbusse.“],
  [S3], [100 bis 999], [± 10 % bis ± 3 %], [Angabe von _n_ in lesbarer Größe],
  [S4], [ab 1 000], [bis ± 3 %], [Angabe von _n_ und der Auswahlmethode],
) <tab-samples>

== Prozentangaben

Unterhalb von _n_ = 100 sind Prozentangaben mit Nachkommastellen unzulässig. Unterhalb von _n_ = 10 sind Prozentangaben insgesamt unzulässig; die Personen sind stattdessen einzeln zu grüßen.

#example[Nicht konform: „33,3 % der Befragten lehnen das ab.“ Konform: „Jürgen lehnt das ab.“]

= Warnhinweise

== Pflichttexte

Liegt ein Merkmal nach @tab-warnings vor, ist der zugehörige Warnhinweis anzubringen. Treffen mehrere Merkmale zu, sind alle Warnhinweise anzubringen. Verdecken sie den Beitrag vollständig, ist auf den Beitrag zu verzichten.

#data-table(
  [Merkmale und Warnhinweise],
  columns: (auto, 1fr, 1.3fr),
  header: ([Code], [Merkmal], [Warnhinweis]),
  [W1], [Korrelation wird als Ursache dargestellt], [„Störche wurden nicht befragt.“],
  [W2], [Auftraggeberwunder], [„Bezahlt von denen, die es freut.“],
  [W3], [Untersuchung an Mäusen], [„Gilt vorerst nur für Mäuse.“],
  [W4], [Selbstauskunft], [„Die Befragten halten sich für ehrlich.“],
  [W5], [Online-Abstimmung auf der eigenen Seite], [„Es haben die geklickt, die immer klicken.“],
  [W6], [Quantenbegriffe außerhalb der Physik], [„Hier wird Ihnen etwas verkauft.“],
  [W7], [Verdopplung eines sehr kleinen Risikos], [„Von fast nichts auf immer noch fast nichts.“],
) <tab-warnings>

== Ausführung der Bauchbinde

Die Bauchbinde muss

+ mindestens so lange eingeblendet sein wie die Behauptung;
+ mindestens dieselbe Schriftgröße haben wie der Name des Moderators;
+ den Code nach @tab-warnings und den Stichprobenumfang enthalten.

@fig-lower-third zeigt eine konforme Ausführung.

#drawing(
  [Konforme Bauchbinde (Beispiel, frei erfunden)],
  "Fernsehbild mit der Schlagzeile „Studie: Schokolade macht schlau“ und einer Bauchbinde mit dem Text „n = 12. Bezahlt von denen, die es freut. Code W2“",
  box(width: 116mm, height: 65mm, stroke: 0.8pt, {
    set par(justify: false)
    place(top + left, dx: 6mm, dy: 7mm, block(width: 95mm, align(left, text(17pt, weight: "bold", hyphenate: false)[Studie: Schokolade \ macht schlau])))
    place(top + left, dx: 6mm, dy: 25mm, text(9pt)[Forscher haben herausgefunden, was wir gehofft hatten.])
    place(bottom + left, dy: -7mm, block(width: 100%, height: 17mm, fill: dan-green, inset: (x: 6mm), {
      set text(fill: white)
      grid(columns: (1fr, auto), rows: 17mm, align: horizon,
        align(left)[#text(12pt, weight: "bold")[n = 12] \ Bezahlt von denen, die es freut.],
        box(stroke: 0.8pt + white, inset: 2mm, text(12pt, weight: "bold")[W2]),
      )
    }))
  }),
) <fig-lower-third>

= Sprachliche Anforderungen

Die Wendungen nach @tab-wording sind zu ersetzen.

#data-table(
  [Unzulässige Wendungen],
  columns: (1fr, 1.3fr),
  header: ([Unzulässig], [Zu ersetzen durch]),
  [„Forscher haben herausgefunden“], [Name der Einrichtung und was sie untersucht hat],
  [„Studie beweist“], [„Studie deutet darauf hin“],
  [„Experten sind sich einig“], [Anzahl der Experten, mindestens zwei],
  [„Wissenschaftlich erwiesen“], [Fundstelle],
  [„Jeder Zweite“], [„Einer von den beiden“, sofern _n_ = 2],
  [„Was dann geschah, überraschte alle“], [was dann geschah],
) <tab-wording>

= Quellenangabe

Die Quelle ist so anzugeben, dass sie gefunden werden kann. „Internet“ ist keine Quelle, sondern ein Ort. Wird die Studie als PDF-Datei bereitgestellt, muss diese DAN 3200 entsprechen.

= Prüfung

Der Bericht ist einer Person vorzulegen, die beruflich mit Zahlen zu tun hat. Seufzt sie einmal, ist nachzubessern. Seufzt sie zweimal, ist der Bericht zurückzuziehen.

#note[Das Prüfverfahren wurde an einer Person erprobt (Klasse S0).]

#show: annexes

= Selbstauskunft des Ausschusses

Eine interne Erhebung des AzO ergab, dass diese Norm von allen Befragten für dringend erforderlich gehalten wird.

#warning[_n_ = 3. W2: Bezahlt von denen, die es freut. W4: Die Befragten halten sich für ehrlich.]
