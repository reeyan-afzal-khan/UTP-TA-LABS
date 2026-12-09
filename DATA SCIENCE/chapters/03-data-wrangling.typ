#import "/.shared/typst/utp.typ": *
#unit("chapters", "03-data-wrangling")

= Data Wrangling and Feature Construction <ch:wrangling>

#chapterguide[Rows, columns, types, and quality checks.][Filter, summarize, join, and reshape analysis tables.]

== Wrangling changes representation, not the question

Data wrangling prepares the evidence needed for analysis. Common operations are selecting variables, filtering observations, ordering records, grouping categories, aggregating summaries, joining tables, and constructing derived features.

#utpfig([Each operation should be explainable as a transformation from one table to another.], label: <fig:wrangling-pipeline>)[
  #include "/DATA SCIENCE/figures/wrangling-pipeline.typ"
]

== Think in verbs: each step should have one purpose

A readable wrangling pipeline is a sequence of simple verbs: #emph[select], #emph[filter], #emph[mutate], #emph[group], #emph[summarise], #emph[join], and #emph[reshape]. Keeping transformations small makes intermediate row counts and assumptions easier to audit.

#utpfig([Each transformation should preserve a clear contract: what one row represents, which variables are retained, and which new values were derived.], label: <fig:wrangle-contract>)[
  #canvas({
    let stage = (draw: mix(blue, 65%), fill: pale-blue, rounded: 1.8mm, line-width: 0.6974pt, text-width: 0.7 * 16.06, min-width: 0.76 * 16.06, min-height: 0.84, inner-xsep: 5mm, inner-ysep: 1.3mm, align: left, font: font("script", fill: navy))
    let endpoint = (..stage, draw: mix(teal, 80%), fill: pale-teal)
    let flow = (line-width: 0.8966pt, draw: teal, end: arrow-tip("Stealth", length: 1.8mm, width: 1.4mm, line: 0.8966pt))
    let stagejoin = (line-width: 0.7472pt, draw: teal)
    node((0, 0), [#text(fill: teal)[#strong[01 INPUT CONTRACT]] \ #v(2.9888pt)
   One row = one wine sample; 15 variables], name: "a", ..endpoint)
    node(below-of("a", 0.14), [#text(fill: blue)[#strong[02 SELECT]] \ #v(2.9888pt)
   Keep cultivar, alcohol, colour intensity, and proline], name: "b", ..stage)
    node(below-of("b", 0.14), [#text(fill: blue)[#strong[03 FILTER]] \ #v(2.9888pt)
   Retain records meeting a stated inclusion rule], name: "c", ..stage)
    node(below-of("c", 0.14), [#text(fill: blue)[#strong[04 CREATE FEATURES]] \ #v(2.9888pt)
   Add interpretable derived columns], name: "d", ..stage)
    node(below-of("d", 0.14), [#text(fill: teal)[#strong[05 OUTPUT CONTRACT]] \ #v(2.9888pt)
   One row still = one wine sample; analysis-ready variables], name: "e", ..endpoint)
    coordinate("r1", (rel: (-0.7, 0), to: "a.west"))
    coordinate("r2", (rel: (-0.7, 0), to: "b.west"))
    coordinate("r3", (rel: (-0.7, 0), to: "c.west"))
    coordinate("r4", (rel: (-0.7, 0), to: "d.west"))
    coordinate("r5", (rel: (-0.7, 0), to: "e.west"))
    connect((rel: (0, 0.3), to: "r1"), (rel: (0, -0.3), to: "r5"), ..flow)
    for (rail, card) in (("r1", "a"), ("r2", "b"), ("r3", "c"), ("r4", "d"), ("r5", "e")) {
      connect(rail, card + ".west", ..stagejoin)
      circle-at(rail, 1.1457pt, fill: teal, draw: none)
    }
  })
]

== Select only what the question needs

If the question concerns alcohol, colour intensity, and cultivar, carrying every available variable into every step increases cognitive load and opportunities for mistakes.

```r
analysis <- wine[, c("cultivar", "alcohol",
                     "color_intensity", "proline")]
```

== Filter records with explicit conditions

Filtering defines the population being analysed. That means every filter should be stated in the report.

```r
high_alcohol <- wine[wine$alcohol >= 13.5, ]
```

#warning[
  Filtering after looking at the outcome can quietly turn exploration into cherry-picking. Define inclusion rules from the analytical question or domain constraints, and disclose post-hoc filters.
]

== Aggregation changes the unit of observation

When rows are grouped and summarised, the output table no longer represents individual observations. One row may now represent a cultivar, region, month, or customer. This is a fundamental change in the analytical unit and should be made explicit.

