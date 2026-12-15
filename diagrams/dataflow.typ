// =============================================================
//  diagrams/dataflow.typ – Example: data flow / pipeline
//  Use like diagrams/architecture.typ.
// =============================================================

#import "../theme/lib.typ": *

#let dataflow = hs-diagram(
  spacing: (2.5cm, 1.5cm),
  external((0, 0), [Sensoren], name: <src>),
  component((1, 0), [Erfassung], name: <ingest>),
  decision((2, 0), [gültig?], name: <check>),
  component((3, 0), [Auswertung], name: <analyze>),
  database((3, 1), [Archiv], name: <store>),
  component((2, 1), [Fehlerlog], name: <err>),

  flow(<src>, <ingest>, [Rohdaten]),
  flow(<ingest>, <check>),
  flow(<check>, <analyze>, [ja]),
  flow(<check>, <err>, [nein], side: right),
  flow(<analyze>, <store>),
)

#set page(width: auto, height: auto, margin: 0.5cm, fill: none)
#dataflow
