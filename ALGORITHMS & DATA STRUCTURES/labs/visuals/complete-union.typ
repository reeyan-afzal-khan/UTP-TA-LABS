#import "/.shared/typst/utp.typ": *

#labvisual[Separate fields versus one shared storage area][
  #labgraphic[
    #canvas({
      let section = (font: font("small", weight: "semibold", fill: navy), align: center)
      let field = (..utpstep, min-width: 2.8, min-height: 0.9, font: font("small", weight: "bold", fill: navy))
      let write = (..utpstep, text-width: 3.15, min-height: 1.36,
        inner-xsep: 2.2mm, inner-ysep: 1.8mm, font: font("small", fill: navy))

      node((3.65, 2.06), [Structure · Separate members], ..section)
      for (x, label) in ((0, [count]), (3.65, [reading]), (7.3, [grade])) {
        node((x, 1.18), label, ..field)
      }

      node((3.65, 0.12), [Union · Read the last-written member], ..section)
      node((0.4, -1.05), [`u.count = 42` \
        Read count: 42], name: "before", ..write)
      node((6.9, -1.05), [`u.reading = 3.75` \
        Read reading: 3.75], name: "after", ..write, draw: teal, fill: pale-teal)
      connect("before", "after", ..arr)
      node(along("before", "after"), [Same storage],
        anchor: "south", yshift: 4pt, font: font("footnote", fill: diagram-quiet))
    })
  ]
]
