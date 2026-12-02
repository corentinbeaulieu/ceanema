#import "@preview/touying:0.8.1": (
  config-common, config-page, touying-slide, touying-slide-wrapper, utils,
)
#import "colors.typ": color-palette
#import "components.typ": (
  header, footer, cover-page, section-page, section-variants, cover, author-details, contact,
)
#import "graphics.typ" as graphics
#import "metadata.typ": contributors

// Touying applies config when rendering. Resolve it here too for components
// built before touying-slide, including covers and list markers.
#let page-defaults(self, ..defaults) = utils.merge-dicts(
  self, ..defaults.pos(), (page: self.store.page-overrides),
)

#let content-style(colors, body) = {
  set list(marker: x => {
    let markers = (
      text(fill: colors.primary, sym.square.filled),
      sym.square.filled,
      sym.square.filled,
      sym.square.filled,
      sym.bullet,
      sym.bullet,
      sym.bullet,
      sym.bullet,
    )
    markers.at(calc.min(x, markers.len() - 1))
  })
  set enum(full: true, numbering: (..n) => {
    let level = n.pos().len()
    if level == 1 {
      text(fill: colors.primary)[*#n.pos().last().*]
    } else if level == 2 {
      [*#n.pos().last().*]
    } else {
      [#n.pos().last().]
    }
  })
  body
}

/// Render a content slide with the standard header and footer.
#let slide(
  title: auto,
  config: (:),
  repeat: auto,
  setting: body => body,
  composer: auto,
  cover-image: none,
  image-position: "right",
  ..bodies,
) = touying-slide-wrapper(self => {
  if title != auto {
    self.store.title = title
  }

  self = page-defaults(self, footer, header)

  let colors = utils.merge-dicts(self, config).colors
  set text(fill: colors.text, size: 18pt)
  if cover-image == none {
    touying-slide(
      self: self,
      config: config,
      repeat: repeat,
      setting: body => content-style(colors, setting(body)),
      composer: composer,
      ..bodies,
    )
  } else {
    let img = block(width: 100%, height: 100%, cover-image)
    let content = block(width: 100%, height: 100%, inset: 1em,
      stack(dir: ttb, ..bodies.pos()))
    let body = if image-position == "right" {
      block(width: 100%, height: 100%,
        grid(columns: (1fr, 45%), column-gutter: 1em, content, img))
    } else if image-position == "left" {
      block(width: 100%, height: 100%,
        grid(columns: (45%, 1fr), column-gutter: 1em, img, content))
    } else if image-position == "top" {
      block(width: 100%, height: 100%,
        grid(rows: (35%, 1fr), row-gutter: 1em, img, content))
    } else {
      block(width: 100%, height: 100%,
        grid(rows: (1fr, 35%), row-gutter: 1em, content, img))
    }
    touying-slide(
      self: self,
      config: config,
      repeat: repeat,
      setting: body => content-style(colors, setting(body)),
      body,
    )
  }
})

/// Introduce the presentation and underline the corresponding author.
#let title-slide(
  config: (:),
  affiliations: true,
  cover-image: none,
) = touying-slide-wrapper(self => {
  let resolved = utils.merge-dicts(self, config)
  if cover-image == none {
    self = page-defaults(self, cover-page(resolved.colors))
    let body = cover(
      resolved, resolved.info.title, resolved.info.subtitle,
      ..author-details(resolved, affiliations: affiliations),
    )
    touying-slide(self: self, config: config, body)
  } else {
    self = page-defaults(self, cover-page(resolved.colors, decorated: false))
    let info = cover(
      resolved, resolved.info.title, resolved.info.subtitle,
      ..author-details(resolved, affiliations: affiliations),
      logo-height: 5cm,
    )
    let body = block(width: 100%, height: 100%, {
      grid(
        width: 100%,
        height: 100%,
        columns: (45%, 55%),
        block(width: 100%, height: 100%, fill: resolved.colors.white, inset: 2em, info),
        block(width: 100%, height: 100%, cover-image),
      )
      place(top + left, dx: 30%, graphics.cut-decoration(resolved.colors.primary))
    })
    touying-slide(self: self, config: config, body)
  }
})

/// Close with the corresponding author's contact details. Exclude this slide from the total by default.
#let end-slide(
  config: (:),
  thanks: auto,
  questions: auto,
  affiliations: true,
  credits: none,
  variant: auto,
) = touying-slide-wrapper(self => {
  let resolved = utils.merge-dicts(self, config)
  let locale = resolved.store.locale
  let thanks = if thanks == auto { locale.thanks } else { thanks }
  let questions = if questions == auto { locale.questions } else { questions }
  let variant = if variant == auto {
    resolved.store.at("end-variant", default: "light")
  } else {
    variant
  }
  let scheme = section-variants.at(variant, default: section-variants.light)
  self = page-defaults(
    self,
    cover-page(resolved.colors, fill: scheme.fill, accent: scheme.accent),
    config-common(freeze-slide-counter: true),
  )
  let details = (
    if credits != none { text(size: 14pt, credits) },
    contact(resolved.info, affiliations: affiliations),
  ).filter(x => x != none)
  let body = cover(
    resolved, thanks,
    if questions != none { text(size: 24pt, weight: "bold", questions) },
    ..details,
    title-size: 40pt,
    text-color: scheme.text,
    logo-image: graphics.logo(scheme.accent, scheme.fill),
  )
  touying-slide(self: self, config: config, body)
})

