#import "/.shared/typst/utp.typ": *

#canvas({
  let input = (..utpstep, min-width: 1.54, min-height: 0.72, font: font("small", fill: navy))
  let cell = (..input, min-width: 1.9, min-height: 1.1, font: font("small", weight: "bold", fill: navy))
  let result = (..input, draw: teal, fill: pale-teal, min-width: 1.9)

  for (time, x) in ((1, 0), (2, 3.0), (3, 6.0), (24, 11.5)) {
    node((x, 0), [LSTM], name: "cell-" + str(time), ..cell)
    node((x, -1.65), [$x_(#(time))$], name: "input-" + str(time), ..input)
    connect("input-" + str(time), "cell-" + str(time), ..arr)
  }
  for time in (1, 2) {
    let from = "cell-" + str(time) + ".east"
    let to = "cell-" + str(time + 1) + ".west"
    connect(from, to, ..arr)
    node(along(from, to), [state], anchor: "south", yshift: 1.8mm,
      font: font("footnote", fill: muted), inner-sep: 0pt)
  }
  connect("cell-3.east", (8.18, 0), ..arr)
  node((8.75, 0), [$dots.c$], font: font("Large", fill: muted), inner-sep: 0pt)
  connect((9.35, 0), "cell-24.west", ..arr)

  node((11.5, 1.62), [$hat(y)_25$], name: "prediction", ..result)
  connect("cell-24.north", "prediction.south", ..arr)
  node((5.75, -2.42), [One input per hour. The same cell weights handle all 24 steps. \
    The final state predicts the next hour.], font: font("footnote", fill: muted),
    anchor: "north", align: center, inner-sep: 0pt)
})