#utpfig([The cultivar means differ, while the dashed line shows the overall mean. Error bars are approximate 95% intervals for each group mean and remind us that summaries are estimates.], label: <fig:wrangle-group-summary>)[
  #image("/DATA SCIENCE/figures/wrangling_group_summary.pdf", width: 80%)
]

#utpfig([The log transformation compresses large values more strongly than small values. It can make skewed data easier to visualise or model, but it also changes coefficient interpretation.], label: <fig:wrangle-transform>)[
  #image("/DATA SCIENCE/figures/wrangling_transform.pdf", width: 82%)
]

#note[
  Always ask whether a grouped result is weighted correctly for the question. Averaging three group means is not generally the same as the overall mean when group sizes differ.
]

== Grouped summaries reveal structured differences

Overall averages can hide subgroup structure. The `aggregate()` function makes the comparison explicit:

```r
aggregate(alcohol ~ cultivar, data = wine, FUN = mean)
```

A group summary should usually include both a center and a measure of spread or sample size.

== Reshaping: wide and long representations

The same information can be represented in different table shapes. #term[Wide] data often place repeated measures in separate columns, while #term[long] data place the measurement name and value in rows. Long form is often convenient for grouped plotting and repeated-measures analysis; wide form can be convenient for modelling matrices.

#utpfig([Reshaping should change layout, not invent or discard measurements. The key columns must be sufficient to reconstruct the original representation.], label: <fig:wide-long>)[
  #canvas(x: 16.06cm, {
    let tablecard = (draw: mix(blue, 65%), fill: pale-blue, rounded: 1.8mm, line-width: 0.6974pt, text-width: 0.36 * 16.06, min-width: 0.42 * 16.06, min-height: 4.05, inner-sep: 3mm, align: center, font: font("script", fill: navy))
    let reshapebadge = (draw: mix(teal, 80%), fill: pale-teal, rounded: 4mm, line-width: 0.7472pt, text-width: 0.075 * 16.06, min-height: 0.78, inner-xsep: 2mm, inner-ysep: 1.5mm, align: center, font: font("script", weight: "bold", fill: teal))
    let reshape = (line-width: 0.8468pt, draw: teal, end: arrow-tip("Stealth", length: 2mm, width: 1.5mm, line: 0.8468pt))
    node((0.22, 0), [#box(width: 100%, height: 3.35cm)[
    #align(center)[#text(fill: blue)[#strong[01 WIDE FORMAT]] \ #v(2.9888pt)

    #strong[One row per ID] \ #v(0.9963pt)

    Repeated measures occupy columns

    #v(3.9851pt)

    #fsize-at(7.3724pt, 8.7671pt)[

    #tabularx(
      columns: (auto, auto, auto),
      align: (center, right, right),
      rules: ("bottom",),
      rule-color: mix(blue, 45%),
      header-fill: mix(blue, 85%),
      header: ([#text(fill: white)[#strong[ID]]], [#text(fill: white)[#strong[Morning]]], [#text(fill: white)[#strong[Evening]]]),
      table.cell(fill: white)[01], table.cell(fill: white)[21.4], table.cell(fill: white)[26.1],
      table.cell(fill: mix(blue, 5%))[02], table.cell(fill: mix(blue, 5%))[20.9], table.cell(fill: mix(blue, 5%))[25.6],
    )

    ]]
  ]], name: "wide", ..tablecard)
    node((0.78, 0), [#box(width: 100%, height: 3.35cm)[
    #align(center)[#text(fill: teal)[#strong[02 LONG FORMAT]] \ #v(2.9888pt)

    #strong[One row per ID and time] \ #v(0.9963pt)

    Repeated measures occupy rows

    #v(3.9851pt)

    #fsize-at(7.3724pt, 8.7671pt)[

    #tabularx(
      columns: (auto, auto, auto),
      align: (center, left, right),
      rules: ("bottom",),
      rule-color: mix(teal, 45%),
      header-fill: mix(teal, 85%),
      header: ([#text(fill: white)[#strong[ID]]], [#text(fill: white)[#strong[Time]]], [#text(fill: white)[#strong[Value]]]),
      table.cell(fill: white)[01], table.cell(fill: white)[morning], table.cell(fill: white)[21.4],
      table.cell(fill: mix(teal, 5%))[01], table.cell(fill: mix(teal, 5%))[evening], table.cell(fill: mix(teal, 5%))[26.1],
      table.cell(fill: white)[02], table.cell(fill: white)[morning], table.cell(fill: white)[20.9],
      table.cell(fill: mix(teal, 5%))[02], table.cell(fill: mix(teal, 5%))[evening], table.cell(fill: mix(teal, 5%))[25.6],
    )

    ]]
  ]], name: "long", ..tablecard, draw: mix(teal, 80%), fill: pale-teal)
    node((0.5, 0), [RESHAPE], name: "change", ..reshapebadge)
    connect("wide.east", "change.west", ..reshape)
    connect("change.east", "long.west", ..reshape)
    node((0.5, -2.3), [same measurements • different layout], font: font("script", fill: muted), align: center)
  })
]

