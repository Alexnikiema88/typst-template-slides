// =============================================================
//  diagrams/architecture.typ – Example: architecture diagram
//
//  1. In Typst slides:
//       #import "diagrams/architecture.typ": architecture
//       #content-slide(title: [Architektur])[ #align(center, architecture) ]
//
//  2. For PowerPoint, export as SVG (or PNG) in the project folder:
//       typst compile --root . diagrams/architecture.typ architecture.svg
//       typst compile --root . --ppi 300 diagrams/architecture.typ architecture.png
// =============================================================

#import "../theme/lib.typ": *

#let architecture = hs-diagram(
  actor((0, 1), [Nutzer], name: <user>),

  group((<web>, <api>, <worker>), [Backend], at: (1, 0.45)),
  component((1, 1), [Web-App], name: <web>),
  service((2, 1), [REST-API], name: <api>),
  service((2, 2), [Worker], name: <worker>),

  database((3, 1), [Datenbank], name: <db>),
  external((3, 0), [Login (SSO)], name: <sso>),

  flow(<user>, <web>, [HTTPS]),
  flow(<web>, <api>, [JSON]),
  flow(<api>, <db>, [SQL]),
  both-ways(<api>, <sso>, [OAuth], bend: 20deg, side: right),
  async-flow(<api>, <worker>, [Job]),
  flow(<worker>, <db>, side: right),
)

// --- Standalone page for export (ignored when imported) ---------------
#set page(width: auto, height: auto, margin: 0.5cm, fill: none)
#architecture
