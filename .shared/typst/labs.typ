// Lab sheets: labs/layout.tex and labs/activities.tex. Blue cues mark actions
// and teal cues identify checks or results at the point where they are needed.
//
//   #labsection(1, label: <sec:lab01>)[Feature engineering]    the banner
//   #labproject[Title][brief or body]                          the lab's title and brief
//   #labroadmap([Your map of this lab], ..rows)                the map of the parts
//   #labsetup[...]                                             what to run before the questions
//   #labstep[Title]                                            an action in a hand-written lab
//   #labnext[...]                                              a check before the next action
//   #labpartopen([Part A], [Title], [Questions 2--4], [Goal.]) a part heading
//   #labquestion(3)[Read the data card][...]                   a question
//   #labanswer[... #refoutput[...] ...]                        its solution
//   #labcheckpoint[...]                                        what to have before moving on
#import "palette.typ": *
#import "theme.typ": *
#import "state.typ": *
#import "frames.typ": tcb
#import "elements.typ": element-head, element-label
#import "tables.typ": tabularx, tabcolsep, rule-color, stripe-fill

// \labsection{n}{title}{label}: a new page, the lab banner, a contents entry.
#let labsection(number, title, label: none) = {
  pagebreak(weak: true)
  context {
    let full = [Lab #number of #cfg("lab-total") --- #title]
    toc-entry("lab", full)
    mark(full)
    bookmark(1, full)
    if label != none { [#metadata((kind: "lab", number: number))#label] }
  }
  block(width: 100%, fill: gradient.linear(pale-blue, white, angle: 90deg),
    stroke: (bottom: 1.2pt + blue), radius: (top-left: 2mm, top-right: 2mm),
    above: 0pt, below: 13.87pt, breakable: false,
    inset: (x: 5mm + 1mm, top: 25.10pt - 0.712 * sizes.large, bottom: 20.08pt - 0.2 * sizes.Large), {
      set par(justify: false)
      block(above: 0pt, below: 0pt,
        text(size: sizes.large, weight: "bold", fill: mix(teal, 67%, other: navy))[PRACTICAL MILESTONE])
      block(above: 32.61pt - 0.2 * sizes.large - 0.712 * sizes.Huge, below: 0pt,
        text(size: sizes.Huge, weight: "bold", fill: navy)[Lab #number of #context cfg("lab-total")])
      block(above: 20.12pt - 0.2 * sizes.Huge - 0.712 * sizes.Large, below: 0pt, {
        set par(leading: leading-for("Large"))
        text(size: sizes.Large, weight: "bold", fill: navy, title)
      })
    })
}

// \labflow{chapter connection}{goal}{explain}: the brief under a lab title.
#let labflow(connection, goal, explain) = {
  v(3pt)
  [*Chapter connection.* #connection]
  parbreak()
  [*Goal.* #goal]
  parbreak()
  [*Explain.* #explain]
  parbreak()
  v(6pt)
}

// \labsourcecard{file}{what it does}{what to inspect}: the heading over a listing.
#let labsourcecard(file, what, inspect) = {
  v(6pt)
  [*#file --- #what*]
  parbreak()
  [*Inspect.* #inspect]
  parbreak()
  v(3pt)
}

// \begin{labproject}{Title}: the lab's own title under the banner, then its
// brief (or, in shorter sheets, the whole sheet) as ordinary text.
#let labproject(title, body) = {
  block(above: 0pt, below: 0.85em, sticky: true, {
    set par(justify: false, leading: leading-for("Large"))
    text(size: sizes.Large, weight: "bold", fill: navy, title)
  })
  body
}

// A slim band identifies the next action without framing the whole question.
#let lab-band(title, accent, tint, size: "large", above: 1em, below: 0.45em) = block(
  width: 100%, above: above, below: below, sticky: true,
  fill: tint, stroke: (left: 1.8pt + accent), radius: 1mm, inset: (x: 8pt, y: 3pt), {
    set par(justify: false, leading: leading-for(size))
    text(size: sizes.at(size), weight: "bold", fill: navy, title)
  })

// Keep prerequisites easy to find near the opening.
#let labsetup(body) = block(
  width: 100%, breakable: true, above: 0.8em, below: 0.65em,
  fill: pale-blue, stroke: (left: 2pt + blue), radius: 1.6mm, inset: (x: 10pt, y: 6pt), {
    set par(justify: false)
    element-head(context element-label("setup"), color: blue, above: 0pt, below: 4pt)
    show list: set block(above: 5pt, below: 5pt)
    show enum: set block(above: 5pt, below: 5pt)
    body
  })

#let labstep(title, outline: false) = {
  keepspace(5 * skips.normal)
  if outline {
    show heading: it => lab-band(it.body, blue, pale-blue)
    heading(depth: 2, numbering: none, title)
  } else {
    lab-band(title, blue, pale-blue)
  }
}
// Put the transition on the same reading path as the action it confirms.
#let labnext(body) = block(width: 100%, above: 0.55em, below: 0.7em,
  stroke: (left: 1.5pt + teal), inset: (left: 7pt, y: 2pt), {
    set par(justify: false)
    text(size: sizes.small, weight: "bold", fill: mix(teal, 67%, other: navy))[Continue when]
    h(0.55em)
    body
  })

// A question as the student meets it, and its solution.
#let labquestion(number, title, body) = {
  lab-band([Question #number --- #title], blue, pale-blue, above: 1.3em)
  body
}
#let labanswer(body) = {
  element-head(context element-label("solution"), size: "normal", color: navy, above: 0.85em, below: 0.4em)
  body
}

// \expectedoutput: the label over a printed output, kept with it.
#let expectedoutput = lab-band([Reference output.], teal, pale-teal, size: "small",
  above: par-spacing, below: 3pt)

// \begin{refoutput}: "Reference output." and the output stay on one page.
#let refoutput(body) = block(breakable: false, width: 100%, above: par-spacing, below: par-spacing, {
  expectedoutput
  body
})

