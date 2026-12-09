#import "/.shared/typst/utp.typ": *

#labvisual[Build each output cell with the same inner loop][
  #labgraphic[
    #canvas(cell: (0.89, 0.62), {
      let states = (
        (-3.15, 0, [Row 0 · Column 0], (58, none, none, none), 0, [$1(7) + 2(9) + 3(11) = 58$]),
        (3.15, 0, [Row 0 · Column 1], (58, 64, none, none), 1, [$1(8) + 2(10) + 3(12) = 64$]),
        (-3.15, -2.62, [Row 1 · Column 0], (58, 64, 139, none), 2, [$4(7) + 5(9) + 6(11) = 139$]),
        (3.15, -2.62, [Row 1 · Column 1], (58, 64, 139, 154), 3, [$4(8) + 5(10) + 6(12) = 154$]),
      )

      for (x, y, index, values, active, equation) in states {
        draw.scope({
          draw.translate((x, y))
          node((0, 1.04), index, font: font("small", weight: "semibold", fill: navy))
          for (i, (xx, yy)) in ((-0.48, 0.34), (0.48, 0.34), (-0.48, -0.34), (0.48, -0.34)).enumerate() {
            let value = values.at(i)
            let style = if i == active { utphot } else if value == none { utpdim } else { utpdone }
            node((xx, yy), if value == none { [–] } else { [#value] }, ..style)
          }
          node((0, -1.06), equation, font: font("small", fill: navy))
        })
      }
      node((0, -4.31), [`i` is the row of A · `j` is the column of B · `t` is the shared index \
        Reset the sum before computing each cell.],
        font: font("footnote", fill: diagram-quiet), align: center, anchor: "north")
    })
  ]
]
