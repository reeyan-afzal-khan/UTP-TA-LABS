#import "/.shared/typst/utp.typ": *

#canvas({
  let party = (..utpstep, draw: blue, fill: pale-blue, text-width: 2.65,
    min-height: 1.32, inner-xsep: 2.2mm, font: font("small", fill: navy))
  let bank = (..party, draw: teal, fill: pale-teal)
  let return-flow = (..arr, draw: muted)
  let label = font("footnote", fill: navy)

  node((0, 0), [*Savers* \ deposits], name: "saver", ..party)
  node((5.28, 0), [*Traditional bank* \ intermediary], name: "bank", ..bank)
  node((10.56, 0), [*Borrowers* \ loans], name: "borrower", ..party)

  let upper(port) = (rel: (0, 0.25), to: port)
  let lower(port) = (rel: (0, -0.28), to: port)
  connect(upper("saver.east"), upper("bank.west"), ..arr)
  connect(upper("bank.east"), upper("borrower.west"), ..arr)
  node((2.64, 0.36), [funds], font: label, anchor: "south")
  node((7.92, 0.36), [credit], font: label, anchor: "south")

  connect(lower("bank.west"), lower("saver.east"), ..return-flow)
  connect(lower("borrower.west"), lower("bank.east"), ..return-flow)
  node((2.64, -0.40), [interest], font: label, anchor: "north")
  node((7.92, -0.40), [interest + \ repayment], font: label, anchor: "north", align: center)
})
