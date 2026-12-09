#import "/.shared/typst/utp.typ": *

#canvas({
  let panel = (draw: mix(blue, 31%), fill: mix(pale-blue, 28%), rounded: 1.5mm, line-width: 0.6pt)
  let station = (..utpstep, draw: blue, fill: pale-blue, min-width: 0.92, min-height: 0.62,
    font: font("footnote", fill: navy), inner-sep: 1.5pt)
  let switching = (..station, draw: teal, fill: pale-teal)
  let path = (draw: teal, line-width: 0.9pt)
  let label = font("footnote", weight: "bold", fill: navy)
  let visible = mix(teal, 70%, other: navy)

  for (i, (title, outcome, color)) in (
    ([On the endpoint], [Conversation visible], visible),
    ([On an unrelated port], [Conversation absent], red),
    ([On a mirrored port], [Copy visible], visible),
  ).enumerate() {
    let x = i * 4.72
    let a = "pc1-" + str(i)
    let s = "sw-" + str(i)
    let b = "pc2-" + str(i)
    let c = "capture-" + str(i)

    rectangle((x, -1.34), (x + 4.45, 1.90), ..panel)
    node((x + 2.225, 1.53), title, font: label)
    node((x + 0.76, 0.73), [PC1], name: a, ..station)
    node((x + 2.225, 0.73), [SW], name: s, ..switching)
    node((x + 3.69, 0.73), [PC2], name: b, ..station)
    connect(a, s, ..path)
    connect(s, b, ..path)
    if i == 0 {
      node((x + 1.04, -0.35), [Capture], name: c, ..station, min-width: 1.48, fill: white)
      connect(a + ".south", "|-", c + ".west", ..proclink)
    } else {
      node((x + 2.225, -0.35), [Capture at PC3], name: c, ..station, fill: white)
      connect(s, c, ..(if i == 2 { (..arr, dash: "dashed") } else { proclink }))
    }
    node((x + 2.225, -0.99), outcome, font: font("footnote", weight: "bold", fill: color))
  }
})
