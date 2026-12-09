#import "/.shared/typst/utp.typ": *

#canvas({
  let cell = (..utpbox, rounded: 1.5mm, min-height: 0.68, inner-xsep: 2mm, inner-ysep: 1mm,
    font: font("footnote", fill: navy))
  let private = (..cell, min-width: 2.18)
  let shared = (..cell, min-width: 2.65)
  let writable = (..shared, draw: orange, fill: pale-orange)
  let title = font("small", weight: "bold", fill: navy)
  let note = font("footnote", fill: muted)

  rectangle((0, 0), (13, 4.1), draw: mix(blue, 32%), fill: mix(pale-blue, 24%),
    line-width: 0.6pt, rounded: 2mm)
  node((0.26, 3.92), [One process], anchor: "north-west", font: title)
  connect((4.15, 0.45), (4.15, 3.36), draw: mix(blue, 32%), line-width: 0.5pt)
  node((2.08, 3.05), [Shared by all threads], font: title)
  node((2.08, 2.37), [Code (text)], ..shared)
  node((2.08, 1.48), [Globals], ..writable)
  node((2.08, 0.59), [Heap], ..writable)

  node((8.56, 3.05), [Private to each thread], font: title)
  for (i, x) in (5.8, 8.56, 11.32).enumerate() {
    node((x, 2.34), [Thread #(i + 1)], font: font("footnote", weight: "semibold", fill: navy))
    node((x, 1.55), [Stack], ..private)
    node((x, 0.65), [Registers], ..private)
  }
  node((6.5, -0.24), [
    Globals and heap are shared writable memory. Writing to the same global without a mutex
    can cause a data race, and the result depends on thread scheduling.
  ], font: note, anchor: "north", text-width: 12.0, align: center)
})
