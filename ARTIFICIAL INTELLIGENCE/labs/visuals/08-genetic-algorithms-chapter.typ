#import "/.shared/typst/utp.typ": *

#labvisual[Recall the chapter model][
  #labgraphic[
    #canvas({
      let b = (draw: blue, fill: pale-blue, rounded: 2mm, min-width: 2.13, min-height: 0.96, align: center, font: font("small", fill: navy))
      let arr = (line-width: widths.thick, draw: teal, end: arrow-tip("Stealth", length: 2mm, line: widths.thick))
      node((0, 0), [Population], name: "p", ..b)
      node((2.78, 0), [Evaluate \
    fitness], name: "fit", ..b)
      node((5.56, 0), [Select \
    parents], name: "sel", ..b)
      node((8.34, 0), [Crossover], name: "cross", ..b)
      node((11.12, 0), [Mutation], name: "mut", ..b)
      node((5.56, -3.15), [New generation \
    \= elites + children], name: "rep", ..b, min-width: 3.1, fill: pale-teal, draw: green)
      connect("p", "fit", ..arr)
      connect("fit", "sel", ..arr)
      connect("sel", "cross", ..arr)
      connect("cross", "mut", ..arr)
      connect("mut.south", "|-", "rep.east", ..arr)
      connect("rep.west", "-|", "p.south", ..arr)
      connect("fit.south", (2.78, -1.35), "-|", "rep.north", ..arr, draw: green, dash: "dashed")
      node((4, -1.55), [Best few copied unchanged \
    (elitism)], font: font("small"), ..utplabel, text: green, anchor: "north", align: center)
    })
  ]
]
