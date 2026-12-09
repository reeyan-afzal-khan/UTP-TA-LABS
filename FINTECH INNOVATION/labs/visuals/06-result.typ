#import "/.shared/typst/utp.typ": *

#labvisual[Tampering changes a hash; it does not repair the next link][
  #labgraphic[
    #canvas({
      let block-card = (..utpstep, draw: blue, fill: pale-blue, font: font("small", fill: navy),
        text-width: 2.65, min-height: 1.95, inner-sep: 1.8mm)
      node((0, 0), [*Block 0* \
    previous: zeros \
    hash: $H_0$], name: "a", ..block-card)
      node(right-of("a", 0.66), [*Block 1* \
    previous: $H_0$ \
    hash: $H_1$], name: "b", ..block-card)
      node(right-of("b", 0.66), [*Block 2 changed* \
    previous: $H_1$ \
    new hash: $H'_2$], name: "c", ..block-card, draw: orange, fill: pale-orange)
      node(right-of("c", 0.66), [*Block 3* \
    stored previous: $H_2$ \
    $H_2 != H'_2$], name: "d", ..block-card)
      connect("a", "b", ..arr)
      connect("b", "c", ..arr)
      connect("c", "d", ..arr, draw: orange)
    })
  ]
]
