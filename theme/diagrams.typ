// =============================================================
//  diagrams.typ – Simple building blocks for diagrams
//  (architecture, data flow, processes) in the university design.
//  Based on the package "fletcher" (downloaded automatically).
//
//  Usage:
//
//    #hs-diagram(
//      actor((0, 0), [Nutzer], name: <user>),
//      component((1, 0), [Web-App], name: <app>),
//      database((2, 0), [Datenbank], name: <db>),
//      flow(<user>, <app>, [HTTPS]),
//      flow(<app>, <db>, [SQL]),
//    )
//
//  Positions are grid cells (column, row): (0, 0) is top left,
//  (1, 0) one to the right, (0, 1) one below. Half steps like
//  (0.5, 1) are allowed.
//  `name: <...>` gives an element a name, so arrows can refer to it.
// =============================================================

#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge
#import "colors.typ": *
#import "fonts.typ": *

// --- Diagram -----------------------------------------------------------
// Wrapper around fletcher's `diagram` with the house style.
//   spacing:   distance between grid cells (column, row)
//   text-size: label size (default: list level 3 = 16 pt)
#let hs-diagram(spacing: (3cm, 2cm), text-size: font-size.level-3, ..elements) = {
  set text(font: font.family, weight: font.weight.light, size: text-size, fill: colors.text)
  diagram(
    spacing: spacing,
    node-stroke: 1pt + colors.text,
    edge-stroke: 1.2pt + colors.text,
    node-corner-radius: 4pt,
    node-inset: 0.35cm,
    mark-scale: 80%,
    ..elements,
  )
}

// --- Elements ------------------------------------------------------------

// Component / module / application (light box)
#let component(pos, label, name: none) = node(
  pos, label, name: name,
  fill: colors.footer,
  width: 3.5cm,
)

// Service / API / process (white box with red frame)
#let service(pos, label, name: none) = node(
  pos, label, name: name,
  fill: colors.background,
  stroke: 1.5pt + palette.red,
  shape: fletcher.shapes.pill,
  width: 3.5cm,
)

// Database / storage (cylinder)
#let database(pos, label, name: none) = node(
  pos, label, name: name,
  fill: palette.sand.lighten(60%),
  shape: fletcher.shapes.cylinder,
  width: 3cm,
  height: 1.8cm,
)

// User / actor / client (red circle, white text)
#let actor(pos, label, name: none) = node(
  pos, text(fill: colors.text-invert, weight: font.weight.regular, label), name: name,
  fill: palette.red,
  stroke: none,
  shape: fletcher.shapes.circle,
  inset: 0.25cm,
)

// External system, not part of your own system (dashed frame)
#let external(pos, label, name: none) = node(
  pos, label, name: name,
  fill: none,
  stroke: (paint: colors.text, thickness: 1pt, dash: "dashed"),
  width: 3.5cm,
)

// Decision in a process (diamond)
#let decision(pos, label, name: none) = node(
  pos, label, name: name,
  fill: palette.orange.lighten(70%),
  stroke: 1pt + palette.orange,
  shape: fletcher.shapes.diamond,
)

// Group / boundary around several elements, e.g. "Backend" or "Cloud".
//   members: positions or names of the elements inside the group
//   label:   group name
//   at:      grid position of the group name (it becomes part of the
//            group), e.g. a free cell above the members: (1.5, 0.4)
//            none → no name shown
#let group(members, label, at: none, name: none, color: palette.navy) = {
  let title-name = if at != none { std.label("hs-group-" + repr(at)) }
  let parts = ()
  if at != none {
    parts.push(node(
      at,
      text(size: font-size.level-4, weight: font.weight.bold, fill: color, upper(label)),
      name: title-name,
      stroke: none,
      fill: none,
      inset: 0.1cm,
    ))
  }
  parts.push(node(
    enclose: if at != none { (..members, title-name) } else { members },
    name: name,
    fill: color.lighten(92%),
    stroke: (paint: color, thickness: 1pt, dash: "dotted"),
    inset: 0.4cm,
    corner-radius: 8pt,
  ))
  parts
}

// --- Arrows --------------------------------------------------------------
//   from, to: position or name of an element
//   label:    optional text on the arrow
//   bend:     curve, e.g. 20deg or -20deg
// Arrows are labeled on the left side; use `side: right` to switch.

// Internal helper: builds an arrow; the label is optional.
#let _arrow(from, to, marks, args, bend, side, ..style) = edge(
  from, to, marks,
  label: args.pos().at(0, default: none),
  label-side: side,
  bend: bend,
  ..style,
)

// Synchronous call / data flow in one direction
//   #flow(<app>, <db>)   or   #flow(<app>, <db>, [SQL])
#let flow(from, to, ..label, bend: 0deg, side: left) = _arrow(
  from, to, "-|>", label, bend, side,
)

// Asynchronous message / event (dashed)
#let async-flow(from, to, ..label, bend: 0deg, side: left) = _arrow(
  from, to, "-|>", label, bend, side, dash: "dashed",
)

// Two-way communication
#let both-ways(from, to, ..label, bend: 0deg, side: left) = _arrow(
  from, to, "<|-|>", label, bend, side,
)

// Plain connection without direction
#let link-line(from, to, ..label, bend: 0deg, side: left) = _arrow(
  from, to, "-", label, bend, side,
)
