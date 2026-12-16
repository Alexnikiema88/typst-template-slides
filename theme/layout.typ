// =============================================================
//  layout.typ – Slide geometry of Coburg University
//  Source: PowerPoint template (slide masters + layouts),
//          positions converted from EMU to cm (360 000 EMU = 1 cm).
//  Imports nothing – base module.
//
//  Every box is a dictionary (x, y, width, height), measured from
//  the top-left corner of the slide. Use it with `place`, e.g.
//
//    #let b = geometry.content.title
//    #place(top + left, dx: b.x, dy: b.y,
//           box(width: b.width, height: b.height)[...])
//
//  Note: the variable is called `geometry` on purpose, because
//  `layout` and `content` are built-in names in Typst.
// =============================================================

// --- Slide: size and margin -----------------------------------------
// Original PowerPoint size (16:9). Do NOT use "presentation-16-9",
// otherwise the font sizes from fonts.typ no longer fit.
#let slide = (
  width:  33.867cm,
  height: 19.05cm,
  margin: 1.5cm,      // used on all sides in the template
  // inner padding of every PowerPoint text box
  inset:  (x: 0.254cm, y: 0.127cm),
)

#let geometry = (

  // --- Footer: page number + date (all slides except closing) -------
  footer: (
    page-number: (x: 1.5cm,  y: 17.4cm, width: 2.28cm, height: 0.63cm),
    date:        (x: 4.32cm, y: 17.4cm, width: 3.74cm, height: 0.63cm),
    // Own addition (not in the template): author + presentation title,
    // centered on the slide, between date and signet.
    info:        (x: 9.5cm,  y: 17.4cm, width: 14.87cm, height: 0.63cm),
  ),

  // --- Content slide ("Titel und Inhalt") ----------------------------
  content: (
    title:  (x: 1.5cm, y: 1.75cm, width: 31cm, height: 1cm),
    body:   (x: 1.5cm, y: 3.75cm, width: 31cm, height: 11cm),
    // light footer bar across the full width
    footer-bar: (x: 0cm, y: 16.69cm, width: slide.width, height: 2.36cm),
    // white area behind the signet, then the CO signet on top
    signet-backdrop: (x: 27.66cm, y: 15.77cm, width: 4.22cm, height: 1.72cm),
    signet:          (x: 27.11cm, y: 15.11cm, width: 5.24cm, height: 2.99cm),
  ),

  // --- Two columns ("Zwei Inhalte") ---------------------------------
  // Title, footer bar and signet as on the content slide.
  two-columns: (
    left:  (x: 1.5cm,  y: 3.75cm, width: 15cm, height: 11cm),
    right: (x: 17.5cm, y: 3.75cm, width: 15cm, height: 11cm),
    gutter: 1cm,   // gap between the columns (16.5 cm → 17.5 cm)
  ),

  // --- Comparison ("Vergleich") -------------------------------------
  // Like two columns, but each column has a heading (subline size).
  compare: (
    left-heading:  (x: 1.5cm,  y: 3.75cm, width: 15cm, height: 1cm),
    left-body:     (x: 1.5cm,  y: 5.5cm,  width: 15cm, height: 9cm),
    right-heading: (x: 17.5cm, y: 3.75cm, width: 15cm, height: 1cm),
    right-body:    (x: 17.5cm, y: 5.5cm,  width: 15cm, height: 9cm),
  ),

  // --- Chapter slide ("Kapitelfolie": Nur Titel / Titel und Subline) -
  // Background: full-screen gradient, white logo.
  chapter: (
    logo:    (x: 1.5cm, y: 1.5cm,   width: 9.22cm, height: 2.22cm),
    title:   (x: 12cm,  y: 9.21cm,  width: 20.5cm, height: 3.05cm),
    subline: (x: 12cm,  y: 13.71cm, width: 20.5cm, height: 1.78cm),
  ),

  // --- Chapter slide with image ("Titel mit Bild [und Subline]") ----
  // Photo at the top, gradient banner at the bottom, red logo.
  chapter-image: (
    image:   (x: 0cm,     y: -0.21cm, width: slide.width, height: 12.09cm),
    banner:  (x: 0cm,     y: 11.55cm, width: slide.width, height: 7.54cm),
    logo:    (x: 1.5cm,   y: 1.5cm,   width: 9.22cm,  height: 2.22cm),
    title:   (x: 14.39cm, y: 12.53cm, width: 17.75cm, height: 2.81cm),
    subline: (x: 14.39cm, y: 15.7cm,  width: 17.75cm, height: 1cm),
  ),

  // --- Section slide ("Zwischentitel") ------------------------------
  // Sand-colored area below, large gradient signet at the top left.
  section: (
    area:            (x: 0cm,     y: 4.73cm,  width: slide.width, height: 14.32cm),
    signet-backdrop: (x: 2.82cm,  y: 3.03cm,  width: 8.19cm,  height: 3.33cm),
    signet:          (x: 1.67cm,  y: 1.91cm,  width: 10.03cm, height: 5.72cm),
    title:           (x: 9.42cm,  y: 10.49cm, width: 22.91cm, height: 1cm),
    subline:         (x: 9.42cm,  y: 12.49cm, width: 22.91cm, height: 1cm),
  ),

  // --- Closing slide ("Schlussfolie") -------------------------------
  // Positions of the template: small white logo + address block on the
  // right. Note: closing.typ currently centers logo, message and web
  // address on the slide and only uses `logo.width` from here.
  // The other boxes are kept for re-enabling the original layout.
  closing: (
    // Own addition (currently unused): area on the left half for a
    // message such as "Vielen Dank für Ihre Aufmerksamkeit".
    message: (x: 1.5cm,   y: 7cm,     width: 14.5cm,  height: 7.15cm),
    logo:    (x: 17.82cm, y: 7cm,     width: 5.51cm,  height: 1.33cm),
    title:   (x: 17.63cm, y: 9.11cm,  width: 13.67cm, height: 1.33cm),
    contact: (x: 17.63cm, y: 11.8cm,  width: 13.67cm, height: 1.74cm),
    web:     (x: 17.63cm, y: 13.54cm, width: 13.67cm, height: 0.61cm),
  ),
)
