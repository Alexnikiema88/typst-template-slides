// =============================================================
//  assets.typ – Paths to logos and images
//  Source: images embedded in the PowerPoint templates (DE + EN)
//  Imports nothing – base module.
//
//  Only paths live here, no `image()` calls. The slide modules
//  decide size and position, e.g.
//
//    #image(logos.at(lang).white, width: 9.22cm)
//
//  All paths are `path(...)` values relative to THIS file. A path
//  value stays bound to the file that created it, so it works from
//  any module that calls `image()` – and does not depend on the
//  project root (e.g. when VS Code has a parent folder open).
// =============================================================

#let asset(file) = path("../assets/" + file)

// --- Logos: one set per language --------------------------------
// SVG is preferred (sharp at any size); PNG is kept as a fallback.
//   white → on gradient backgrounds (chapter, closing slide)
//   red   → on white or photo backgrounds (chapter slide with image)
#let logos = (
  de: (
    white:     asset("logos/logo-de-white.svg"),
    red:       asset("logos/logo-de-red.svg"),
    white-png: asset("logos/logo-de-white.png"),
    red-png:   asset("logos/logo-de-red.png"),
  ),
  en: (
    white:     asset("logos/logo-en-white.svg"),
    red:       asset("logos/logo-en-red.svg"),
    white-png: asset("logos/logo-en-white.png"),
    red-png:   asset("logos/logo-en-red.png"),
  ),
)

// --- Signet: "CO" mark with gradient (language-independent) ------
// Used on content slides (bottom right) and section slides.
#let signet = asset("logos/signet-co-gradient.png")

// --- Backgrounds -------------------------------------------------
#let backgrounds = (
  fullscreen: asset("backgrounds/gradient-fullscreen.jpg"), // chapter + closing slide
  banner:     asset("backgrounds/gradient-banner.jpg"),     // bottom strip on chapter slide with image
)

// --- Images ------------------------------------------------------
#let images = (
  campus: asset("images/campus-default.jpg"),  // default photo on chapter slide with image
)
