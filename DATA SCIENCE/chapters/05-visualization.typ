#import "/.shared/typst/utp.typ": *
#unit("chapters", "05-visualization")

= Data Visualization and Communication <ch:visualization>

#chapterguide[Distributions and grouped comparisons.][Match each analytical question to a readable chart.]

== Choose the chart from the question

#utptable[
  #tabularx(
    columns: (4cm, 4.1cm, 1fr),
    styles: (navy-bold,),
    header: ([Analytical task], [Useful chart], [Read from the chart]),
    [Distribution], [histogram / density / box plot], [shape, center, spread, unusual values],
    [Compare categories], [bar chart / box plot], [differences in counts or distributions],
    [Numeric relationship], [scatterplot], [form, direction, strength, clusters, outliers],
    [Change over ordered time], [line chart], [direction, rate, turning points],
    [Part-to-whole], [stacked bar (sparingly)], [composition, preferably with common baselines],
  )
]

== Position is usually the strongest encoding

#conceptfig([Position gives the most precise comparisons.], [A common axis makes small differences easier to see.], label: <fig:encoding-hierarchy>)[
  #canvas(x: 16.06cm, {
    let encoding = (draw: mix(blue, 65%), fill: pale-blue, rounded: 1.8mm, line-width: 0.6974pt, text-width: 0.14 * 16.06, min-width: 0.18 * 16.06, min-height: 1.7, inner-xsep: 2.5mm, inner-ysep: 2.5mm, align: center, font: font("script", fill: navy))
    let precision = (line-width: 0.9963pt, draw: teal, end: arrow-tip("Stealth", length: 2.2mm, width: 1.6mm, line: 0.9963pt))
    node((0.1, 0), [#text(fill: teal)[#strong[01]] \ #v(3.9851pt)
   #strong[POSITION] \ #v(4.9813pt)
   Location on a \
  common axis], name: "p", ..encoding, draw: mix(teal, 80%), fill: pale-teal)
    node((0.3, 0), [#text(fill: blue)[#strong[02]] \ #v(3.9851pt)
   #strong[LENGTH] \ #v(4.9813pt)
   Extent along \
  one dimension], name: "l", ..encoding)
    node((0.5, 0), [#text(fill: blue)[#strong[03]] \ #v(3.9851pt)
   #strong[ANGLE / SLOPE] \ #v(4.9813pt)
   Angle or \
  inclination], name: "a", ..encoding)
    node((0.7, 0), [#text(fill: blue)[#strong[04]] \ #v(3.9851pt)
   #strong[AREA] \ #v(4.9813pt)
   Size in \
  two dimensions], name: "ar", ..encoding)
    node((0.9, 0), [#text(fill: mix(orange, 85%, other: black))[#strong[05]] \ #v(3.9851pt)
   #strong[COLOUR] \ #v(4.9813pt)
   Variation in \
  intensity], name: "c", ..encoding, draw: mix(orange, 75%), fill: pale-orange)
    connect((0.08, -1.12), (0.92, -1.12), ..precision)
    for x in (0.1, 0.3, 0.5, 0.7, 0.9) {
      connect((x, -1.04), (x, -1.2), draw: mix(muted, 75%), line-width: 0.6476pt)
    }
    node((0.08, -1.27), [HIGHER PRECISION], anchor: "north-west", font: font("script", weight: "bold", fill: teal))
    node((0.92, -1.27), [LOWER PRECISION], anchor: "north-east", font: font("script", weight: "bold", fill: mix(orange, 85%, other: black)))
  })
]

== Use visual encodings selectively

Map the main comparison to position or length. Use colour, shape, or texture to clarify groups. Label values and axes directly, with units and meaningful names.

== Histograms answer distribution questions

```r
hist(wine$alcohol,
     breaks = 12,
     xlab = "Alcohol",
     main = "Distribution of alcohol measurements")
```

#utpfig([Same measurements, different bin widths. Check which patterns persist.], label: <fig:viz-bin-choice>)[
  #image("/DATA SCIENCE/figures/viz_histogram_bins.pdf", width: 91%)
]

