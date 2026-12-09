#import "/.shared/typst/utp.typ": *

#canvas({
  let title = font("small", weight: "bold", fill: navy)
  let entry = (..utpbox, min-width: 2.7, min-height: 0.7, inner-ysep: 1.4mm,
    font: font("footnote", weight: "semibold", fill: navy))
  let block-style = (..entry, draw: teal, fill: pale-teal)

  rectangle((0, -0.52), (3.8, 3.45), fill: mix(pale-blue, 55%), draw: mix(blue, 32%),
    rounded: 2mm, line-width: 0.5pt)
  node((1.9, 2.99), [Index block 7], font: title)
  node((6.05, 2.99), [Physical data blocks], font: title)
  for (index, block-id) in (12, 19, 31).enumerate() {
    let y = 2.13 - 1.0 * index
    let key = "entry" + str(index)
    let target = "block" + str(index)
    node((1.9, y), [Logical block #index], name: key, ..entry)
    node((6.05, y), [Block #block-id], name: target, ..block-style)
    connect(key, target, ..utparrow, shorten-start: 0.8pt, shorten-end: 0.8pt)
  }
})
