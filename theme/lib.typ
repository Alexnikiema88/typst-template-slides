// =============================================================
//  lib.typ – Entry point of the Coburg University slide theme
//
//  Usage in main.typ:
//
//    #import "theme/lib.typ": *
//    #show: hs-theme.with(
//      lang: "de",
//      title: [Mein Vortrag],
//      author: [Max Mustermann],
//      date: datetime.today(),
//    )
//
//    #title-slide()
//    #content-slide(title: [Einleitung])[ ... ]
//    #closing-slide()
//
//  Everything imported here is available in main.typ as well
//  (colors, font sizes, assets, components, all slide functions).
// =============================================================

#import "colors.typ": *
#import "fonts.typ": *
#import "layout.typ": *
#import "assets.typ": *
#import "components.typ": *
#import "slides/title.typ": *
#import "slides/content.typ": *
#import "slides/section.typ": *
#import "slides/closing.typ": *
#import "diagrams.typ": *

// Nesting level of the current list (used by hs-theme for list sizes).
#let list-depth = state("hs-list-depth", 0)

// --- Theme setup -------------------------------------------------------
//   lang:        "de" or "en" – logo, closing texts, hyphenation
//   title:       presentation title (title slide + footer)
//   short-title: shorter title for the footer (optional)
//   subtitle:    subline on the title slide (default: author)
//   author:      your name (title slide + footer)
//   date:        datetime.today(), a datetime, content or none
#let hs-theme(
  lang: "de",
  title: none,
  short-title: none,
  subtitle: none,
  author: none,
  date: none,
  body,
) = {
  assert(lang in logos, message: "lang must be \"de\" or \"en\"")

  // Metadata of the PDF
  set document(
    title: if title != none { title } else { "" },
    author: if author == none { () }
      else if type(author) == str { author }
      else { () },
  )

  // Slide size; every slide sets its own margins
  set page(width: slide.width, height: slide.height, margin: slide.margin)

  // Body text: Roboto Light, 20 pt, gray
  set text(
    font: font.family,
    weight: font.weight.light,
    size: font-size.body,
    fill: colors.text,
    lang: lang,
  )
  set par(leading: font-spacing.body-leading, spacing: font-spacing.space-level-1)

  // Emphasis: *bold* → Roboto Regular (CD: "Texthervorhebungen")
  set strong(delta: 100)

  // Links: Roboto Medium Italic (CD: "Links & URLs")
  show link: set text(weight: "medium", style: "italic")

  // Headings inside a slide body: like a subline, but bold
  show heading: set text(size: font-size.subline, weight: font.weight.bold)
  show heading: set block(above: 0.8em, below: 0.5em)

  // Lists: bullet "•" on every level, like in PowerPoint.
  // Each nesting level gets its size from fonts.typ:
  // 20 / 18 / 16 / 14 / 12 pt (body, level-2 … level-5).
  let level-sizes = (
    font-size.body,
    font-size.level-2,
    font-size.level-3,
    font-size.level-4,
    font-size.level-5,
  )
  set list(marker: [•], indent: 0pt, body-indent: 0.4cm)
  set enum(indent: 0pt, body-indent: 0.4cm)
  show selector.or(list, enum): it => {
    list-depth.update(d => d + 1)
    context {
      let depth = list-depth.get()
      let nested = depth > 1
      set text(size: level-sizes.at(calc.min(depth, level-sizes.len()) - 1))
      let gap = if nested { font-spacing.space-level-n } else { font-spacing.space-level-1 }
      set list(spacing: gap, indent: if nested { 0.635cm } else { 0pt })
      set enum(spacing: gap, indent: if nested { 0.635cm } else { 0pt })
      set block(above: gap)
      it
    }
    list-depth.update(d => d - 1)
  }

  // Global settings for all slides
  hs-config.update((lang: lang))
  footer-meta.update((
    author: author,
    title: title,
    short-title: short-title,
    subtitle: subtitle,
    date: date,
  ))

  body
}
