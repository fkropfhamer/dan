// DAN – Deutsche Alltags-Norm: document template
//
// The header fields of a standard keep their German names (norm-id, ausgabe, …)
// because they are part of the document format. They are validated here and
// exposed as metadata (<dan-meta>), which scripts/build.sh reads via `typst eval`.

#let dan-green = rgb("#0b4a33")
#let muted = luma(90)
#let satire-notice = [Satire. Keine echte Norm, kein Bezug zu DIN e.~V.]

// scripts/build.sh compiles every standard twice: to PDF, and with
// `--input format=html` to the full text shown on the website.
#let is-html = sys.inputs.at("format", default: "pdf") == "html"

#let _months = (
  "Januar", "Februar", "März", "April", "Mai", "Juni", "Juli",
  "August", "September", "Oktober", "November", "Dezember",
)

#let _parse-date(ausgabe) = {
  let (year, month) = ausgabe.split("-").map(int)
  (year: year, month: month, text: _months.at(month - 1) + " " + str(year))
}

#let _cover-page(m, date) = page(margin: (x: 20mm, y: 18mm), header: none, footer: none)[
  #set par(justify: false)
  #set text(hyphenate: false)
  #pdf.artifact(line(length: 100%, stroke: 2pt + dan-green))
  #v(-1mm)
  #grid(
    columns: (1fr, auto),
    align: (left + horizon, right + horizon),
    text(15pt, weight: "bold", tracking: 0.6pt)[DEUTSCHE ALLTAGS-NORM],
    text(11pt)[#date.text],
  )
  #v(-1mm)
  #pdf.artifact(line(length: 100%, stroke: 0.6pt))
  #v(3mm)
  #grid(
    columns: (1fr, auto),
    align: (left + horizon, right + horizon),
    text(34pt, weight: "bold")[#m.norm-id],
    image("../assets/logo.svg", height: 17mm, alt: "Logo: DAN zwischen zwei senkrechten Strichen"),
  )
  #v(3mm)
  #pdf.artifact(line(length: 100%, stroke: 0.6pt))
  #v(-1mm)
  #grid(
    columns: (32mm, 1fr),
    row-gutter: 2.4mm,
    text(fill: muted)[AKS], [#m.klassifikation],
    text(fill: muted)[Status], [#m.status],
    text(fill: muted)[Ersatz für], [#m.ersatz],
  )
  #v(-1mm)
  #pdf.artifact(line(length: 100%, stroke: 0.6pt))

  #v(16mm)
  #block(text(21pt, weight: "bold")[#set par(leading: 0.5em); #m.titel-de])
  #v(5mm)
  #block(text(12pt, lang: "en")[#m.titel-en])

  #v(1fr)
  #text(weight: "bold")[Kurzfassung]

  #block(width: 130mm, m.kurzfassung)
  #v(7mm)
  #block(width: 100%, stroke: 1pt + dan-green, inset: 4mm)[
    #text(weight: "bold", fill: dan-green)[Dieses Dokument ist Satire.]
    Die Deutsche Alltags-Norm (DAN) ist kein Normenwerk und steht in keiner
    Verbindung zum DIN Deutsches Institut für Normung e.~V. oder zu einer anderen
    Normungsorganisation. Die Einhaltung ist freiwillig, ihre Einforderung
    gegenüber Mitmenschen erfolgt auf eigene Gefahr.
  ]
  #v(4mm)
  #pdf.artifact(line(length: 100%, stroke: 0.6pt))
  #v(-1mm)
  #grid(
    columns: (1fr, auto),
    [Ausschuss für zwischenmenschliche Ordnung (AzO)],
    context [Gesamtumfang #counter(page).final().first() Seiten],
  )
]

// HTML variant of the document body. Styling is left to site/assets/dan.css.
#let _html-body(body) = {
  set text(lang: "de", region: "DE")
  set heading(numbering: "1.1")
  set figure.caption(separator: [ — ])
  show figure.where(kind: table): set figure.caption(position: top)
  set math.equation(numbering: "(1)", supplement: [Formel])
  show math.equation.where(block: true): it => html.elem("div", attrs: (class: "formula"))[
    #it #html.span(context counter(math.equation).display("(1)"))
  ]
  body
}

