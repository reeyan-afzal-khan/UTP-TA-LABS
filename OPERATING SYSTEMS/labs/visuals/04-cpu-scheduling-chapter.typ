#import "/.shared/typst/utp.typ": *

#labvisual[Read the CPU timeline][
  #labgraphic[
    #canvas(x: 1.24cm, {
      for (start, end, process, edge, tint) in (
        (0, 5, [P1], blue, pale-blue),
        (5, 8, [P2], teal, pale-teal),
        (8, 9, [P3], muted, pale-gray),
      ) {
        rectangle((start, 0), (end, 0.91), fill: tint, draw: edge, line-width: 0.55pt)
        node(((start + end) / 2, 0.455), process, font: font("small", weight: "bold", fill: navy))
      }
      for x in (0, 5, 8, 9) {
        connect((x, 0), (x, -0.25), draw: muted)
        node((x, -0.3), [#x], font: font("footnote", fill: muted), anchor: "north")
      }
      node((4.5, -0.9), [CPU time], font: font("footnote", fill: muted), anchor: "north")
    })
  ]
]
