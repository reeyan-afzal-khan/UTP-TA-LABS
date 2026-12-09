#import "/.shared/typst/utp.typ": *

#labvisual[Recall the chapter model][
  #labgraphic[
    #canvas({
      let b = (draw: blue, fill: pale-blue, rounded: 2mm, text-width: 2.65,
        min-height: 1.65, align: center, inner-sep: 2mm, font: font("small", fill: navy))
      node((0, 0), [*Reactive* \
    “show my balance”], name: "a", ..b)
      node(right-of("a", 0.66), [*Contextual* \
    “show my spending”], name: "b", ..b)
      node(right-of("b", 0.66), [*Predictive* \
    “warn me early”], name: "c", ..b)
      node(right-of("c", 0.66), [*Assistive* \
    “help me act”], name: "d", ..b, draw: teal, fill: pale-teal)
      connect("a", "b", ..arr)
      connect("b", "c", ..arr)
      connect("c", "d", ..arr)
    })
  ]
]
