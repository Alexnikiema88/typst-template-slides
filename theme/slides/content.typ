// =============================================================
//  slides/content.typ – Content slides
//  Template layouts: "Titel und Inhalt", "Nur Titel",
//                    "Zwei Inhalte", "Vergleich", "Leer"
//  Imports components (and with it all base modules).
//
//  How it works: every slide is its own `page`.
//    - background: footer bar + signet (behind the text)
//    - foreground: title + footer (on top)
//    - margins:    computed from the body box in layout.typ, so the
//                  text flows exactly where PowerPoint puts it.
//  If the body is too long, Typst continues on a new slide with the
//  same title and frame.
// =============================================================

#import "../components.typ": *

// --- Shared frame for all content slides -----------------------------
// Not meant to be used directly; the slide functions below call it.
#let content-frame(title: none, body) = page(
  margin: margin-from(geometry.content.body),
  background: {
    footer-bar()
    signet-mark(geometry.content)
  },
  foreground: {
    if title != none {
      place-at(geometry.content.title, alignment: left + horizon, title-text(title))
    }
    slide-footer()
  },
  body,
)

// --- Content slide ("Titel und Inhalt" / "Nur Titel") --------------
//   #content-slide(title: [Ziele])[
//     - Erster Punkt
//     - Zweiter Punkt
//   ]
// Without a body it is a "Nur Titel" slide.
#let content-slide(title: none, body) = content-frame(title: title, body)

// --- Two columns ("Zwei Inhalte") -----------------------------------
//   #two-column-slide(title: [Vorher / Nachher])[
//     Linke Spalte
//   ][
//     Rechte Spalte
//   ]
#let two-column-slide(title: none, column-left, column-right) = content-frame(
  title: title,
  grid(
    columns: (1fr, 1fr),
    // gutter between the text, incl. the insets of both PowerPoint boxes
    column-gutter: geometry.two-columns.gutter + 2 * slide.inset.x,
    column-left, column-right,
  ),
)

// --- Comparison ("Vergleich") ---------------------------------------
// Like two columns, with a heading (subline style) above each column.
//   #compare-slide(
//     title: [Vergleich],
//     left-heading: [Typst],
//     right-heading: [PowerPoint],
//   )[ ... ][ ... ]
#let compare-slide(
  title: none,
  left-heading: none,
  right-heading: none,
  column-left,
  column-right,
) = {
  let g = geometry.compare
  // gap between heading box and body box in the template
  let heading-gap = g.left-body.y - g.left-heading.y - g.left-heading.height
  content-frame(
    title: title,
    grid(
      columns: (1fr, 1fr),
      column-gutter: geometry.two-columns.gutter + 2 * slide.inset.x,
      rows: (g.left-heading.height - 2 * slide.inset.y, auto),
      row-gutter: heading-gap + 2 * slide.inset.y,
      // headings sit on the bottom line of their box (anchor "b")
      align(bottom, subline-text(left-heading)),
      align(bottom, subline-text(right-heading)),
      column-left, column-right,
    ),
  )
}

// --- Blank slide ("Leer") -------------------------------------------
// Footer bar, signet and footer only; the body may use the whole
// area inside the 1.5 cm margin (above the footer bar), e.g. for a
// large image or diagram.
//   #blank-slide[ #image("/assets/…", width: 100%) ]
#let blank-slide(body) = page(
  margin: (
    x: slide.margin,
    top: slide.margin,
    bottom: slide.height - geometry.content.footer-bar.y + slide.inset.y,
  ),
  background: {
    footer-bar()
    signet-mark(geometry.content)
  },
  foreground: slide-footer(),
  body,
)
