// Drawing vocabulary for the Git book: commits, branch labels, HEAD and the
// four places work lives. Chapters import it beside utp.typ:
//   #import "../figures/git-figures.typ": *
// Time runs left to right; a line joins each commit to its parent.
#import "/.shared/typst/utp.typ": *

#let graph-line = mix(navy, 70%)
#let graph-muted = mix(navy, 65%, other: muted)
#let graph-active = mix(teal, 65%, other: navy)
#let graph-current = mix(orange, 72%, other: navy)

// Commits: a small circle holding a letter. `new` marks what a command just
// made, `merge` a commit with two parents, `dim` a commit nothing points to.
#let gcommit = (shape: "circle", draw: graph-line, fill: white, min-size: 7mm, line-width: 0.7pt,
  font: font("script", weight: "bold", fill: navy), inner-sep: 0.5pt)
#let gnew = (..gcommit, draw: graph-active, fill: pale-teal, line-width: 1.05pt)
#let gmerge = (..gcommit, draw: navy, fill: pale-blue, line-width: 1.15pt)
#let gdim = (..gcommit, draw: muted, fill: pale-gray, font: font("script", fill: graph-muted), dash: "dashed")
#let gbad = (..gcommit, draw: red, fill: pale-red, line-width: 1.05pt)
#let ggood = (..gcommit, draw: graph-active, fill: pale-teal, line-width: 1.05pt)

// Commit ancestry runs left to right.
#let gparent = (draw: graph-line, line-width: 0.75pt)
#let gparentdim = (draw: muted, line-width: 0.65pt, dash: "dashed")

// Labels: a branch, HEAD, and a remote-tracking note such as origin/main.
#let gbranch = (draw: graph-active, fill: pale-teal, rounded: 0.8mm, inner-sep: 2pt, line-width: 0.6pt,
  font: font("script", weight: "bold", fill: navy))
#let ghead = (draw: graph-current, fill: pale-orange, rounded: 0.8mm, inner-sep: 2pt, line-width: 0.6pt,
  font: font("script", weight: "bold", fill: navy))
#let gremote = (draw: muted, fill: pale-gray, rounded: 0.8mm, inner-sep: 2pt, dash: "dashed", line-width: 0.6pt,
  font: font("script", fill: graph-muted))
#let gptr = (draw: graph-active, line-width: 0.65pt,
  end: arrow-tip("Stealth", length: 1.65mm, line: 0.65pt, color: graph-active))
#let gptrhead = (draw: graph-current, line-width: 0.65pt,
  end: arrow-tip("Stealth", length: 1.65mm, line: 0.65pt, color: graph-current))
#let gptrremote = (draw: muted, line-width: 0.65pt, dash: "dashed",
  end: arrow-tip("Stealth", length: 1.65mm, line: 0.65pt, color: muted))

// A label `d` cm above (or below) a node, with an arrow pointing at it.
#let glabel(target, body, name, style: gbranch, d: 0.42, below: false) = {
  let ptr = if style == ghead { gptrhead } else if style == gremote { gptrremote } else { gptr }
  node(if below { below-of(target, d) } else { above-of(target, d) }, body, name: name, ..style)
  connect(name, target, ..ptr)
}

// A small caption inside a drawing.
#let gnote = (font: font("script", fill: graph-muted), inner-sep: 1pt)
#let gtitle = (font: font("small", weight: "bold", fill: navy), inner-sep: 1pt)

// The four places: three on your computer and one on GitHub.
#let gplace = (draw: graph-line, fill: white, rounded: 1.25mm, min-width: 2.85, min-height: 1.25, line-width: 0.65pt,
  align: center, inner-sep: 2pt, font: font("small", fill: navy))
#let gremoteplace = (..gplace, draw: graph-active, fill: pale-teal)
#let gforward = (draw: graph-active, line-width: 0.8pt,
  end: arrow-tip("Stealth", length: 2.2mm, line: 0.8pt, color: graph-active))
#let gback = (draw: graph-line, line-width: 0.8pt,
  end: arrow-tip("Stealth", length: 2.2mm, line: 0.8pt, color: graph-line))
#let gcmd(body) = text(font: "Source Sans 3", size: sizes.script, weight: "semibold", body)
#let gcmdlabel = (font: font("script", fill: ink), fill: white, inner-sep: 1.5pt)

