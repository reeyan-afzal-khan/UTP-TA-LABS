#import "/.shared/typst/utp.typ": *

#canvas({
  let card = (..utpstep, text-width: 2.12, min-height: 2.25, inner-sep: 1.6mm,
    font: font("footnote", fill: navy))
  let stages = (
    ([Raw table], [Original records \ and variables]),
    ([Select and filter], [Relevant rows \ and columns]),
    ([Create features], [Interpretable \ derived variables]),
    ([Aggregate], [Summaries at \ the required grain]),
    ([Analysis table], [Evidence for \ the question]),
  )
  for (index, (title, detail)) in stages.enumerate() {
    let accent = if index == 4 { (draw: teal, fill: pale-teal) } else { (:) }
    node((index * 3.05, 0), [*#title* \ #detail], name: "step-" + str(index), ..card, ..accent)
    if index > 0 { connect("step-" + str(index - 1), "step-" + str(index), ..arr) }
  }
})
