#let navy = rgb("#112f40")
#let ink = rgb("#192e37")
#let sea = rgb("#06695f")
#let rust = rgb("#a54425")
#let slate = rgb("#45606b")
#let mist = rgb("#eff5f2")
#let sand = rgb("#faf1d9")
#let displayface = ("Gill Sans Nova", "Gill Sans", "Calibri", "Arial", "Libertinus Serif")
#let serif = "Libertinus Serif"
#let title = "Applied Enterprise Ontology & Autonomous Systems"
#let ch = state("chapter", 0)
#let cut = 0.5pt + rgb("#a7bfba")
#let label(body, color: sea, sz: 9pt) = text(
  font: displayface, size: sz, weight: 600, tracking: 1.05pt, fill: color, upper(body)
)
#let start-chapter(n) = {
  pagebreak(weak: true)
  ch.update(n)
}
#let parts = (
  (1, "I", "Foundations"), (4, "II", "Social acts and obligations"),
  (7, "III", "Evidence and settlement"), (10, "IV", "Knowledge representation"),
  (14, "V", "Governing autonomous systems"), (17, "VI", "Enterprise cases"),
  (19, "VII", "Verification and governance"), (22, "", "Appendices")
)
#let part(n) = parts.filter(x => x.first() <= calc.max(n, 1)).last()
#let number(n) = if n > 21 { numbering("A", n - 21) } else { str(n) }
#let section(n) = if n == 0 { [Preface] } else if n > 21 { [Appendix #number(n)] } else { [Chapter #n] }
#let running() = context {
  let n = ch.get()
  let p = counter(page).get().first()
  let short = query(heading.where(level: 1)).filter(h => h.location().page() <= p)
  let here = query(heading.where(level: 1)).any(h => h.location().page() == p)
  if not here and p > 1 and short.len() > 0 {
    set text(font: ("Calibri", displayface.first(), serif), size: 9.5pt, fill: slate)
    if n == 0 {
      [Applied Enterprise Ontology #h(1fr) #label[Reading guide]]
    } else if calc.even(p) {
      [Applied Enterprise Ontology #h(1fr) #label[#part(n).last()]]
    } else {
      [#label[#section(n)] #h(1fr) #short.last().body]
    }
    v(3pt)
    line(length: 100%, stroke: cut)
  }
}
#let book(revision: "", body) = {
  set document(title: title, keywords: ("Enterprise ontology", "BFO", "IAO", "Edition " + revision))
  set page(width: 190mm, height: 257mm, margin: (x: 24mm, top: 25mm, bottom: 22mm),
    header: running(), header-ascent: 36%,
    footer: context {
      set text(font: ("Calibri", displayface.first(), serif), size: 9.5pt, fill: slate)
      let p = counter(page).get().first()
      let folio = text(weight: "bold", fill: navy, size: 11pt)[#p]
      if calc.even(p) { [#folio #h(1fr) Sebastian Aeschbach] }
      else { [Applied Enterprise Ontology #h(1fr) #folio] }
    })
  set text(font: serif, size: 12.1pt, fill: ink, lang: "en", region: "GB", hyphenate: true)
  set par(justify: true, leading: 0.54em, spacing: 1.02em)
  set block(spacing: 0.97em)
  show link: set text(fill: sea)
  show strong: set text(fill: navy)
  show emph: it => {
    if it.body.has("text") and it.body.text.starts-with("Figure ") { text(font: displayface, weight: "bold", size: 10pt, fill: sea, it.body) + h(0.24em) }
    else { it }
  }
  show heading: set par(justify: false, leading: 0.52em)
  show heading: set text(hyphenate: false)
  show heading.where(level: 1): it => context {
    let n = ch.get()
    block(above: 0pt, below: 21pt)[
      #if n > 0 {
        label[#section(n) #if n < 22 { h(9pt); text(fill: slate, part(n).last()) }]
      } else {
        label[Introduction]
      }
      #v(11pt)
      #text(size: 29pt, weight: "bold", fill: navy)[#it.body]
      #v(9pt)
      #line(length: 17mm, stroke: 1.6pt + rust)
    ]
  }
  show heading.where(level: 2): it => block(above: 17pt, below: 13pt, sticky: true)[
    #set text(size: 20pt, weight: "bold", fill: navy)
    #show regex("^([0-9]+|[A-E])[.][0-9]+"): x => text(font: displayface, size: 15pt, fill: rust)[#x#h(6pt)]
    #it.body
  ]
  show heading.where(level: 3): it => block(above: 15pt, below: 9pt, sticky: true)[
    #text(font: displayface, size: 12.5pt, weight: 600, fill: sea)[#it.body]
  ]
  show quote.where(block: true): it => block(
    width: 100%, breakable: false, inset: (x: 13pt, y: 10pt), fill: mist,
    stroke: (left: 1.7pt + sea), above: 12pt, below: 12pt,
  )[
    #set text(size: 11.8pt)
    #set par(justify: false, leading: 0.45em)
    #show strong: set text(font: displayface, size: 10.5pt, fill: sea)
    #it.body
  ]
  show raw: set text(font: ("Consolas", "DejaVu Sans Mono"), size: 10pt, fill: navy)
  show raw.where(block: true): it => block(
    width: 100%, fill: mist, inset: (x: 11pt, y: 9pt), radius: 2pt,
    breakable: it.text.split("\n").len() > 34,
  )[
    #set par(justify: false, leading: 0.32em)
    #it
  ]
  show math.equation.where(block: true): set block(above: 12pt, below: 12pt)
  show math.equation.where(block: true): set text(size: 12pt, fill: navy)
  set list(indent: 0pt, body-indent: 0.75em, spacing: 0.4em, marker: text(fill: rust)[•])
  show figure.where(kind: image): it => block(width: 100%, sticky: true, above: 9pt, below: 7pt, it.body)
  show figure.where(kind: table): set text(font: ("Calibri", "Arial", serif), size: 10.8pt, hyphenate: false)
  show table.cell: set align(left)
  show figure.where(kind: table): set par(justify: false, leading: 0.42em)
  set table(
    inset: (x: 7pt, y: 5pt), align: left, stroke: none,
    fill: (_, y) => if y == 0 { navy } else if calc.odd(y) { mist } else { rgb("#f9f9f5") },
  )
  show table.cell.where(y: 0): set text(fill: white, weight: "bold")
  set figure(gap: 6pt)
  show figure: set block(above: 10pt, below: 10pt)
  body
}
#let continuous(body) = {
  set par(leading: 0.64em)
  body
}
#let cover() = {
  set page(fill: navy, header: none, footer: none, margin: (x: 22mm, y: 19mm))
  set text(fill: sand)
  set par(justify: false, leading: 0.5em)
  label(color: rgb("#8fc9bd"), sz: 10pt)[Theory and practice]
  h(1fr)
  label(color: rgb("#8fc9bd"), sz: 10pt)[Seven parts]
  v(6pt)
  line(length: 100%, stroke: 0.55pt + rgb("#6b938e"))
  v(25pt)
  block[
    #set text(size: 36pt, weight: "bold", hyphenate: false)
    #set par(leading: 0.22em)
    Applied Enterprise \
    Ontology #text(fill: rgb("#f6b878"))[&] \
    Autonomous Systems
  ]
  v(1fr)
  block(width: 100%, outset: (x: 8mm))[#image("/print/forty.svg", width: 100%, alt: "A load with two cartons missing.")]
  v(1fr)
  line(length: 100%, stroke: 0.55pt + rgb("#6b938e"))
  v(5pt)
  text(size: 18pt)[Sebastian Aeschbach]
  h(1fr)
  label(color: rgb("#8fc9bd"), sz: 9pt)[Geneva]
  pagebreak()
}
#let contents-page() = {
  set page(header: none)
  set par(justify: false, leading: 0.38em)
  context {
    let items = query(heading.where(level: 1))
    for (a, b) in ((0, 14), (14, items.len())) {
      text(size: 28pt, weight: "bold", fill: navy)[Contents]
      h(1fr)
      label(color: slate)[#if a == 0 [Parts I – IV] else [Parts V – VII]]
      v(12pt)
      for i in range(a, b) {
        let item = items.at(i)
        let loc = item.location()
        let group = part(i)
        if i == group.first() {
          v(9pt)
          line(length: 100%, stroke: cut)
          v(3pt)
          label(color: sea)[#if group.at(1) != "" [#group.at(1) #h(7pt)] #group.last()]
          v(5pt)
        }
        block(above: 9pt, below: 9pt)[
          #link(loc)[
            #box(width: 24pt)[#text(font: displayface, size: 11pt, fill: rust, weight: 600)[#if i > 0 {number(i)}]]
            #text(size: 12pt, fill: navy)[#item.body]#h(1fr)#text(fill: sea, weight: "bold")[#loc.page()]
          ]
        ]
      }
      v(1fr)
      if a == 0 {
        text(font: ("Calibri", serif), size: 9.5pt, fill: slate)[
          Text and illustrations #h(1fr) #link("https://creativecommons.org/licenses/by-nc-sa/4.0/")[CC BY-NC-SA 4.0]
        ]
      } else {
        text(font: ("Calibri", serif), size: 9.5pt, fill: slate)[
          Code examples #h(1fr) #link("https://opensource.org/license/mit")[MIT]
        ]
      }
      pagebreak()
    }
  }
}
