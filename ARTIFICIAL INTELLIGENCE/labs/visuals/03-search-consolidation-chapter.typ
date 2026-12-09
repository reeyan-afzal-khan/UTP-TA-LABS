#import "/.shared/typst/utp.typ": *

#labvisual[Recall the chapter model][
  #labgraphic[
    #canvas({
      let box-style = (draw: blue, fill: pale-blue, rounded: 2mm, min-width: 2.7, min-height: 0.9, align: center, font: font("small", weight: "bold", fill: navy))
      let policy = (draw: mix(orange, 70%, other: black), fill: pale-orange, rounded: 1.5mm, min-width: 1.8, min-height: 0.72, align: center, font: font("script", weight: "bold", fill: mix(orange, 85%, other: black)))
      let arr = (line-width: widths.thick, draw: teal, end: arrow-tip("Stealth", length: 2mm, line: widths.thick))
      node((0, 0), [State \
    representation], name: "state", ..box-style)
      node((3.65, 0), [Successor \
    function], name: "succ", ..box-style)
      node((7.3, 0), [Frontier \
    policy], name: "frontier", ..box-style)
      node((10.95, 0), [Goal test \
    and result], name: "result", ..box-style)
      connect("state", "succ", ..arr)
      connect("succ", "frontier", ..arr)
      connect("frontier", "result", ..arr)
      for (x, label) in ((2.9, [BFS: depth]), (5.1, [DFS: recency]), (7.3, [UCS: $g$]), (9.5, [GBFS: $h$]), (11.7, [A\*: $g+h$])) {
        node((x, -2.2), label, ..policy)
        connect((x, -1.38), (x, -1.84), draw: teal)
      }
      connect((2.9, -1.38), (11.7, -1.38), draw: teal)
      connect((7.3, -1.38), "frontier.south", ..arr)
      node((7.3, -2.9), [Swap the policy to change the algorithm], font: font("small", fill: muted))
    })
  ]
]
