#import "/.shared/typst/utp.typ": *

#labvisual[One address, two field changes][
  #labgraphic[
    #canvas({
      let record = (..utpstep, align: left, text-width: 3.45, min-height: 1.68,
        inner-xsep: 2.4mm, inner-ysep: 2mm, font: font("small", fill: navy))
      node((0, 0), [*Before* · `students[3]` \
        ID 1004 · Devi \
        Age 22 · Course IS], name: "before", ..record)
      node(right-of("before", 4.5), [*After* · `students[3]` \
        ID 1004 · Devi \
        Age 23 · Course CS], name: "after", ..record, draw: teal, fill: pale-teal)
      connect("before", "after", ..arr)

      let middle = along("before", "after", t: 50%)
      node(middle, [`selected->age = 23` \
        `selected->course = "CS"`],
        align: center, anchor: "south", yshift: 5pt, font: font("footnote", fill: navy))
      node(middle, [`selected = &students[3]` points to the original record. \
        The other four records stay unchanged.],
        align: center, anchor: "north", yshift: -31pt, font: font("footnote", fill: diagram-quiet))
    })
  ]
]
