// =============================================================
//  fonts.typ – Typography of Coburg University
//  Source: PowerPoint template (theme fonts, text styles)
//          + HOW-TO slide master (chapter "Schrift")
//  Imports nothing – base module.
// =============================================================

// --- Font: family and weights -------------------------------------
// Roboto is the corporate typeface (free Google font).
// Headings use Bold, body text uses Light.
#let font = (
  family: "Roboto",
  weight: (
    light:   "light",    // 300 – body text
    regular: "regular",  // 400 – small text on colored background (better legibility)
    bold:    "bold",     // 700 – titles, emphasis
  ),
)

// --- Sizes: taken 1:1 from the template -------------------------
// Only valid with the original slide size (33.867 cm × 19.05 cm),
// see layout.typ.
// CD rule: all titles are set in UPPERCASE (Roboto Bold),
//          sublines in mixed case (Roboto Light).
#let font-size = (
  title:       40pt,  // slide title (content, chapter, section slides)
  title-image: 36pt,  // title on chapter slide with image
  subline:     24pt,  // subtitle below a title, column headings
  body:        20pt,  // body text, list level 1
  level-2:     18pt,  // list level 2
  level-3:     16pt,  // list level 3
  level-4:     14pt,  // list level 4
  level-5:     12pt,  // list level 5
  closing:     16pt,  // address block on closing slide
  footer:      18pt,  // page number and date
  footer-info: 14pt,  // author + title in the footer (own addition)
)

// --- Spacing: line height and paragraph spacing ------------------
// PowerPoint uses 90 % line spacing for titles; in Typst this
// corresponds to roughly 0.35em leading (gap between two lines).
#let font-spacing = (
  title-leading: 0.35em, // line gap of titles (≈ 90 % in PowerPoint)
  body-leading:  0.5em,  // line gap of body text
  space-level-1: 10pt,   // space above a level-1 paragraph/list item
  space-level-n: 5pt,    // space above deeper list levels
)
