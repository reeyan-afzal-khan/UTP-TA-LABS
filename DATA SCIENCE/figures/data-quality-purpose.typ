#import "/.shared/typst/utp.typ": *

#canvas({
  let card = (..utpstep, text-width: 3.36, min-height: 1.46, inner-sep: 2mm, align: left,
    font: font("small", fill: navy))
  let check = (..card, draw: teal, fill: pale-teal)

  node((0, 0), [*Shared input* \ The same dataset], name: "data",
    ..card, text-width: 2.5, align: center)
  for (key, y, question, requirement, detail) in (
    ("a", 1.03, [Question A], [Requires a complete target.], [Is the target complete and reliable?]),
    ("b", -1.03, [Question B], [Requires reliable dates.], [Are the dates complete and valid?]),
  ) {
    node((4.6, y), [*#question* \ #requirement], name: "question-" + key, ..card)
    node((9.4, y), [*Quality check* \ #detail], name: "check-" + key, ..check)
  }

  coordinate("split", (2.22, 0))
  connect("data.east", "split", draw: teal, line-width: 0.9pt)
  for key in ("a", "b") {
    connect("split", "|-", "question-" + key + ".west", ..arr)
    connect("question-" + key, "check-" + key, ..arr)
  }
  circle-at("split", 1.2pt, fill: teal, draw: none)
})
