// =============================================================
//  main.typ – Example presentation
//  Only content lives here; the design is in theme/.
//  Compile:  typst watch main.typ
// =============================================================

#import "theme/lib.typ": *
#import "diagrams/architecture.typ": architecture
#import "diagrams/dataflow.typ": dataflow

#show: hs-theme.with(
  lang: "de",                       // "de" or "en"
  title: [Anleitung Folienmaster Typst],
  short-title: [Folienmaster Typst],  // footer (optional)
  subtitle: [Hochschule für angewandte Wissenschaften Coburg],
  author: [Max Mustermann],
  date: datetime.today(),
)

// --- Title slide (data from hs-theme) --------------------------------
#title-slide()

// --- Content ----------------------------------------------------------
#content-slide(title: [Titel und Inhalt])[
  Ein Einstiegstext mit einer *Hervorhebung* und einem Link:
  #link("https://www.hs-coburg.de")[www.hs-coburg.de]

  - Erste Ebene
    - Zweite Ebene
      - Dritte Ebene
  - Noch ein Punkt
]

#two-column-slide(title: [Zwei Inhalte])[
  Linke Spalte: Text, Liste oder Bild.
][
  Rechte Spalte: Text, Liste oder Bild.
]

#compare-slide(
  title: [Vergleich],
  left-heading: [Typst],
  right-heading: [PowerPoint],
)[
  - Textbasiert
  - Versionierbar mit Git
][
  - Grafischer Editor
  - Weit verbreitet
]

// --- Diagrams (defined in diagrams/, also exportable for PowerPoint) ---
#content-slide(title: [Architektur])[
  #align(center + horizon, architecture)
]

#content-slide(title: [Datenfluss])[
  #align(center + horizon, dataflow)
]

// --- Section and chapter slides --------------------------------------
#section-slide(title: [Zwischentitel], subline: [Subline hinzufügen])

#chapter-slide(title: [Kapitelfolie], subline: [Text hinzufügen])

#chapter-image-slide(
  title: [Titel mit Bild],
  subline: [Text hinzufügen],
  photo: images.campus,            // or your own: path("assets/images/…")
)

#content-slide(title: [Nur Titel])[]

#blank-slide[
  #align(center + horizon)[Leere Folie – Platz für ein großes Bild oder Diagramm]
]

// --- Closing slide ----------------------------------------------------
// Default: "Vielen Dank für Ihre Aufmerksamkeit". Your own text:
#closing-slide(
  message: [Vielen Dank für Ihre Aufmerksamkeit],
  subline: [Fragen und Diskussion],
)
