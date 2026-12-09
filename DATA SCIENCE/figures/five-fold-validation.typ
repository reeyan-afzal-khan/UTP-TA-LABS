#import "/.shared/typst/utp.typ": *

#canvas({
  let fold = (..utpstep, line-width: 0.5pt, rounded: 1mm,
    min-width: 2.13, min-height: 0.63, inner-sep: 1mm, font: font("footnote", fill: navy))
  let validate = (..fold, draw: teal, fill: pale-teal,
    font: font("footnote", weight: "bold", fill: navy))
  let heading = (font: font("footnote", weight: "bold", fill: navy), inner-sep: 0pt)

  node((-1.47, 0.72), [Run], ..heading)
  for column in range(5) {
    node((column * 2.45, 0.72), [Fold #(column + 1)], ..heading)
  }
  for row in range(5) {
    let y = -row * 0.83
    node((-1.47, y), [#(row + 1)], ..heading)
    for column in range(5) {
      if row == column {
        node((column * 2.45, y), [Validate], ..validate)
      } else {
        node((column * 2.45, y), [Train], ..fold)
      }
    }
  }
  node((4.76, -4.0), [Each run uses four training folds and one held-out validation fold.],
    font: font("footnote", fill: muted), inner-sep: 0pt)
})