== Feature engineering should add meaning

A #term[feature] is an input variable used in analysis or modelling. New features can simplify relationships, encode domain knowledge, or make scales easier to compare.

#utptable[
  #tabularx(
    columns: (3.1cm, 4.4cm, 1fr),
    styles: (navy-bold,),
    header: ([Feature operation], [Example], [Reason]),
    [Binning], [alcohol to lower/middle/higher], [communicate broad ranges],
    [Transformation], [$log(1+x)$], [compress strongly right-skewed values],
    [Ratio], [cost per unit], [represent relative rather than absolute size],
    [Interaction], [age $times$ treatment], [allow one effect to vary with another],
    [Indicator], [missing = yes/no], [preserve missingness as information],
  )
]

#note[
  A good engineered feature has a sentence-level interpretation. If you cannot explain what the feature means without referring to the code that produced it, it is hard to defend analytically.
]

== Join cardinality should be known before the join

#conceptfig([A join makes one row per matching pair.], [For a single key, each line joins one left row to one right row.], label: <fig:join-cardinality>)[
  #canvas({
    let row = (..utpbox, min-width: 0.7, min-height: 0.47, inner-sep: 2pt, font: font("script", fill: navy))
    for (panel, (title, left-count, right-count, accent)) in (
      ([One-to-one], 1, 1, blue), ([One-to-many], 1, 3, teal), ([Many-to-many], 2, 3, red),
    ).enumerate() {
      let x = 4.7 * panel
      node((x, 2.35), title, font: font("small", weight: "bold", fill: accent))
      node((x - 1.12, 1.83), [Left rows], font: font("script", fill: muted))
      node((x + 1.12, 1.83), [Right rows], font: font("script", fill: muted))
      for i in range(left-count) {
        let name = "l" + str(panel) + str(i)
        node((x - 1.12, 0.64 + (0.5 * (left-count - 1) - i) * 0.63), [L#(i + 1)], name: name, ..row)
      }
      for j in range(right-count) {
        let name = "r" + str(panel) + str(j)
        node((x + 1.12, 0.64 + (0.5 * (right-count - 1) - j) * 0.63), [R#(j + 1)], name: name, ..row)
      }
      for i in range(left-count) {
        for j in range(right-count) {
          connect("l" + str(panel) + str(i) + ".east", "r" + str(panel) + str(j) + ".west", draw: accent, line-width: widths.semithick)
        }
      }
      node((x, -0.54), [$#left-count times #right-count = #(left-count * right-count)$], font: font("small", weight: "bold", fill: accent))
    }
  })
]

A join combines rows according to key matches. The expected relationship between keys is called #term[cardinality]. With one profile and one outcome per ID, a one-to-one join produces one row for each matched ID. Joining one customer to several transactions deliberately repeats the customer record. When the key repeats on both sides, a many-to-many join produces every possible pairing for that key. Outer joins can also retain unmatched rows. Compare the result's row count with the one you expected to spot accidental expansion.

== Joining tables introduces a new failure mode

When combining tables, the join key should be unique at the expected level. A many-to-many join can multiply rows and corrupt counts.

#example[
  Before joining customer and transaction tables, verify whether customer ID is unique in the customer table and repeated in the transaction table. That expected one-to-many relationship is part of the data model, not an implementation detail.
]

== Worked case: from 17,379 hourly rows to an interpretable demand profile

The hourly Bike Sharing file demonstrates why wrangling is analytical work rather than clerical preparation. One row represents one observed hour. The goal is not to make the table smaller for its own sake, but to create a representation matched to a question such as “How does the daily demand pattern differ between working and non-working days?”

#utpfig([A grouped hourly summary reveals commuting peaks on working days and a broader daytime pattern on non-working days. The transformation changes the grain from individual observed hours to mean demand for each hour--day-type combination.], label: <fig:wrangle-bike-hours>)[
  #image("/DATA SCIENCE/figures/wrangling_bike_hourly_profiles.pdf", width: 86%)
]

A useful feature engineering detail is that clock hour is cyclical. In ordinary numeric distance, hours 23 and 0 appear 23 units apart even though they are adjacent on the clock. A common encoding maps hour to the unit circle:

$ h_(sin)=sin(2 pi h\/24), wide h_(cos)=cos(2 pi h\/24). $

This representation preserves neighbourhood around midnight and gives models two smooth numeric variables instead of an arbitrary linear scale.

#note[
  Every aggregation changes the unit of analysis. Before and after a `group`/`summarise` operation, state what one row represents. Many subtle data errors are actually grain errors.
]
