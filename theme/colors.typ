// =============================================================
//  colors.typ – Color palette of Coburg University
//  Source: PowerPoint template (theme colors) + HOW-TO slide master
//  Imports nothing – base module.
// =============================================================

// --- Palette: all corporate colors --------------------------------
#let palette = (
  // Primary colors
  red:    rgb("#FF251B"),
  orange: rgb("#FF6900"),
  gray:   rgb("#6F6259"),
  white:  rgb("#FFFFFF"),
  // Secondary colors
  purple: rgb("#500778"),
  sand:   rgb("#A79F88"),
  // Tertiary colors
  navy:   rgb("#001F60"),
  yellow: rgb("#ECE83A"),
)

// --- Roles: which color is used for what --------------------------
// Slide modules only use these names, never the palette directly.
// This way you change e.g. the text color in exactly one place.
#let colors = (
  text:        palette.gray,                 // body text and titles
  text-invert: palette.white,                // text on gradient/image
  accent:      palette.red,                  // highlights, links
  accent-alt:  palette.orange,
  background:  palette.white,
  footer:      palette.sand.lighten(80%),    // light footer bar (content slides)
  section:     palette.sand.lighten(60%),    // sand area on section slides
)

// --- Gradient: orange → red, as in the background image -----------
// Alternative to the JPG gradients, e.g. for bars or shapes.
#let brand-gradient = gradient.linear(
  palette.orange,
  palette.red,
  angle: 30deg,
)
