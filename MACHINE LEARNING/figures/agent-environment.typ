#import "/.shared/typst/utp.typ": *

#canvas({
  let card = (..utpstep, text-width: 2.82, min-height: 1.58, inner-sep: 2mm,
    font: font("small", fill: navy))
  node((0, 0), [*Agent* \ Chooses an action], name: "agent", ..card)
  node(right-of("agent", 4.5), [*Environment* \ Changes state], name: "environment", ..card)

  connect("agent.north-east", "environment.north-west", bend: 16deg, ..arr, draw: blue, name: "action")
  connect("environment.south-west", "agent.south-east", bend: 16deg, ..arr, name: "feedback")
  node((name: "action", anchor: 50%), [Action $a_t$], font: font("footnote", fill: navy),
    anchor: "south", yshift: 1.6mm, inner-sep: 0pt)
  node((name: "feedback", anchor: 50%), [State $s_(t+1)$, reward $r_(t+1)$],
    font: font("footnote", fill: navy), anchor: "north", yshift: -1.6mm, inner-sep: 0pt)
})
