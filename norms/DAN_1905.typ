#import "../templates/dan_template.typ": *

#show: dan.with(
  norm-id: "DAN 1905",
  ausgabe: "2026-12",
  klassifikation: "20.010 Zeit, Einhaltung",
  titel-de: "Pünktlichkeit – Zeitklassen, Puffer und Ausreden",
  titel-en: "Punctuality – Time classes, buffers and excuses",
  kurzfassung: "Teilt Ankunftszeiten in Klassen von überpünktlich bis grobe Säumnis ein, regelt den Remote-Puffer und ordnet Ausreden nach ihrer Belastbarkeit.",
  schlagworte: ("Pünktlichkeit", "Verspätung", "Ausreden", "Termine"),
  ersatz: "„so gegen acht“",
)

= Anwendungsbereich

Diese Norm gilt für alle verabredeten Zeitpunkte zwischen mindestens zwei Personen, von denen mindestens eine wartet.

Sie gilt nicht für Handwerkertermine („zwischen 7 und 16 Uhr“), Lieferfenster und den Fernverkehr. Für diese ist die Zeit nach derzeitigem Stand der Technik nicht messbar.

= Normative Verweisungen

DAN 5008-B, _Begrüßungsakt – Anforderungen an Handschlag, Grußlatenz und Tageszeitformeln_

DAN 2020, _Videokonferenz-Etikette_ (in Vorbereitung)

= Begriffe

#term[Sollzeit _t_#sub[soll]][agreed time][Zeitpunkt, auf den sich alle geeinigt haben und an den sich eine Person erinnert]

#term[Istzeit _t_#sub[ist]][actual time][Zeitpunkt, zu dem die Person mit beiden Füßen im Raum steht und die Jacke abgelegt hat]

#term[Zeitabweichung Δ#emph[t]][deviation][Differenz zwischen Istzeit und Sollzeit]

#term[akademisches Viertel][academic quarter][Zeitraum von 15 min, auf den sich ausschließlich Personen berufen, die ihr Studium vor längerer Zeit beendet haben]

= Zeitklassen

== Bestimmung der Zeitabweichung

#formula("Delta t ist gleich Istzeit minus Sollzeit", $ Delta t = t_"ist" - t_"soll" $) <eq-deviation>

Negative Werte bedeuten eine verfrühte Ankunft und sind kein Grund für Stolz.

== Einteilung

Die Zeitabweichung ist nach @tab-classes einer Zeitklasse zuzuordnen; @fig-classes zeigt die Lage der Klassen.

