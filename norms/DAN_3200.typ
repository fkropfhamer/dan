#import "../templates/dan_template.typ": *

#show: dan.with(
  norm-id: "DAN 3200",
  ausgabe: "2026-12",
  klassifikation: "40.030 Digitales, Dokumente",
  titel-de: "PDF-Hygiene – Inhaltsverzeichnisse, Lesezeichen und durchsuchbarer Text",
  titel-en: "PDF hygiene – Tables of contents, bookmarks and searchable text",
  kurzfassung: "Fordert klickbare Inhaltsverzeichnisse, Lesezeichen und durchsuchbaren Text, regelt Dateinamen und untersagt den schief eingescannten Ausdruck einer PDF-Datei.",
  schlagworte: ("PDF", "OCR", "Scan", "Dateinamen", "Barrierefreiheit"),
  ersatz: "„siehe Anhang“",
)

= Anwendungsbereich

Diese Norm gilt für PDF-Dateien, die an andere Menschen weitergegeben werden. Sie gilt für Behörden, Hausverwaltungen, Hochschulen und Vereine ohne Übergangsfrist.

Dieses Dokument wurde nach DAN 3200 geprüft und erfüllt sie. Etwas anderes wäre auch peinlich gewesen.

= Normative Verweisungen

DAN 0042, _Medien-„Studien“ – Warnhinweise und Bauchbinden_

DAN 4040, _„Hast du kurz Zeit?“-Nachrichten_ (in Vorbereitung)

= Begriffe

#term[Medienbruchschleife][media break loop][Verfahren, bei dem eine digitale Datei ausgedruckt, unterschrieben, eingescannt und als digitale Datei versandt wird]

#term[Bildfriedhof][scan-only document][PDF-Datei, deren Seiten ausschließlich aus Fotos von Text bestehen]

#term[Fluchtwinkel _α_][skew angle][Winkel zwischen der Textzeile und der Waagerechten nach nachlässigem Einlegen in den Scanner]

#term[Fassung final][final version][vorletzte Fassung eines Dokuments]

= Anforderungen an die Navigation

== Inhaltsverzeichnis und Lesezeichen

Es gelten die Mindestanforderungen nach @tab-navigation.

#data-table(
  [Mindestanforderungen nach Seitenzahl],
  columns: (auto, auto, auto, auto, 1fr),
  header: ([Seiten], [Klickbares Verzeichnis], [Lesezeichen], [Seitenzahlen], [Zusätzlich]),
  [1 bis 3], [–], [–], [–], [Frage, ob es nicht eine E-Mail sein könnte],
  [4 bis 9], [empfohlen], [empfohlen], [ja], [–],
  [10 bis 99], [ja], [ja], [ja], [Verweise im Text klickbar],
  [ab 100], [ja], [ja], [ja], [Zusammenfassung auf Seite 1],
) <tab-navigation>

Ein Inhaltsverzeichnis, das wie ein klickbares aussieht, aber keines ist, gilt als Vortäuschung.

== Seitenzahlen

Die gedruckte Seitenzahl sollte mit der angezeigten Seitenzahl übereinstimmen. Ist dies wegen römisch bezifferter Vorworte nicht möglich, ist auf das Vorwort zu verzichten.

= Anforderungen an den Text

== Durchsuchbarkeit

Text muss als Text vorliegen. Gescannte Dokumente dürfen nur mit Texterkennung (OCR) weitergegeben werden. Der Durchsuchbarkeitsgrad ist nach @eq-searchability zu bestimmen und muss mindestens 98~% betragen.

#formula("D ist gleich W gef geteilt durch W ges mal 100 Prozent", $ D = W_"gef" / W_"ges" dot 100 % $) <eq-searchability>

#where(
  ([D], [der Durchsuchbarkeitsgrad in Prozent;]),
  ([W#sub[gef]], [die Anzahl der über die Suchfunktion auffindbaren Wörter;]),
  ([W#sub[ges]], [die Anzahl der mit bloßem Auge auffindbaren Wörter.]),
)

#note[Für Bildfriedhöfe ergibt sich _D_ = 0~%. Dies entspricht dem Informationsgehalt einer Tapete.]

== Kopierbarkeit

Markierter und kopierter Text muss beim Einfügen dieselben Buchstaben in derselben Reihenfolge ergeben. Das Sperren der Kopierfunktion ist unzulässig; es hält niemanden auf und verärgert alle.

= Anforderungen an Scans

Ist ein Scan nicht zu vermeiden, sind die Grenzwerte nach @tab-scan einzuhalten.

#data-table(
  [Grenzwerte für Scans],
  columns: (1.2fr, auto, 1.6fr),
  header: ([Merkmal], [Grenzwert], [Messverfahren]),
  [Fluchtwinkel _α_], [1°], [Augenmaß, ab 3° mit geneigtem Kopf],
  [Auflösung], [mind. 300 dpi], [Umlautpunkte sind zählbar],
  [Sichtbare Finger], [0], [Zählung],
  [Sichtbare Tischplatte], [0 cm²], [Bestimmung der Holzart nicht möglich],
  [Kopfstehende Seiten], [0], [Drehen des Geräts gilt nicht als Abhilfe],
  [Leere Rückseiten], [0], [Durchblättern],
) <tab-scan>

Die Medienbruchschleife ist verboten. Das Abfotografieren eines Bildschirms, auf dem eine PDF-Datei geöffnet ist, ist auch dann verboten, wenn es schnell gehen muss.

= Dateinamen

Dateinamen müssen Inhalt und Stand erkennen lassen. @tab-filenames zeigt die Bewertung üblicher Dateinamen.

#data-table(
  [Bewertung von Dateinamen],
  columns: (1.5fr, auto, 1.2fr),
  header: ([Dateiname], [Bewertung], [Begründung]),
  [`2026-12_Protokoll_Hausversammlung.pdf`], [konform], [auffindbar],
  [`Scan_0001.pdf`], [nicht konform], [es gibt 400 davon],
  [`Dokument1.pdf`], [nicht konform], [Aufgabe des Willens],
  [`final_v2_neu_WIRKLICHfinal.pdf`], [nicht konform], [nicht final],
  [`Unbenannt.pdf`], [nicht konform], [immerhin ehrlich],
) <tab-filenames>

= Formulare

Eine Datei, die ausgefüllt werden soll, muss ausfüllbar sein. Unzulässig sind

+ Formulare, die zum Ausfüllen gedruckt werden müssen;
+ Datumsfelder, die das verlangte Format erst nach der Eingabe verraten;
+ Namensfelder, die kürzer sind als „Müller-Lüdenscheidt“;
+ Schaltflächen „Formular zurücksetzen“ in unmittelbarer Nähe von „Speichern“.

= Prüfung

Die Konformität ist mit der Tastenkombination Strg + F nachzuweisen. Gesucht wird nach einem Wort, das sichtbar auf der Seite steht. Meldet das Programm „Keine Treffer“, ist die Prüfung nicht bestanden und die Datei an den Absender zurückzugeben, bei Wiederholung ausgedruckt.

#show: annexes

= Musterantwort bei nicht konformen Dateien

„Guten Tag, vielen Dank für das Dokument. Es liegt leider als Foto eines Dokuments vor. Könnten Sie mir bitte die Datei senden, aus der Sie es ausgedruckt haben? Mit freundlichen Grüßen“

#note[Erfahrungsgemäß folgt darauf dieselbe Datei als Foto in einer Textverarbeitungsdatei.]