== Density, box, and violin-style views answer different questions

Histograms and density curves show shape. Box plots show medians, quartiles, and outlier flags. Violin plots show shape by group. Small groups make density estimates less reliable.

== Box plots compare distributions compactly

#utpfig([Compare medians and spread across the three species.], label: <fig:viz-boxplot>)[
  #image("/DATA SCIENCE/figures/viz_boxplot_species.pdf", width: 77%)
]

Show group sizes or individual points when the reader needs to see sample size or shape.

== Scatterplots are the default for two numeric variables

A scatterplot can reveal linear or curved relationships, changing variance, distinct clusters, and influential points that one correlation coefficient cannot show.

#utpfig([Petal length and width have a strong overall relationship, but colour reveals three species-level groups and different local ranges.], label: <fig:viz-iris-scatter>)[
  #image("/DATA SCIENCE/figures/viz_iris_scatter.pdf", width: 76%)
]

== Uncertainty should be visible when the claim is uncertain

If a figure shows an estimated mean, fitted line, or model prediction, include an interval, error bar, distribution of resampled estimates, or another appropriate uncertainty display when possible. Showing only the point estimate can make an uncertain result appear exact.

== Design for comparison

Good chart design places the values that need comparison on a common scale and close enough to compare. Small multiples are effective when several groups or time periods share the same axes. Sorting categories by a meaningful quantity can also reduce the mental work needed to find patterns.

#warning[
  Axis limits can exaggerate or conceal differences. Truncating a bar chart away from zero changes the perceived ratio of bar lengths; clipping a scatterplot can hide records that contradict the intended story. State and justify unusual scales.
]

== A chart needs an evidence sentence

Every figure should support a short interpretation that names the variables, describes the visible pattern, and separates observation from explanation.

#example[
  Weak: “The graph shows a relationship.”

  Better: “Petal length and petal width increase together, and the observations form visible species-level clusters. The plot establishes association and separation, not a biological causal mechanism.”
]

#note[
  Good visualisation reduces the distance between data and judgment. Remove decoration that does not encode information; keep labels, units, and context that make the evidence interpretable.
]

== A visualisation review checklist

Before publishing a chart, ask: Is the analytical question visible? Are units and population clear? Does the geometry match the variable type? Are scales honest and comparable? Is colour necessary and distinguishable? Are missing values or excluded groups acknowledged? Does the caption state the evidence rather than merely repeat the title? Could a reader misinterpret association as causation?

== Worked visual design: red-wine quality

The Red Wine Quality dataset contains 1,599 wines and an ordered quality score from 3 to 8. The outcome is numeric in storage but conceptually discrete and ordinal. That distinction affects chart design.

#utpfig([Box plots keep the scores discrete and show how alcohol distributions shift.], label: <fig:viz-redwine-alcohol>)[
  #image("/DATA SCIENCE/figures/viz_wine_quality_alcohol.pdf", width: 82%)
]

The correlation between alcohol and quality is about 0.48, but the boxplots communicate more: the quality groups overlap substantially and sample sizes are very unequal. Scores 5 and 6 dominate the dataset, whereas extreme scores are rare. A regression line alone would hide both facts.

#note[
  An ordinal score preserves order. Equal steps between scores need separate justification.
]

== A second visual-design case: when two discrete dimensions interact

The Bike Sharing hourly table contains two discrete coordinates that are easy to lose in a sequence of separate bar charts: hour of day and weekday. A heatmap uses position in two dimensions and colour for mean demand, allowing the reader to scan for recurring temporal structure.

#utpfig([Demand peaks at weekday commute hours and across a broader window on weekends.], label: <fig:viz-bike-heatmap>)[
  #image("/DATA SCIENCE/figures/viz_bike_heatmap.pdf", width: 80%)
]

Each cell averages many hours. Use the heatmap to find recurring patterns. Daily plots or intervals can show volatility, weather shocks, and uncertainty around a mean.
