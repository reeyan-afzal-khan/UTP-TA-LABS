#import "/.shared/typst/utp.typ": *

#labvisual[Recall the chapter model][
  #labgraphic[
    #canvas({
      let box-style = (draw: blue, fill: pale-blue, rounded: 1.5mm, min-width: 3.05, min-height: 1.55,
        inner-xsep: 2mm, inner-ysep: 2mm, align: center, font: font("footnote", fill: navy))
      node((0, 0), [*1. Define meaning* \
    rows, keys, units, timing], name: "meaning", ..box-style)
      node(right-of("meaning", 0.62), [*2. Apply fixed rules* \
    parse, standardize, validate], name: "rules", ..box-style)
      node(right-of("rules", 0.62), [*3. Split honestly* \
    groups, time, population], name: "split", ..box-style)
      node(right-of("split", 0.62), [*4. Learn preparation* \
    from training data only], name: "learn", ..box-style, draw: teal, fill: pale-teal)
      connect("meaning", "rules", ..arr)
      connect("rules", "split", ..arr)
      connect("split", "learn", ..arr)
    })
  ]
]
