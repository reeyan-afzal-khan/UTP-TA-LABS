#import "/.shared/typst/utp.typ": *

#canvas({
  let last = 12.85
  let center-x = last / 2
  let stages = ([Supplier], [Purchase], [Receive, \ store], [Manufacture], [Deliver], [Customer])
  let stage = (..utpstep, draw: blue, fill: pale-blue, text-width: 1.76,
    min-height: 1.04, inner-xsep: 1.4mm, font: font("footnote", weight: "bold", fill: navy))
  let label = font("footnote", fill: navy)
  let upper = 1.55
  let lower = -1.66

  for (i, name) in stages.enumerate() {
    node((i * last / 5, 0), name, name: "stage-" + str(i), ..stage)
    if i > 0 {
      connect("stage-" + str(i - 1), "stage-" + str(i), ..arr)
    }
  }
  node((center-x, -0.68), [*Materials* · physical goods move downstream], font: label, anchor: "north")

  connect((0, upper), (last, upper), ..utpptr, draw: muted,
    start: arrow-tip("Stealth", length: 2mm, line: widths.semithick))
  node((center-x, upper + 0.13), [*Information* · forecasts, orders, and status move both ways],
    font: label, anchor: "south")
  connect((last, lower), (0, lower), ..utpptr)
  node((center-x, lower - 0.13), [*Money* · payments move upstream], font: label, anchor: "north")
  for x in (0, last) {
    connect((x, upper), (x, 0.57), ..proclink)
    connect((x, -0.57), (x, lower), ..proclink)
  }
})
