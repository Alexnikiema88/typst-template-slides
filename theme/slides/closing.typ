// =============================================================
//  slides/closing.typ – Closing slide
//  Template layout: "Schlussfolie"
//  Full-screen gradient, everything centered: white logo,
//  message ("Vielen Dank …"), subline and web address. No footer.
//  University name + phone/e-mail of the template are commented out
//  at the bottom of closing-slide.
//  Imports components (and with it all base modules).
// =============================================================

#import "../components.typ": *

// --- Default texts per language ---------------------------------------
// (The PowerPoint template contains the typo "WISSCHENSCHAFTEN" –
//  fixed here.)
#let closing-texts = (
  de: (
    message: [Vielen Dank für Ihre Aufmerksamkeit],
    subline: none,
    name:    [Hochschule für angewandte Wissenschaften Coburg],
    contact: [+49 9561 317 0 \ poststelle\@hs-coburg.de],
    web:     "hs-coburg.de",
  ),
  en: (
    message: [Thank you for your attention],
    subline: none,
    name:    [Coburg University of Applied Sciences and Arts],
    contact: [+49 9561 317 0 \ poststelle\@hs-coburg.de],
    web:     "hs-coburg.de",
  ),
)

// Every argument left at `auto` takes the default text for the
// language set in hs-theme. Pass your own content to replace it,
// or `none` to hide it, e.g.
//   #closing-slide(
//     message: [Fragen?],
//     subline: [Ich freue mich auf die Diskussion],
//     web: none,
//   )
//
//   message: large text in title style (default: "Vielen Dank …")
//   subline: smaller text below the message (default: none)
//   web:     web address, shown as a link (default: "hs-coburg.de")
//   name, contact: currently WITHOUT effect – the university name and
//            phone/e-mail block is commented out at the bottom of this
//            function. The parameters are kept so it can be re-enabled.
#let closing-slide(
  message: auto,
  subline: auto,
  name: auto,
  contact: auto,
  web: auto,
) = page(
  margin: 0pt,
  background: full-bleed(backgrounds.fullscreen),
  context {
    let g = geometry.closing
    let lang = hs-config.get().lang
    let defaults = closing-texts.at(lang)
    let pick(value, key) = if value == auto { defaults.at(key) } else { value }

    let m = pick(message, "message")
    let s = pick(subline, "subline")
    let w = pick(web, "web")

    // Everything centered on the slide, stacked from top to bottom:
    // logo · message · subline · web address
    place(center + horizon, box(width: slide.width - 2 * slide.margin, {
      set align(center)
      set text(font: font.family, size: font-size.closing, fill: colors.text-invert)

      image(logos.at(lang).white, width: g.logo.width)

      if m != none {
        v(1.2cm)
        title-text(m, fill: colors.text-invert)
      }
      if s != none {
        v(0.4cm)
        subline-text(s, fill: colors.text-invert)
      }
      // Links: Roboto Medium Italic (CD rule)
      if w != none {
        v(1cm)
        text(weight: "medium", style: "italic",
          if type(w) == str { link("https://www." + w, w) } else { w })
      }
    }))

    // --- Disabled: university name + phone/e-mail from the template ---
    // To bring them back, remove the "//" in front of the lines below.
    // (They use the right-hand boxes from layout.typ and would overlap
    //  the centered text – move the text back to the left if you do.)
    //
    // let block-style(body) = block(
    //   width: 100%,
    //   stroke: (bottom: 0.5pt + colors.text-invert),
    //   inset: (bottom: 0.15cm),
    //   body,
    // )
    // set text(font: font.family, size: font-size.closing, fill: colors.text-invert)
    // let n = pick(name, "name")
    // if n != none {
    //   place-at(g.title, alignment: left + bottom,
    //     block-style(text(weight: font.weight.regular, upper(n))))
    // }
    // let c = pick(contact, "contact")
    // if c != none {
    //   place-at(g.contact, alignment: left + bottom,
    //     block-style(text(weight: font.weight.light, c)))
    // }
  },
)