#let dan(
  norm-id: none,
  ausgabe: none,
  klassifikation: none,
  titel-de: none,
  titel-en: none,
  kurzfassung: none,
  schlagworte: (),
  status: "Norm",
  ersatz: "bisher ungeregelte Zustände",
  body,
) = {
  // Validate the header fields
  for (name, value) in (
    norm-id: norm-id, ausgabe: ausgabe, klassifikation: klassifikation,
    titel-de: titel-de, titel-en: titel-en, kurzfassung: kurzfassung,
  ) {
    assert(type(value) == str and value.trim() != "",
      message: "required field is missing or not a string: " + name)
  }
  assert(norm-id.match(regex("^DAN \d{4}(-[A-Z])?$")) != none,
    message: "norm-id must look like 'DAN 1234' or 'DAN 1234-B', got: " + norm-id)
  assert(ausgabe.match(regex("^\d{4}-(0[1-9]|1[0-2])$")) != none,
    message: "ausgabe must look like YYYY-MM, got: " + ausgabe)
  assert(status in ("Norm", "Entwurf", "Zurückgezogen"),
    message: "status must be Norm, Entwurf or Zurückgezogen, got: " + status)

  let m = (
    norm-id: norm-id, ausgabe: ausgabe, klassifikation: klassifikation,
    titel-de: titel-de, titel-en: titel-en, kurzfassung: kurzfassung,
    schlagworte: schlagworte, status: status, ersatz: ersatz,
  )
  let date = _parse-date(ausgabe)

  if is-html { return _html-body(body) }


  set document(
    title: norm-id + ":" + ausgabe + " – " + titel-de,
    author: "Ausschuss für zwischenmenschliche Ordnung (AzO)",
    description: kurzfassung + " (Satire)",
    keywords: schlagworte + ("Satire",),
    date: datetime(year: date.year, month: date.month, day: 1),
  )
  set text(font: "TeX Gyre Heros", size: 10pt, lang: "de", region: "DE")
  set par(justify: true, leading: 0.62em, spacing: 1.05em)
  set page(
    paper: "a4",
    margin: (x: 22mm, top: 28mm, bottom: 25mm),
    header: [
      #set text(9.5pt, weight: "bold")
      #h(1fr) #norm-id:#ausgabe
    ],
    footer: [
      #set text(8pt, fill: muted)
      #satire-notice #h(1fr)
      #text(10pt, fill: black, context counter(page).display())
    ],
  )

  set heading(numbering: "1.1")
  show heading: set text(hyphenate: false)
  show heading: set par(justify: false)
  show heading.where(level: 1): set text(12.5pt)
  show heading.where(level: 1): set block(above: 2em, below: 1em)
  show heading.where(level: 2): set text(10.5pt)
  show heading.where(level: 2): set block(above: 1.5em, below: 0.9em)

  set figure(gap: 0.8em)
  show figure: set block(above: 1.6em, below: 1.6em)
  show figure.caption: set text(weight: "bold")
  set figure.caption(separator: [ — ])
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: table): set block(breakable: false)
  show figure.where(kind: image): set figure(supplement: [Bild])
  set table(stroke: 0.5pt, inset: (x: 2.2mm, y: 1.7mm), align: left + horizon)
  show table: set par(justify: false)
  show table: set text(9pt)
  show table.cell.where(y: 0): set text(weight: "bold")

  set math.equation(numbering: "(1)", supplement: [Formel])
  set enum(numbering: "a)", indent: 2mm)
  set list(marker: [–], indent: 2mm)
  show link: set text(fill: dan-green)
  set outline(depth: 2)

  context [#metadata(m + (pages: counter(page).final().first())) <dan-meta>]
  _cover-page(m, date)
  heading(numbering: none, outlined: false)[Inhalt]
  outline(title: none)
  pagebreak()
  body
  v(1.4em)
  pdf.artifact(align(center, line(length: 40mm, stroke: 1pt)))
}

// Everything after `#show: annexes` is an (always informative) annex; use normal headings.
#let annexes(body) = {
  counter(heading).update(0)
  if is-html {
    set heading(
      numbering: (..n) => "Anhang " + numbering("A.1", ..n) + " (informativ)",
      supplement: none,
    )
    body
  } else {
    pagebreak(weak: true)
    set heading(numbering: "A.1", supplement: [Anhang])
    show heading.where(level: 1): it => block(above: 2em, below: 1.4em, width: 100%, align(center)[
      Anhang #counter(heading).display("A") \ #text(weight: "regular")[(informativ)] \ #it.body
    ])
    body
  }
}

// Entry in the terms section: numbered heading, English equivalent, definition.
#let term(de, en, definition) = {
  heading(level: 2)[#de]
  if is-html {
    html.p(class: "en")[en: #html.span(lang: "en", en)]
  } else {
    par(text(9pt, fill: muted)[en: #text(lang: "en", en)])
  }
  par(definition)
}

#let _remark(label, body) = if is-html {
  html.p(class: "remark")[#html.span(class: "label", label) #body]
} else {
  block(inset: (left: 6mm), text(9pt)[#label #h(2mm) #body])
}
#let note(body) = _remark("ANMERKUNG", body)
#let example(body) = _remark("BEISPIEL", body)

#let warning(body) = if is-html {
  html.p(class: "warning")[*WARNUNG —* #body]
} else {
  block(
    width: 100%, stroke: (left: 3pt + dan-green), inset: (left: 4mm, y: 1.5mm), breakable: false,
  )[*WARNUNG — *#body]
}

// Numbered equation. `alt` is read out by screen readers and required by PDF/UA-1.
#let formula(alt, equation) = math.equation(block: true, alt: alt, equation)

// Legend below an equation. Takes pairs: ([symbol], [meaning])
#let where(..pairs) = if is-html {
  html.p[Dabei ist]
  html.dl(class: "where", for (symbol, meaning) in pairs.pos() {
    html.dt(emph(symbol))
    html.dd(meaning)
  })
} else {
  block(inset: (left: 6mm))[
    Dabei ist
    #grid(
      columns: (16mm, 1fr), row-gutter: 0.8em,
      ..pairs.pos().map(((symbol, meaning)) => (emph(symbol), meaning)).flatten(),
    )
  ]
}

#let data-table(title, columns: auto, header: (), ..cells) = figure(
  caption: title,
  table(columns: columns, table.header(..header), ..cells),
)

#let drawing(title, alt, content) = figure(
  caption: title, kind: image, supplement: [Bild], alt: alt,
  if is-html {
    html.div(class: "drawing", role: "img", aria-label: alt, html.frame({
      set text(font: "TeX Gyre Heros", size: 10pt, lang: "de")
      content
    }))
  } else { content },
)
