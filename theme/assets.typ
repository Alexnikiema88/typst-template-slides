// =============================================================
//  assets.typ – Paths to logos and images
//  Source: images embedded in the PowerPoint templates (DE + EN)
//  Imports nothing – base module.
//
//  Only paths (strings) live here, no `image()` calls. The slide
//  modules decide size and position, e.g.
//
//    #image(logos.at(lang).white, width: 9.22cm)
//
//  All paths start with "/" → relative to the project root,
//  so they work from any file, no matter how deep it is nested.
// =============================================================

#let asset-dir = "/assets"

// --- Logos: one set per language --------------------------------
// SVG is preferred (sharp at any size); PNG is kept as a fallback.
//   white → on gradient backgrounds (chapter, closing slide)
//   red   → on white or photo backgrounds (chapter slide with image)
#let logos = (
  de: (
    white:     asset-dir + "/logos/logo-de-white.svg",
    red:       asset-dir + "/logos/logo-de-red.svg",
    white-png: asset-dir + "/logos/logo-de-white.png",
    red-png:   asset-dir + "/logos/logo-de-red.png",
  ),
  en: (
    white:     asset-dir + "/logos/logo-en-white.svg",
    red:       asset-dir + "/logos/logo-en-red.svg",
    white-png: asset-dir + "/logos/logo-en-white.png",
    red-png:   asset-dir + "/logos/logo-en-red.png",
  ),
)

// --- Signet: "CO" mark with gradient (language-independent) ------
// Used on content slides (bottom right) and section slides.
#let signet = asset-dir + "/logos/signet-co-gradient.png"

// --- Backgrounds -------------------------------------------------
#let backgrounds = (
  fullscreen: asset-dir + "/backgrounds/gradient-fullscreen.jpg", // chapter + closing slide
  banner:     asset-dir + "/backgrounds/gradient-banner.jpg",     // bottom strip on chapter slide with image
)

// --- Images ------------------------------------------------------
#let images = (
  campus: asset-dir + "/images/campus-default.jpg",  // default photo on chapter slide with image
)
