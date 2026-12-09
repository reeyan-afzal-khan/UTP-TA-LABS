#import "/.shared/typst/utp.typ": *

#labvisual[Recall the chapter model][
  #labgraphic[
    #canvas({
      let card = (draw: blue, fill: pale-blue, rounded: 1.5mm, line-width: 0.6pt,
        text-width: 2.65, min-height: 1.6, inner-xsep: 2mm, inner-ysep: 2mm,
        align: center, font: font("footnote", fill: navy))
      let result = (..card, draw: teal, fill: pale-teal)
      let heldout = (..card, draw: orange, fill: pale-orange)
      let test-color = mix(orange, 84%, other: black)
      let targets = (..arr, draw: test-color, dash: "dashed")

      node((0, 0), [*Available data* \ Features and target before splitting], name: "all", ..result)
      node((3.65, 1.13), [*Training partition* \ Learn model parameters], name: "train", ..card)
      node((3.65, -1.13), [*Test partition* \ Hold out from fitting], name: "test", ..heldout)
      node((7.3, 1.13), [*Fit and freeze* \ Fix the model and preprocessing], name: "model", ..card)
      node((7.3, -1.13), [*Test features* \ Apply frozen preprocessing only], name: "features", ..heldout)
      node((10.95, 1.13), [*Test predictions* \ Use the fixed model on test features], name: "pred", ..result)
      node((10.95, -1.13), [*Evaluate* \ MAE, RMSE, and residual diagnostics], name: "eval", ..result)

      coordinate("split", (1.825, 0))
      connect("all.east", "split", draw: teal, line-width: 0.9pt)
      circle-at("split", 1.2pt, fill: teal, draw: none)
      connect("split", "|-", "train.west", ..arr)
      connect("split", "|-", "test.west", ..arr)
      connect("train.east", "model.west", ..arr)
      connect("test.east", "features.west", ..arr)
      connect("model.east", "pred.west", ..arr)
      connect("features.north-east", "pred.south-west", ..arr)
      connect("pred.south", "eval.north", ..arr)
      connect("test.south", (3.65, -2.4), (10.95, -2.4), "eval.south", ..targets)
      node((7.3, -2.76), [Held-out targets], font: font("footnote", weight: "semibold", fill: test-color))
    })
  ]
]
