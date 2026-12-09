#import "/.shared/typst/utp.typ": *

#utpcompactlabfigure[The heap shrinks while the sorted suffix grows][
  #labgraphic[
    #canvas(compact: true, {
      let states = (
        ((37, 29, 14, 10, 13), 5, [Active prefix: 5 · Sorted suffix: 0]),
        ((29, 13, 14, 10, 37), 4, [Active prefix: 4 · Sorted suffix: 1]),
        ((14, 13, 10, 29, 37), 3, [Active prefix: 3 · Sorted suffix: 2]),
        ((10, 13, 14, 29, 37), 0, [Finished in ascending order]),
      )
      for (row, (values, active, label)) in states.enumerate() {
        let y = -1.05 * row
        for (column, value) in values.enumerate() {
          let style = if column < active { utpcell } else { utpdone }
          node((1.0 * column, y), [#value], ..style, min-width: 0.95, min-height: 0.68)
        }
        node((5.1, y), label, font: font("small", weight: if active == 0 { "semibold" } else { "regular" },
          fill: if active == 0 { navy } else { muted }), anchor: "west")
      }
    })
  ]
]
