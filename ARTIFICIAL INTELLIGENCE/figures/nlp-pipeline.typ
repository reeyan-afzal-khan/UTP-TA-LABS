#import "/.shared/typst/utp.typ": *

#canvas({
  let step = (..utpstep, text-width: 2.12, min-height: 2.0, inner-sep: 1.6mm,
    font: font("footnote", fill: navy))
  let stages = (
    ([Acquire], [Photos, audio \ and keyboard]),
    ([Normalise], [Case, punctuation \ and tokens]),
    ([Represent], [Counts, vectors \ and n-grams]),
    ([Model], [Classify, translate \ or search]),
    ([Evaluate], [Compare with \ references]),
  )
  for (index, (name, detail)) in stages.enumerate() {
    let accent = if index == 4 { (draw: teal, fill: pale-teal) } else { (:) }
    node((index * 3.05, 0), [*#name* \ #detail], name: "step-" + str(index), ..step, ..accent)
    if index > 0 { connect("step-" + str(index - 1), "step-" + str(index), ..arr) }
  }

  for (first, last, title, detail, accent) in (
    (0, 1, [Lab 6], [OCR, normalisation and measurement], blue),
    (2, 4, [Lab 7], [Bag of words, Naive Bayes and evaluation], teal),
  ) {
    let left-edge = (first * 3.05 - 1.22, -1.3)
    let right-edge = (last * 3.05 + 1.22, -1.3)
    connect(left-edge, right-edge, draw: mix(accent, 55%), line-width: 0.6pt)
    node(along(left-edge, right-edge), [*#title* \ #detail], anchor: "north", yshift: -2mm,
      font: font("footnote", fill: navy), align: center, inner-sep: 0pt)
  }
})
