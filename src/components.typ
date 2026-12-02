#import "@preview/touying:0.8.1": config-page, utils
#import "colors.typ": color-palette
#import "graphics.typ" as graphics
#import "metadata.typ": contributors, present

#let section-variants = (
  light: (fill: color-palette.white, text: color-palette.text, accent: color-palette.primary),
  blue:  (fill: color-palette.complementary-dark, text: color-palette.white, accent: color-palette.white),
  gray:  (fill: color-palette.black, text: color-palette.white, accent: color-palette.white),
  red:   (fill: color-palette.primary, text: color-palette.white, accent: color-palette.white),
)

#let event-info(self) = {
  let conference = self.info.at("conference", default: none)
  (conference, utils.display-info-date(self))
    .filter(present)
    .join([ --- ])
}

#let footer = config-page(
  footer: self => {
    set text(size: 12pt, fill: self.colors.text)
    let info = self.info
    let title = if info.short-title == auto { info.title } else { info.short-title }

    let byline = (title, contributors(info).corresponding-author.name).filter(present).join([ --- ])
    align(bottom, block(
      width: 100%,
      height: 46pt,
      inset: (rest: 8pt, right: 8pt + 1em),
      fill: self.colors.white,
      grid(
        align: (center + horizon, left + horizon, left + horizon, right + horizon),
        columns: (4%, 1fr, auto, auto),
        column-gutter: 1em,
        image(graphics.cea-logo, height: 10mm),
        block(width: 100%, byline),
        event-info(self),
        text(weight: "bold", fill: self.colors.primary, context {
          utils.slide-counter.display("1/") + utils.last-slide-number
        }),
      ),
    ))
  },
  footer-descent: 0%,
  margin: (bottom: 20pt + 5%),
)

#let header = config-page(
  header: self => {
    set text(weight: "bold", fill: self.colors.primary, size: 32pt)
    let title = if self.store.title != none {
      utils.call-or-display(self, self.store.title)
    } else {
      utils.display-current-heading(level: 2, numbered: false)
    }

    align(top, block(width: 100%, height: 70pt, fill: self.colors.white, {
      place(top + right, graphics.decoration(self.colors.primary, graphics.header-pattern))
      block(height: 100%, width: 100%, inset: 1em, title)
    }))
  },
  header-ascent: 0%,
  margin: (top: 50pt + 5%),
)

#let cover-page(
  colors,
  fill: none,
  accent: none,
  decorated: true,
) = {
  let fill = if fill == none { colors.white } else { fill }
  let accent = if accent == none { colors.primary } else { accent }
  config-page(
    fill: fill,
    background: if decorated {
      place(top + right, graphics.decoration(accent, graphics.cover-pattern))
    },
  )
}

#let section-page(
  colors,
  fill: none,
  accent: none,
) = {
  let fill = if fill == none { colors.white } else { fill }
  let accent = if accent == none { colors.primary } else { accent }
  config-page(
    fill: fill,
    background: graphics.decoration(accent, graphics.section-pattern),
  )
}

// Keep each detail as a separate stack item so the cover controls spacing.
#let cover(
  self,
  title,
  subtitle,
  title-size: 28pt,
  subtitle-size: 20pt,
  text-color: none,
  logo-image: none,
  logo-height: 40%,
  ..details,
) = {
  let text-color = if text-color == none { self.colors.text } else { text-color }
  let logo-image = if logo-image == none { graphics.cea-logo } else { logo-image }
  set text(fill: text-color)
  stack(
    dir: ttb,
    spacing: 5%,
    stack(
      dir: ltr,
      spacing: 5%,
      image(logo-image, height: logo-height),
      self.info.at("extra-logos", default: self.info.logo),
    ),
    v(10%),
    if present(title) { text(size: title-size, weight: "bold", title) },
    if present(subtitle) { text(size: subtitle-size, subtitle) },
    v(1fr),
    ..details.pos(),
    text(size: 12pt, {
      box(width: 1fr, repeat(" "))
      event-info(self)
    }),
  )
}

#let author-details(self, affiliations: true) = {
  let (people, index, corresponding-author) = contributors(self.info)
  if people.len() == 0 {
    return (if affiliations { text(size: 12pt, corresponding-author.affiliations.join[\ ]) },)
  }
  let institutions = people.map(person => person.affiliations).flatten().dedup()
  let names = people.enumerate().map(((i, person)) => {
    if i == index { underline(person.name) } else { person.name }
    if affiliations and person.affiliations.len() > 0 {
      let indices = person.affiliations.map(aff => str(institutions.position(a => a == aff) + 1))
      super(typographic: false, indices.join[,])
    }
  })
  (
    text(size: 16pt, names.join([, ], last: self.store.locale.last-author)),
    if affiliations and institutions.len() > 0 {
      text(size: 12pt, institutions.enumerate().map(
        ((i, aff)) => super(str(i + 1)) + [ ] + aff
      ).join[\ ])
    },
  )
}

#let contact(info, affiliations: true) = {
  let person = contributors(info).corresponding-author
  let institution = person.affiliations.at(0, default: none)
  let lines = (
    if affiliations and present(institution) { text(weight: "bold", institution) },
    person.name,
    if present(person.email) { link("mailto:" + person.email) } else { info.contact },
  ).filter(present)
  if lines.len() > 0 { text(size: 14pt, lines.join[\ ]) }
}