/// List the top-level sections with links to their dividers.
#let outline-slide(title: auto, config: (:), variant: auto) = touying-slide-wrapper(self => {
  let resolved = utils.merge-dicts(self, config)
  self.store.title = if title == auto { resolved.store.locale.contents } else { title }
  let variant = if variant == auto {
    resolved.store.at("outline-variant", default: "light")
  } else {
    variant
  }
  let scheme = section-variants.at(variant, default: section-variants.light)
  if variant == "light" {
    self = page-defaults(self, footer, header)
  } else {
    let background = config-page(
      fill: scheme.fill,
      background: graphics.decoration(scheme.accent, graphics.right-pattern),
    )
    self = page-defaults(self, footer, background)
    set text(fill: scheme.text)
  }
  let body = {
    show outline.entry: it => {
      let location = it.element.location()
      let number = counter(heading).at(location).first()
      let prefix = {
        set text(fill: scheme.accent)
        text(size: 14pt, weight: "bold", str(number))
        text(size: 8pt, sym.square.filled)
      }
      let inner = text(size: 14pt, weight: "bold", fill: scheme.text, it.element.body)
      set block(spacing: 2em)
      link(location, it.indented(prefix, inner))
    }
    align(top, block({
      if variant != "light" {
        text(size: 32pt, weight: "bold", fill: scheme.accent, self.store.title)
        v(2em)
      }
      outline(title: "", target: heading.where(level: 1))
    }))
  }
  touying-slide(self: self, config: config, body)
})

/// Build a compact speaker card with photo and name.
#let speaker-card(person) = block(
  width: 100%,
  stack(
    dir: ttb,
    spacing: 1em,
    if person.at("photo", default: none) != none {
      block(width: 100%, height: 5cm, clip: true, person.photo)
    } else {
      box(width: 100%, height: 5cm, fill: color-palette.complementary-light)
    },
    text(size: 18pt, weight: "bold", person.name),
    text(size: 16pt, person.affiliations.join([, ])),
  ),
)

#let speaker-body(self, person) = {
  set text(fill: self.colors.text, size: 18pt)
  let photo = person.at("photo", default: none)
  let cv = person.at("cv", default: ())
  block(
    width: 100%,
    height: 100%,
    grid(
      columns: (45%, 1fr),
      column-gutter: 2em,
      block(width: 100%, height: 100%, clip: true,
        if photo != none {
          photo
        } else {
          box(width: 100%, height: 100%, fill: color-palette.complementary-light)
        }),
      block(inset: 1em, {
        text(size: 20pt, weight: "bold", person.name)
        linebreak()
        text(size: 16pt, person.affiliations.join([, ]))
        v(1em)
        if cv.len() > 0 { list(..cv) }
      }),
    ),
  )
}

/// List speakers, either as a grid of cards or as one detailed slide each.
#let speakers-slide(title: auto, mode: "short", config: (:)) = touying-slide-wrapper(self => {
  let people = contributors(self.info).people
  let resolved = page-defaults(
    (..self, store: (..self.store, title: if title == auto {
      self.store.locale.speakers
    } else {
      title
    })),
    footer,
    header,
  )
  set text(fill: resolved.colors.text, size: 18pt)
  if people.len() == 0 {
    touying-slide(self: resolved, config: config, [])
  } else if mode == "detailed" {
    people.map(person => {
      let slide-self = (..resolved, store: (..resolved.store, title: person.name))
      touying-slide(self: slide-self, config: config, speaker-body(slide-self, person))
    })
  } else {
    let cards = people.map(person => speaker-card(person))
    touying-slide(self: resolved, config: config, grid(
      columns: (1fr,) * calc.min(4, cards.len()),
      column-gutter: 2em,
      row-gutter: 2em,
      width: 100%,
      ..cards,
    ))
  }
})

#let speaker-slide(author: 0, config: (:)) = touying-slide-wrapper(self => {
  let people = contributors(self.info).people
  let person = if type(author) == int { people.at(author) } else { author }
  let resolved = page-defaults(
    (..self, store: (..self.store, title: person.name)),
    footer,
    header,
  )
  touying-slide(self: resolved, config: config, speaker-body(resolved, person))
})

// Touying supplies the heading through self and renders section text separately.
#let new-section-slide(config: (:), _body) = touying-slide-wrapper(self => {
  let resolved = utils.merge-dicts(self, config)
  let variant = resolved.store.at("section-variant", default: "light")
  let scheme = section-variants.at(variant, default: section-variants.light)
  self = page-defaults(
    self,
    footer,
    section-page(resolved.colors, fill: scheme.fill, accent: scheme.accent),
  )
  set text(fill: scheme.text)
  let body = stack(
    dir: ttb,
    grid(
      align: (left + top, center + horizon, left + top),
      columns: (0.22fr, auto, 0.7fr),
      column-gutter: (1pt, 3em),
      text(weight: "bold", size: 135pt, fill: scheme.accent,
        utils.display-current-heading-number(level: 1, numbering: "1")),
      text(weight: "bold", size: 48pt, fill: scheme.accent, sym.square.filled),
      text(weight: "bold", size: 54pt, fill: scheme.accent,
        utils.display-current-heading(level: 1, numbered: false)),
    ),
    v(75pt + 5em),
  )
  touying-slide(self: self, config: config, setting: align.with(bottom), body)
})
