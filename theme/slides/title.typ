// =============================================================
//  slides/title.typ – Title and chapter slides
//  Template layouts ("Kapitelfolien"):
//    "Nur Titel", "Titel und Subline", "Titel, zweizeilig und Subline"
//      → chapter-slide
//    "Titel mit Bild", "Titel mit Bild und Subline"
//      → chapter-image-slide
//  title-slide = chapter-slide filled with the data from hs-theme.
//  Imports components (and with it all base modules).
// =============================================================

#import "../components.typ": *

// --- Chapter slide: full-screen gradient, white logo -----------------
//   #chapter-slide(title: [Einleitung], subline: [Worum es geht])
#let chapter-slide(title: none, subline: none) = page(
  margin: 0pt,
  background: full-bleed(backgrounds.fullscreen),
  {
    let g = geometry.chapter
    logo-mark(g.logo, variant: "white")
    if title != none {
      place-at(g.title, alignment: left + horizon,
        title-text(title, fill: colors.text-invert))
    }
    if subline != none {
      place-at(g.subline, alignment: left + top,
        subline-text(subline, fill: colors.text-invert))
    }
    slide-footer(fill: colors.text-invert)
  },
)

// --- Chapter slide with image: photo on top, gradient strip below -----
//   #chapter-image-slide(title: [Campus], photo: path("assets/images/…"))
// photo: path(...) to your own image, relative to the file that calls
// this function (e.g. main.typ); default: campus
#let chapter-image-slide(title: none, subline: none, photo: images.campus) = page(
  margin: 0pt,
  {
    let g = geometry.chapter-image
    image-at(g.image, photo)
    image-at(g.banner, backgrounds.banner)
    logo-mark(g.logo, variant: "red")
    if title != none {
      place-at(g.title, alignment: left + horizon,
        title-text(title, size: font-size.title-image, fill: colors.text-invert))
    }
    if subline != none {
      place-at(g.subline, alignment: left + bottom,
        subline-text(subline, fill: colors.text-invert))
    }
    slide-footer(fill: colors.text-invert)
  },
)

// --- Title slide: first slide of the presentation ---------------------
// Uses title, subtitle and author from hs-theme unless given here.
//   #title-slide()
//   #title-slide(photo: images.campus)   ← variant with image
#let title-slide(title: auto, subline: auto, photo: none) = context {
  let meta = footer-meta.get()
  let t = if title == auto { meta.title } else { title }
  let s = if subline == auto {
    // subtitle, otherwise the author
    if meta.subtitle != none { meta.subtitle } else { meta.author }
  } else { subline }
  if photo == none {
    chapter-slide(title: t, subline: s)
  } else {
    chapter-image-slide(title: t, subline: s, photo: photo)
  }
}
