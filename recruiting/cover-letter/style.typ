// Stile condiviso delle cover letter: stesso linguaggio visivo del CV finale
// (Work Sans, palette menta/verde, card arrotondate con ombra, foto con cornice).

#let font-family = "Work Sans"
#let mint = rgb("#9ED9C9")
#let green = rgb("#7CCB5A")
#let heading-green = rgb("#3E9A78")
#let grey = rgb("#A7A7A7")
#let ink = rgb("#44504B")
#let soft = rgb("#6F6F6F")
#let pill-mint = rgb("#CCFBEE")

#let gradient-card(a, b) = gradient.linear(a, b, angle: 90deg)

// Ombra morbida simulata con strati semitrasparenti dietro al blocco.
#let card(fill: white, radius: 14pt, inset: 12pt, shadow: 1.0, body) = layout(size => {
  let b = block(width: size.width, fill: fill, radius: radius, inset: inset, body)
  let m = measure(b)
  box(width: size.width, height: m.height, {
    for i in range(1, 7) {
      let g = i * 0.8pt
      place(top + left, dx: -g, dy: -g + 1.3pt,
        rect(width: size.width + 2 * g, height: m.height + 2 * g,
          radius: radius + g, fill: black.transparentize(100% - 1.6% * shadow)))
    }
    b
  })
})

// "Pillola" con etichetta e valore, come le date nelle card del CV.
#let pill(label, value) = box(
  fill: white, radius: 7pt, clip: true,
  stroke: 0.4pt + luma(225),
  stack(dir: ltr,
    box(inset: (x: 7pt, y: 3.2pt), text(size: 6.5pt, weight: "bold", fill: soft)[#label]),
    box(fill: pill-mint, inset: (x: 7pt, y: 3.2pt), text(size: 6.5pt, weight: "bold", fill: rgb("#4E7A68"))[#value]),
  ),
)

#let avatar(path) = rotate(2deg, box(
  fill: gradient-card(rgb("#9DDEB8"), rgb("#CFF5E6")), radius: 12pt, inset: 2.4pt,
  box(clip: true, radius: 10pt, image(path, width: 52pt, height: 52pt, fit: "cover")),
))

// Pagina completa: intestazione + contenitore principale. `meta` = (subtitle, contacts, label, company, heading).
#let letter(subtitle: "", contacts: (), heading: "", label: "", company: "", lang: "it", body) = {
  set page(paper: "a4", margin: (x: 1.25cm, top: 1.05cm, bottom: 1.0cm))
  set text(font: font-family, size: 10.3pt, fill: ink, lang: lang, weight: 400)
  set par(justify: false, leading: 0.88em, spacing: 1.3em)

  grid(columns: (1fr, auto, auto), column-gutter: 9pt, align: horizon,
    [
      #text(size: 25pt, weight: "bold", fill: mint)[Fabio Giannelli]\
      #v(-2pt)
      #text(size: 12.5pt, fill: grey)[#subtitle]
    ],
    box(width: 168pt, card(radius: 8pt, inset: (x: 9pt, y: 6pt), shadow: 0.8,
      text(size: 6.9pt, fill: soft)[#contacts.join(linebreak())])),
    avatar("assets/avatar.jpg"),
  )

  v(9pt)

  card(radius: 24pt, inset: (x: 22pt, top: 18pt, bottom: 20pt), shadow: 1.0, {
    grid(columns: (1fr, auto), align: horizon,
      text(size: 17pt, weight: "bold", fill: green)[#heading],
      if company != "" { pill(label, company) } else { [] },
    )
    v(8pt)
    body
  })
}

// Card inclinata con sfumatura (come le esperienze nel CV): sporge appena dai bordi.
#let accent-card(angle: -0.7deg, from: rgb("#9DDEB8"), to: rgb("#CFF5E6"), body) = pad(x: -5pt,
  rotate(angle, card(fill: gradient-card(from, to), radius: 15pt, inset: (x: 13pt, y: 10pt), shadow: 0.9,
    text(fill: rgb("#263A33"), body))))

#let note-card(angle: 0.5deg, body) = pad(x: -5pt,
  rotate(angle, card(fill: white, radius: 15pt, inset: (x: 14pt, y: 11pt), shadow: 0.9, body)))

#let signature(name) = text(size: 17pt, weight: "bold", fill: mint)[#name]
