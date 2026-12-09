#import "/.shared/typst/utp.typ": *

#labvisual[Recall the chapter model][
  #labgraphic[
    #canvas({
      let n = (shape: "circle", draw: blue, fill: pale-blue, min-size: 0.7, inner-sep: 1pt, font: font("footnote", fill: navy))
      let h-style = (..n, draw: teal, fill: pale-teal)
      let o = (..n, draw: orange, fill: pale-orange)
      let e = (draw: mix(muted, 45%), line-width: widths.thin)
      for (i, y) in ((1, 1.8), (2, 0.6), (3, -0.6), (4, -1.8)) {
        node((0, y), [$x_(#(i))$], name: "x" + str(i), ..n)
      }
      for (j, y) in ((1, 2.15), (2, 1.075), (3, 0), (4, -1.075), (5, -2.15)) {
        node((3.15, y), [], name: "h" + str(j), ..h-style)
      }
      for (k, y) in ((1, 1.25), (2, 0), (3, -1.25)) {
        node((6.3, y), [], name: "g" + str(k), ..h-style)
      }
      node((9.45, 0), [$hat(y)$], name: "out", ..o)
      for i in range(1, 5) {
        for j in range(1, 6) {
          connect("x" + str(i), "h" + str(j), ..e)
        }
      }
      for j in range(1, 6) {
        for k in range(1, 4) {
          connect("h" + str(j), "g" + str(k), ..e)
        }
      }
      for k in range(1, 4) {
        connect("g" + str(k), "out", ..e)
      }
      let label = (font: font("footnote", fill: muted), anchor: "north", align: center)
      node((0, -2.78), [Inputs], ..label)
      node((3.15, -2.78), [Hidden layer 1 \ 5 weighted sums with ReLU], ..label)
      node((6.3, -2.78), [Hidden layer 2], ..label)
      node((9.45, -2.78), [Output], ..label)
    })
  ]
]
