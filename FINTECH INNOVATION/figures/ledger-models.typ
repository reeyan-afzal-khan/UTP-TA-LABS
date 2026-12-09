#import "/.shared/typst/utp.typ": *

#canvas({
  let panel = (draw: mix(blue, 30%), fill: mix(pale-blue, 38%), rounded: 1.5mm, line-width: 0.6pt)
  let title-style = font("small", weight: "bold", fill: navy)
  let user = (..utpstep, draw: blue, fill: pale-blue, min-width: 2.4,
    min-height: 0.73, font: font("footnote", weight: "bold", fill: navy))
  let authority = (..user, min-width: 3.25, min-height: 1.12)
  let peer = (..utpnode, draw: teal, fill: pale-teal, min-size: 1.03,
    font: font("footnote", weight: "bold", fill: navy))

  rectangle((-6.70, -2.72), (-0.35, 2.79), ..panel)
  rectangle((0.35, -2.72), (6.70, 2.79), ..panel)
  node((-3.53, 2.32), [Central ledger], font: title-style)
  node((3.53, 2.32), [Distributed ledger], font: title-style)

  node((-3.53, 1.27), [User], name: "u1", ..user)
  node((-3.53, -0.04), [Authoritative ledger], name: "authority", ..authority)
  node((-3.53, -1.43), [User], name: "u2", ..user)
  connect("u1", "authority", ..utpptr)
  connect("u2", "authority", ..utpptr)

  for (name, pos) in (
    ("P1", (1.92, 1.37)), ("P2", (5.14, 1.37)),
    ("P3", (1.92, -1.28)), ("P4", (5.14, -1.28)),
  ) {
    node(pos, [#name], name: name, ..peer)
  }
  for (a, b) in (("P1", "P2"), ("P2", "P4"), ("P4", "P3"),
    ("P3", "P1"), ("P1", "P4"), ("P2", "P3")) {
    connect(a, b, ..arr)
  }
  node((3.53, -2.27), [Distributed copies + consensus rules],
    font: font("footnote", fill: muted))
})
