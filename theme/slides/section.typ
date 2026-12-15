// =============================================================
//  slides/section.typ – Section slide
//  Template layout: "Zwischentitel"
//  Separates topics within a chapter: sand-colored area,
//  large CO signet at the top left, title + subline.
//  Imports components (and with it all base modules).
// =============================================================

#import "../components.typ": *

//   #section-slide(title: [Methodik], subline: [Wie wir vorgegangen sind])
#let section-slide(title: none, subline: none) = page(
  margin: 0pt,
  {
    let g = geometry.section
    place(top + left, dx: g.area.x, dy: g.area.y,
      rect(width: g.area.width, height: g.area.height, fill: colors.section, stroke: none))
    signet-mark(g)
    if title != none {
      place-at(g.title, alignment: left + horizon, title-text(title))
    }
    if subline != none {
      // subline sits on the bottom line of its box (anchor "b")
      place-at(g.subline, alignment: left + bottom, subline-text(subline))
    }
    slide-footer()
  },
)
