#import "/.shared/typst/utp.typ": *

#utpcompactlabfigure[Advance only the cursor that supplies the output][
  #labgraphic[
    #canvas(compact: true, {
      for (vals, y, tag-v) in (((1, 4, 9), 0, "A"), ((2, 4, 7, 10), -1.15, "B"), ((3, 5), -2.3, "C")) {
        node((-0.7, y), [#tag-v], font: font("small", weight: "bold", fill: navy), anchor: "east")
        for (i, vv) in vals.enumerate() {
          let style = if i == 0 { utphot } else { utpcell }
          node((0.9 * i, y), [#vv], ..style, min-width: 0.85, min-height: 0.65)
        }
      }
      node((4.05, -1.13), [*Cursor decisions* \
        (1, 2, 3) → emit 1 from A \
        (4, 2, 3) → emit 2 from B \
        (4, 4, 3) → emit 3 from C \
        (4, 4, 5) → emit A’s 4 and keep B’s 4], ..utpbox,
        anchor: "west", align: left, text-width: 6.1, font: font("footnote", fill: navy))
      connect((1.35, -2.73), (1.35, -3.29), ..utparrow)
      for (i, vv) in (1, 2, 3, 4, 4, 5, 7, 9, 10).enumerate() {
        node((0.9 * i, -3.7), [#vv], ..utpdone, min-width: 0.85, min-height: 0.65)
      }
      node((3.6, -4.3), [Advance only the run that supplied the value. Keep both 4s. Skip exhausted runs so reads stay within their lengths.],
        font: font("footnote", fill: muted), anchor: "north", align: center, text-width: 11.5)
    })
  ]
]
