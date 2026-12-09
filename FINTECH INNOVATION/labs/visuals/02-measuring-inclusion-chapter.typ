#import "/.shared/typst/utp.typ": *

#labvisual[Recall the chapter model][
  #labgraphic[
    #canvas({
      let side = (draw: blue, fill: pale-blue, rounded: 2mm, text-width: 4.1,
        min-height: 3.25, align: left, inner-sep: 3mm, font: font("small", fill: navy))
      let center = (draw: navy, fill: navy, text: white, rounded: 2mm, text-width: 2.55,
        min-height: 1.35, align: center, font: font("small", weight: "bold"))
      node((0, 0), [#strong[Demand side] #parbreak() #v(3pt)small/volatile income #parbreak() distance #parbreak() missing documents #parbreak() low literacy #parbreak() distrust #parbreak() negative history], name: "d", ..side)
      node(right-of("d", 0.78), [FINANCIAL \
    EXCLUSION], name: "x", ..center)
      node(right-of("x", 0.78), [#strong[Supply side] #parbreak() #v(3pt)high branch cost #parbreak() legacy IT #parbreak() manual processes #parbreak() standardized products #parbreak() weak competition #parbreak() limited innovation],
        name: "s", ..side, draw: orange, fill: pale-orange)
      connect("d.east", "x.west", ..arr, draw: muted)
      connect("s.west", "x.east", ..arr, draw: muted)
    })
  ]
]
