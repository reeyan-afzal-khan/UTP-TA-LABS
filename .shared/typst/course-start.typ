#import "commands.typ": listopts
#import "layout.typ": chapter-title
#import "palette.typ": blue, navy, teal, ink, muted, pale-teal, mix
#import "state.typ": toc-entry, mark, plain-page, bookmark
#import "theme.typ": sizes, leading-for

// The opening stage gives students a setup, practice, and submission path.
#let lab-start(intro, first-lab, lab-number: 1, toolkit: <ch:toolkit>) = [
  #intro

  #listopts(leftmargin: 1.65em, itemsep: 0.4em, topsep: 0.35em)[
    + Use #link(toolkit, text(fill: blue, weight: "semibold")[the setup chapter]) to set up and check your lab environment.
    + Open #link(first-lab, text(fill: blue, weight: "semibold")[Lab~#lab-number]), read its listed chapters, and run the worked example.
    + Save the evidence named in the lab sheet and follow your assignment brief to submit it.
  ]
]

// A full front-matter page with a connected sequence and links for each stop.
#let roadmap(course, overview, ..stages, final-label: none, resources: none) = {
  pagebreak(weak: true)
  plain-page
  toc-entry("chapter", [Course Map])
  mark([Course Map])
  bookmark(2, [Course Map])

  let entries = stages.pos()
  layout(space => {
    set par(justify: false, spacing: 0pt, leading: leading-for("small"))
    set block(above: 0pt, below: 0pt)
    show link: set text(fill: blue, weight: "semibold")

    let navy-teal = mix(teal, 67%, other: navy)
    let frame-edge = 0.5pt + mix(blue, 32%)
    let gap = 6pt
    let rail = 35pt
    let links-width = 124pt
    let card-width = space.width - rail
    let heading = block(width: 100%, inset: (top: 11pt, bottom: 3pt), {
      block(text(size: sizes.small, fill: muted, weight: "semibold", course))
      v(6pt)
      chapter-title[Course Map]
      v(11pt)
      block(text(size: sizes.normal, fill: ink, overview))
      if resources != none {
        v(6pt)
        block(text(size: sizes.footnote, fill: muted, resources))
      }
    })

    let card((index, (title, topics, checkpoint, actions)), height: auto) = {
      let final = index == entries.len() - 1
      let fill = if final { pale-teal } else { white }
      let edge = if final { 0.65pt + mix(navy-teal, 38%) } else { frame-edge }
      block(width: 100%, height: height, radius: 2mm, fill: fill,
        stroke: edge, inset: (x: 11pt, y: 7pt), {
          let body = grid(columns: (1fr, links-width), gutter: 9pt, align: left + horizon,
            [
              #block(text(size: sizes.large, weight: "bold", fill: navy, title))
              #v(3pt)
              #block(text(size: sizes.small, fill: ink, topics))
              #v(4pt)
              #block(text(size: sizes.footnote, fill: ink)[#text(fill: navy-teal, weight: "bold")[Checkpoint]#h(4pt)#checkpoint])
            ],
            block(width: 100%, inset: (left: 9pt, y: 1pt),
              stroke: (left: edge), {
                if final and final-label != none {
                  block(text(size: sizes.footnote, weight: "bold", fill: navy-teal, final-label))
                  v(2pt)
                }
                text(size: sizes.footnote, weight: "semibold", fill: ink, actions)
              }),
          )
          if height == auto { body } else { align(horizon, body) }
        })
    }

    let natural = entries.enumerate().map(entry => measure(card(entry), width: card-width).height)
    let header-height = measure(heading, width: space.width).height
    let available = space.height - header-height - 13pt - gap * (entries.len() - 1) - 2pt
    let extra = calc.max(0pt, available - natural.sum()) / entries.len()
    let heights = natural.map(height => height + extra)
    let spine-x = 13pt
    let stops = heights.enumerate().map(((index, height)) => heights.slice(0, index).sum(default: 0pt) + gap * index + height / 2)
    let track = block(width: 100%, {
      place(top + left, dx: spine-x, dy: stops.first(),
        line(angle: 90deg, length: stops.last() - stops.first(), stroke: 1pt + mix(blue, 55%)))
      for (index, stop-y) in stops.enumerate() {
        let last = index == entries.len() - 1
        let badge = 24pt
        if index > 0 {
          let y = stops.at(index - 1) + heights.at(index - 1) / 2 + gap / 2
          place(top + left, dx: spine-x - 3pt, dy: y - 1pt,
            polygon((0pt, 0pt), (6pt, 0pt), (3pt, 3pt), fill: mix(blue, 80%)))
        }
        place(top + left, dx: spine-x - badge / 2, dy: stop-y - badge / 2,
          box(width: badge, height: badge, radius: badge / 2,
            fill: if last { navy-teal } else { white },
            stroke: 1pt + if last { navy-teal } else { blue },
            align(center + horizon,
              text(size: 10pt, weight: "bold", fill: if last { white } else { blue }, numbering("01", index + 1)))))
      }
      pad(left: rail, grid(columns: (1fr,), row-gutter: gap,
        ..entries.enumerate().map(entry => card(entry, height: heights.at(entry.first())))))
    })

    block(width: 100%, breakable: false, {
      heading
      v(13pt)
      track
    })
  })
}
