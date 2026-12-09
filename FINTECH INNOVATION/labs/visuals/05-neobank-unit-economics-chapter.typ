#import "/.shared/typst/utp.typ": *

#labvisual[Recall the chapter model][
  #labgraphic[
    #canvas({
      let b = (draw: blue, fill: pale-blue, rounded: 2mm, text-width: 2.65,
        min-height: 1.4, align: center, inner-sep: 2mm, font: font("small", weight: "bold", fill: navy))
      node((0, 0), [Modern modular \
    technology], name: "a", ..b)
      node(right-of("a", 0.66), [Lower servicing \
    cost], name: "b", ..b)
      node(right-of("b", 0.66), [Fast product and \
    CX iteration], name: "c", ..b)
      node(right-of("c", 0.66), [Scale + customer \
    engagement], name: "d", ..b, draw: teal, fill: pale-teal)
      connect("a", "b", ..arr)
      connect("b", "c", ..arr)
      connect("c", "d", ..arr)
    })
  ]
]
