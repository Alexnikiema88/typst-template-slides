// =============================================================
//  components.typ – Reusable building blocks for all slides
//  Imports the four base modules; imported by slides/*.typ.
//
//  Every component is a function. Positions always come from
//  layout.typ (`geometry`), never as hard-coded numbers here.
// =============================================================

#import "colors.typ": *
#import "fonts.typ": *
#import "layout.typ": *
#import "assets.typ": *

// --- Global settings ---------------------------------------------------

// Language of the presentation ("de" or "en"), set by hs-theme.
// Decides e.g. which logo and which closing texts are used.
#let hs-config = state("hs-config", (lang: "de"))

// --- Placement -----------------------------------------------------

// Places `body` inside a box from layout.typ (x, y, width, height).
// `alignment` positions the body inside the box (PowerPoint: anchor).
// `inset` mimics the inner padding of PowerPoint text boxes.
#let place-at(b, body, alignment: top + left, inset: slide.inset) = place(
  top + left,
  dx: b.x,
  dy: b.y,
  box(
    width: b.width,
    height: b.height,
    inset: inset,
    align(alignment, body),
  ),
)

// Fills the whole slide with an image (background).
#let full-bleed(path) = place(
  top + left,
  image(path, width: slide.width, height: slide.height, fit: "cover"),
)

// Places an image into a box, cropped to fill it completely.
#let image-at(b, path) = place(
  top + left,
  dx: b.x,
  dy: b.y,
  image(path, width: b.width, height: b.height, fit: "cover"),
)

// --- Text styles -----------------------------------------------------

// Title: Roboto Bold, UPPERCASE (CD rule).
#let title-text(body, size: font-size.title, fill: colors.text) = {
  set text(font: font.family, weight: font.weight.bold, size: size, fill: fill)
  set par(leading: font-spacing.title-leading)
  upper(body)
}

// Subline: Roboto Light, mixed case.
#let subline-text(body, size: font-size.subline, fill: colors.text) = {
  set text(font: font.family, weight: font.weight.light, size: size, fill: fill)
  body
}

// --- Logo and signet -------------------------------------------------

// University logo in a box from layout.typ.
//   lang:    auto (language from hs-theme), "de" or "en"
//   variant: "white" (on gradient) or "red" (on white/photo)
#let logo-mark(b, lang: auto, variant: "white") = context {
  let l = if lang == auto { hs-config.get().lang } else { lang }
  place(top + left, dx: b.x, dy: b.y,
    image(logos.at(l).at(variant), width: b.width))
}

// CO signet with its white backdrop (content + section slides).
//   g: a geometry group that has `signet` and `signet-backdrop`
#let signet-mark(g) = {
  let back = g.signet-backdrop
  place(top + left, dx: back.x, dy: back.y,
    rect(width: back.width, height: back.height, fill: colors.background, stroke: none))
  place(top + left, dx: g.signet.x, dy: g.signet.y,
    image(signet, width: g.signet.width))
}

// --- Footer ------------------------------------------------------------

// Light bar across the bottom of content slides.
#let footer-bar() = {
  let b = geometry.content.footer-bar
  place(top + left, dx: b.x, dy: b.y,
    rect(width: b.width, height: b.height, fill: colors.footer, stroke: none))
}

// Current slide number.
#let page-number(fill: colors.text) = place-at(
  geometry.footer.page-number,
  alignment: left + horizon,
  {
    set text(font: font.family, weight: font.weight.light, size: font-size.footer, fill: fill)
    context counter(page).display()
  },
)

// Date next to the page number.
//   date: a `datetime` (formatted as DD.MM.YYYY), any content,
//         or `none` to hide it
#let date-text(date, fill: colors.text) = {
  if date == none { return }
  let shown = if type(date) == datetime {
    date.display("[day].[month].[year]")
  } else {
    date
  }
  place-at(
    geometry.footer.date,
    alignment: left + horizon,
    text(font: font.family, weight: font.weight.light, size: font-size.footer, fill: fill, shown),
  )
}

// Author, presentation title and date, set ONCE for the whole document.
// hs-theme (lib.typ) fills it; you can also change it mid-document:
//   #footer-meta.update(m => (..m, short-title: [Kapitel 2]))
//   title:       full title (title slide)
//   short-title: shown in the footer instead of the title, if set
#let footer-meta = state(
  "hs-footer-meta",
  (author: none, title: none, short-title: none, subtitle: none, date: none),
)

// Author | Title, centered in the footer. Hidden if both are none.
#let footer-info(fill: colors.text) = context {
  let meta = footer-meta.get()
  let shown-title = if meta.short-title != none { meta.short-title } else { meta.title }
  let parts = (meta.author, shown-title).filter(p => p != none)
  if parts.len() > 0 {
    place-at(
      geometry.footer.info,
      alignment: center + horizon,
      text(
        font: font.family,
        weight: font.weight.light,
        size: font-size.footer-info,
        fill: fill,
        parts.join[#h(0.6em)|#h(0.6em)],
      ),
    )
  }
}

// Page number + date + author/title together.
//   date: auto → the date from footer-meta (set in hs-theme),
//         or a datetime / content / none for this slide only
//   fill: colors.text on white slides, colors.text-invert on gradients
//   info: false hides author/title on this slide
#let slide-footer(date: auto, fill: colors.text, info: true) = {
  page-number(fill: fill)
  context date-text(
    if date == auto { footer-meta.get().date } else { date },
    fill: fill,
  )
  if info { footer-info(fill: fill) }
}

// --- Page helpers -------------------------------------------------------

// Turns a box from layout.typ into page margins, so that the page body
// flows exactly inside that box (incl. PowerPoint text inset).
#let margin-from(b, inset: slide.inset) = (
  left:   b.x + inset.x,
  top:    b.y + inset.y,
  right:  slide.width - b.x - b.width + inset.x,
  bottom: slide.height - b.y - b.height + inset.y,
)
