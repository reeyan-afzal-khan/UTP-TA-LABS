#import "/.shared/typst/utp.typ": *

#utpcompactlabfigure[One undirected graph, two stored directions per edge][
  #labgraphic[
    #canvas(compact: true, {
      node((0, 1), [A], name: "A", font: font("small"), ..utpnode)
      node((2, 1), [B], name: "B", font: font("small"), ..utpnode)
      node((0, -1), [C], name: "C", font: font("small"), ..utpnode)
      node((2, -1), [D], name: "D", font: font("small"), ..utpnode)
      node((4, 0), [E], name: "E", font: font("small"), ..utpnode)
      for (u, w) in (("A", "B"), ("A", "C"), ("A", "D"), ("B", "D"), ("B", "E"), ("C", "D"), ("D", "E")) {
        connect(u, w, ..utpedge, draw: muted)
      }
      node((8.45, 2.55), [Adjacency list], font: font("small", weight: "bold", fill: navy))
      for (r, (vertex, neighbours)) in (("A", "B, C, D"), ("B", "A, D, E"), ("C", "A, D"), ("D", "A, B, C, E"), ("E", "B, D")).enumerate() {
        let y = 1.75 - 0.91 * r
        node((6.05, y), [#vertex], name: "x" + str(r), ..utpnode, min-size: 0.62)
        node((8.45, y), [#neighbours], name: "y" + str(r), ..utpbox, min-width: 3.2, min-height: 0.66, inner-sep: 2pt)
        connect("x" + str(r), "y" + str(r), ..utparrow)
      }
      node((1.8, -1.78), [7 graph edges], font: font("footnote", fill: muted), anchor: "north")
      node((8.45, -2.35), [14 neighbour entries], font: font("footnote", fill: muted), anchor: "north")
    })
  ]
]
