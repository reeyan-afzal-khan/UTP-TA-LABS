#import "/.shared/typst/utp.typ": *

#canvas({
  let card = (..utpstep, text-width: 2.82, min-height: 1.86, inner-sep: 1.6mm,
    font: font("footnote", fill: navy, family: "mono"))
  let stages = (
    ([Raw tweet], [\@united Flight \ cancelled AGAIN! \ http:/\/t.co/x]),
    ([Normalise], [user flight \ cancelled again! \ url]),
    ([Tokenise and filter], [user flight \ cancelled url]),
    ([Count terms], [cancelled:1 \ flight:1 url:1 \ user:1]),
  )
  for (index, (name, example)) in stages.enumerate() {
    let x = index * 3.73
    let accent = if index == 3 { (draw: teal, fill: pale-teal) } else { (:) }
    node((x, 1.20), name, font: font("small", weight: "bold", fill: navy), inner-sep: 0pt)
    node((x, 0), example, name: "step-" + str(index), ..card, ..accent)
    if index > 0 { connect("step-" + str(index - 1), "step-" + str(index), ..arr) }
  }
  for (index, detail) in ((1, [Replace handles and URLs. Lowercase.]),
      (2, [Drop stop words.]), (3, [Keep term counts.])) {
    node((index * 3.73, -1.14), detail, anchor: "north", text-width: 2.9,
      font: font("footnote", fill: muted), align: center, inner-sep: 0pt)
  }
})