// What a reader should have found before starting the next part.
#let labcheckpoint(body) = labnext(body)

// \labpart{title} and \labsubhead{title}: a blue band inside a lab sheet.
#let labpart(title) = {
  keepspace(11 * skips.normal)
  block(above: 6pt + par-spacing, below: 3pt + par-spacing, sticky: true,
    text(size: sizes.large, weight: "bold", fill: blue, title))
}
#let labsubhead(title) = {
  keepspace(9 * skips.normal)
  block(above: 6pt + par-spacing, below: 3pt + par-spacing, sticky: true,
    text(size: sizes.large, weight: "bold", fill: blue, title))
}

// \labroadmap{title}{rows}: the map of a lab's parts, before the first question.
#let labroadmap(title, ..rows) = {
  element-head(title)
  block(breakable: false, width: 100%, above: 0pt, below: 1.2em, {
    set text(size: sizes.small)
    set par(leading: leading-for("small"), justify: false)
    let cells = rows.pos()
    table(
      columns: (1.35cm + tabcolsep, 1fr, 1.55cm + tabcolsep),
      stroke: none,
      inset: (x, y) => (
        left: if x == 0 { 0pt } else { tabcolsep },
        right: if x == 2 { 0pt } else { tabcolsep },
        top: 3.4pt, bottom: 1.8pt),
      align: (x, y) => (if x == 2 { right } else { left }) + top,
      fill: (x, y) => if y >= 2 and calc.even(y) { stripe-fill } else { none },
      table.header(
        text(weight: "bold", fill: muted)[Part],
        text(weight: "bold", fill: muted)[What you do],
        text(weight: "bold", fill: muted)[Questions],
      ),
      table.hline(stroke: 0.4pt + rule-color),
      ..cells.enumerate().map(((i, c)) => if calc.rem(i, 3) == 0 { text(weight: "bold", fill: navy, c) } else { c }),
    )
  })
}

// \labpartopen{Part A}{title}{meta}{goal}: a part heading with its goal and
// what it covers, on a new page when little of this one is left.
#let labpartopen(part, title, meta, goal) = {
  keepspace(12 * skips.normal)
  block(above: 2em, below: 0.7em, sticky: true, {
    set par(justify: false, leading: leading-for("Large"))
    text(size: sizes.Large, weight: "bold", fill: navy)[#part --- #title]
  })
  [#text(weight: "bold", fill: navy)[Goal.] #goal]
  block(above: 0.55em, below: 1em, text(size: sizes.small, fill: muted, meta))
}

// \begin{labchecklists}: the two checklists stay together on one page.
#let labchecklists(body) = block(breakable: false, width: 100%, body)

// \begin{utpsteps}: a numbered list labelled Step 1:, Step 2:, ...
#let utpsteps(body) = context {
  let marker(n) = text(fill: blue, weight: "bold")[Step~#n:]
  let width = measure(marker(8)).width
  set enum(numbering: marker, number-align: end + top, indent: 4.5 * em-normal - 5.45pt - width,
    body-indent: 5.45pt, spacing: skips.normal + 0.38 * em-normal + 4.48pt - line-box * sizes.normal)
  body
}

// \labroutine: the four steps every notebook question follows.
#let labroutine = context {
  v(3pt)
  [*How to work through this sheet.* #cfg("routine-intro")]
  utpsteps[
    + *Predict.* Write down the result you expect.
    + *Run.* Execute the matching notebook cell. The same code is printed under the question.
    + *Compare.* #cfg("routine-compare")
    + *Explain.* In a Markdown cell, interpret the result and explain any difference from your prediction.
  ]
  v(3pt)
}

// Lab~\ref{sec:lab03}: the number of the lab whose banner carries the label.
#let labref(target) = context {
  let found = query(target)
  if found.len() == 0 { return [??] }
  link(target, str(found.first().value.number))
}
