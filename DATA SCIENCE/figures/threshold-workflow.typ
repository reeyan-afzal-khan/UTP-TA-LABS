#import "/.shared/typst/utp.typ": *

#canvas({
  let card = (..utpstep, text-width: 2.82, min-height: 1.68, inner-sep: 1.6mm,
    font: font("footnote", fill: navy))
  let stages = (
    ([Model outputs], [Scores or \ probabilities], (:)),
    ([Choose cutoff], [Set the decision rule], (draw: orange, fill: pale-orange)),
    ([Class decisions], [Positive or negative], (:)),
    ([Measure errors], [Confusion matrix \ and costs], (draw: teal, fill: pale-teal)),
  )
  for (index, (title, detail, accent)) in stages.enumerate() {
    node((index * 3.73, 0), [*#title* \ #detail], name: "step-" + str(index), ..card, ..accent)
    if index > 0 { connect("step-" + str(index - 1), "step-" + str(index), ..arr) }
  }
})