#data-table(
  [Zeitklassen],
  columns: (auto, auto, auto, 1fr),
  header: ([Klasse], [Zeitabweichung Δ#emph[t]], [Benennung], [Übliche Erscheinung]),
  [Z0], [unter −10 min], [überpünktlich], [Gastgebende stehen noch unter der Dusche],
  [Z1], [−10 min bis unter −2 min], [vorbildlich], [Person wartet im Auto vor dem Haus],
  [Z2], [−2 min bis 0 min], [pünktlich], [Zielzustand],
  [Z3], [über 0 min bis 5 min], [geduldet], [„Hab keinen Parkplatz gefunden“],
  [Z4], [über 5 min bis 15 min], [säumig], [Getränke sind bestellt, Blicke auch],
  [Z5], [über 15 min], [grobe Säumnis], [Es wurde ohne die Person angefangen],
) <tab-classes>

#drawing(
  [Lage der Zeitklassen bezogen auf die Sollzeit],
  "Zeitstrahl von minus 15 bis plus 20 Minuten mit den Klassen Z0 bis Z5; die Klasse Z2 direkt vor der Sollzeit ist hervorgehoben",
  box(width: 150mm, height: 27mm, {
    set text(8.5pt)
    let mm-per-min = 150mm / 35
    let x(t) = (t + 15) * mm-per-min
    let classes = ((-15, -10, "Z0"), (-10, -2, "Z1"), (-2, 0, "Z2"), (0, 5, "Z3"), (5, 15, "Z4"), (15, 20, "Z5"))
    for (from, to, name) in classes {
      let is-target = name == "Z2"
      place(dx: x(from), dy: 8mm, rect(
        width: x(to) - x(from), height: 9mm, inset: 0pt, stroke: 0.6pt,
        fill: if is-target { dan-green } else { none },
        align(center + horizon, text(fill: if is-target { white } else { black }, weight: "bold", name)),
      ))
    }
    for t in (-10, -2, 5, 15) {
      place(dx: x(t) - 7mm, dy: 18.5mm, box(width: 14mm, align(center, if t < 0 { "−" + str(-t) } else { "+" + str(t) })))
    }
    place(dx: x(0), dy: 3.5mm, line(length: 15mm, angle: 90deg, stroke: 1.2pt))
    place(dx: x(0) - 15mm, dy: 0mm, box(width: 30mm, align(center)[Sollzeit]))
    place(dx: x(20) - 40mm, dy: 23mm, box(width: 40mm, align(right)[Δ#emph[t] in Minuten]))
  }),
) <fig-classes>

== Private Einladungen

Bei Einladungen in Privatwohnungen ist die Klasse Z3 anzustreben. Die Klasse Z0 ist unzulässig; Betroffene müssen eine Runde um den Block gehen.

= Ankunftsankündigungen

== Mitteilungspflicht

Ab einer zu erwartenden Zeitabweichung von 5~min muss die wartende Person benachrichtigt werden. Die Nachricht muss vor der Sollzeit eingehen. Nachrichten nach der Sollzeit sind keine Ankündigungen, sondern Geständnisse.

== Umrechnung

Angekündigte Ankunftszeiten sind nach @eq-real-time in reale Zeiten umzurechnen:

#formula("t real ist gleich 2 mal t an plus 5 Minuten", $ t_"real" = 2 t_"an" + 5 "min" $) <eq-real-time>

#where(
  ([t#sub[real]], [die tatsächlich verbleibende Zeit in Minuten;]),
  ([t#sub[an]], [die angekündigte verbleibende Zeit in Minuten.]),
)

Für nicht bezifferte Ankündigungen gilt @tab-announcements.

#data-table(
  [Bedeutung nicht bezifferter Ankündigungen],
  columns: (1fr, 1.6fr),
  header: ([Mitteilung], [Tatsächlicher Zustand]),
  [„Bin gleich da“], [Person sucht den Schlüssel],
  [„Bin unterwegs“], [Person ist wach],
  [„Bin fast da“], [Person hat das Haus verlassen],
  [„Steh vor der Tür“], [Person steht vor einer anderen Tür],
  [„Fangt schon mal an“], [Person kommt nicht],
) <tab-announcements>

= Remote-Puffer

Bei Videokonferenzen gilt abweichend von @tab-classes ein Remote-Puffer von 2~min. Er dient ausschließlich

+ der Anmeldung, einschließlich einer unangekündigten Aktualisierung;
+ der Auswahl des richtigen Mikrofons;
+ dem Entfernen von Wäsche aus dem Bildausschnitt.

Der Remote-Puffer darf nicht mit Pufferzeiten vorangehender Termine verrechnet werden. „Ich komme gerade aus einem anderen Call“ verlängert ihn um höchstens 1~min.

#note[Zwei Termine, von denen der eine um 10:00 endet und der andere um 10:00 beginnt, sind nach dieser Norm ein Planungsfehler und keine Säumnis.]

= Ausreden

== Klassifizierung

Ausreden sind vor Gebrauch nach @tab-excuses einzustufen.

#data-table(
  [Ausreden-Klassen],
  columns: (auto, auto, 1fr, auto),
  header: ([Klasse], [Belastbarkeit], [Beispiel], [Nutzungen je Jahr]),
  [A], [unanfechtbar], [Zug, sofern mit Nennung der Zugnummer], [unbegrenzt],
  [B], [hoch], [Kind, Haustier, Wasserrohr], [4],
  [C], [mittel], [Verkehr auf täglich gefahrener Strecke], [2],
  [D], [gering], [„Mein Wecker hat nicht geklingelt“], [1],
  [E], [keine], [„Ich dachte, wir sagten halb“], [0],
) <tab-excuses>

== Kombination

Es darf höchstens eine Ausrede je Säumnis verwendet werden. Bei zwei gleichzeitigen Ausreden gilt die schwächere.

== „Viertel acht“

Angaben wie „viertel acht“ und „dreiviertel acht“ sind nur zwischen Personen aus derselben Region zulässig. In allen übrigen Fällen ist die Sollzeit in Ziffern zu vereinbaren. Regionale Missverständnisse gelten als Ausrede der Klasse~B.

= Prüfung

Die Istzeit ist mit einer Uhr zu bestimmen, die mindestens eine Minute vorgeht. Die Prüfung gilt als bestanden, wenn die geprüfte Person in fünf aufeinanderfolgenden Verabredungen die Klasse Z2 oder Z3 erreicht und darüber nicht spricht.

#show: annexes

= Verhalten der wartenden Person

Die wartende Person darf

- ab Δ#emph[t] = 5~min auf die Uhr sehen,
- ab Δ#emph[t] = 10~min „Wo bleibst du?“ schreiben, ohne Smiley,
- ab Δ#emph[t] = 15~min das Brot essen,
- ab Δ#emph[t] = 30~min gehen und davon noch in Jahren berichten.

Der Satz „Kein Problem, bin auch gerade erst gekommen“ ist als höfliche Falschangabe zulässig und nicht nachzuprüfen.
