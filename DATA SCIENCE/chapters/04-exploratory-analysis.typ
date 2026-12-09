#import "/.shared/typst/utp.typ": *
#unit("chapters", "04-exploratory-analysis")

= Exploratory Data Analysis <ch:eda>

#chapterguide[A prepared table and grouped summaries.][Find unusual values, patterns, and relationships.]

== EDA asks what the data are trying to tell you

#conceptfig([Start with one variable, then add context.], [Group patterns can differ from the overall pattern.], label: <fig:eda-lenses>)[
  #canvas(x: 16.06cm, {
    let lens = (draw: mix(blue, 65%), fill: pale-blue, rounded: 1.8mm, line-width: 0.6974pt, text-width: 0.235 * 16.06, min-width: 0.29 * 16.06, min-height: 1.75, inner-xsep: 4mm, inner-ysep: 3mm, align: center, font: font("script", fill: navy))
    let flow = (line-width: 0.8966pt, draw: teal, end: arrow-tip("Stealth", length: 2mm, width: 1.5mm, line: 0.8966pt))
    node((0.17, 0), [#strong[One variable] \ #v(4pt)
   Shape, centre, and spread], name: "u", ..lens)
    node((0.5, 0), [#strong[Two variables] \ #v(4pt)
   Differences and relationships], name: "b", ..lens)
    node((0.83, 0), [#strong[Within groups] \ #v(4pt)
   Relationships in context], name: "m", ..lens, draw: mix(teal, 80%), fill: pale-teal)
    connect("u.east", "b.west", ..flow)
    connect("b.east", "m.west", ..flow)
  })
]

#term[Exploratory data analysis (EDA)] looks for shapes, unusual records, group differences, and relationships worth testing.

== Start with distribution shape

#utpfig([Two peaks can signal hidden groups or multiple data-generating processes.], label: <fig:eda-shapes>)[
  #image("/DATA SCIENCE/figures/eda_distribution_shapes.pdf", width: 90%)
]

Use the mean and standard deviation for roughly symmetric data without extreme values. For skewed data, start with the median and quartiles. Record the range, missing count, and sample size. Gaps among the summaries can point to skew, extreme values, or subgroups.

== Center without spread is incomplete

Compare a measure of centre with one of spread. The interquartile range (IQR) covers the middle half of the data.

#utptable[
  #tabularx(
    columns: (4cm, 1fr, 3cm),
    align: (left, left, center),
    styles: (navy-bold,),
    header: ([Statistic], [What it describes], [#shortstack[Robust to \
    extreme values?]]),
    [Mean], [arithmetic center], [no],
    [Median], [middle ordered value], [yes],
    [Standard deviation], [spread around mean], [no],
    [IQR], [spread of middle 50%], [yes],
    [Range], [minimum to maximum], [no],
  )
]

#utpfig([An extreme value pulls the mean more than the median, which depends on rank.], label: <fig:eda-mean-median>)[
  #image("/DATA SCIENCE/figures/eda_mean_median_outlier.pdf", width: 84%)
]

== Quantiles describe relative position

About a proportion $p$ of observations falls below the $p$ quantile. Quartiles mark quarters and percentiles mark hundredths, even for skewed data.

== Outliers are observations to investigate

The common 1.5-IQR rule flags values outside

$ [Q_1 - 1.5 thin I Q R, med Q_3 + 1.5 thin I Q R]. $

#warning[
  Check the source and domain plausibility of flagged values. An outlier may be an error or a rare valid case. Removing valid records can distort a relationship.
]

== Bivariate EDA depends on variable types

Different pairs of variable types call for different evidence:

- numeric--numeric: scatterplot, correlation, fitted trend, unusual points;
- numeric--categorical: side-by-side distributions, group medians/means and spread;
- categorical--categorical: contingency tables, conditional proportions, mosaic-style comparisons.

The main question is whether the second variable changes the distribution of the first, and whether that change is large enough to matter.

== Relationships need visual and numerical evidence

Correlation summarizes linear association on a scale from -1 to 1. It does not establish causation and can be distorted by nonlinearity, outliers, restricted ranges, or confounding variables.

#utpfig([Blocks of strong correlation flag groups of related or redundant variables.], label: <fig:eda-corr-heatmap>)[
  #image("/DATA SCIENCE/figures/eda_correlation_heatmap.pdf", width: 74%)
]

== Conditional patterns can reverse an overall pattern

A relationship in aggregated data can weaken, disappear, or reverse after conditioning on a third variable. This is one reason to examine important relationships within meaningful subgroups. The phenomenon is often associated with #term[Simpson’s paradox]: aggregation combines group composition with within-group relationships.

When an overall scatterplot or mean difference seems surprising, ask whether a grouping variable, time period, geography, or data-collection mechanism could be mixing distinct populations.

#example[
  If alcohol and colour intensity are correlated in the wine data, plausible explanations include shared chemistry, cultivar differences, or another measured property. A scatterplot coloured or split by cultivar can reveal whether the overall association is partly a group effect.
]

== Exploration versus confirmation

EDA generates hypotheses. Confirmatory analysis evaluates a question that is sufficiently pre-specified to support formal uncertainty statements. Reusing the same dataset to discover and confirm a pattern tends to overstate certainty.

#note[
  Write observations in evidence language: “The median is higher in group A” or “the scatterplot shows a curved relationship.” Avoid causal language unless the study design supports it.
]

== A repeatable EDA checklist

#utpsteps[
  + Verify row count, variable types, missingness, and plausible ranges.
  + Examine each important numeric distribution and categorical frequency table.
  + Compare the target or key outcome across relevant groups.
  + Plot important numeric pairs and inspect correlations cautiously.
  + Investigate unusual records and record any exclusions.
  + Summarise three to five evidence-backed observations and open questions.
]

== Worked EDA: medical insurance charges

The Medical Cost Personal dataset is useful because it contains a strongly right-skewed numeric outcome and a subgroup with a large distributional shift. It illustrates why EDA should combine distribution shape, robust summaries, and conditional comparisons.

#utpfig([The overall distribution is right-skewed. Splitting by smoking status reveals a much larger shift than an overall histogram alone would communicate.], label: <fig:eda-medical-costs>)[
  #image("/DATA SCIENCE/figures/eda_medical_costs.pdf", width: 90%)
]

In the bundled file, mean charges are roughly \$8,434 for non-smokers and \$32,050 for smokers; the corresponding medians are about \$7,345 and \$34,456. The difference between mean and median within each group is itself evidence about shape and tail behaviour. Meanwhile the overall BMI--charges correlation is only about 0.20, which does not imply BMI is unimportant: its association can differ by smoking status and age, and nonlinearities or interactions may matter.

#warning[
  A large group difference discovered during EDA should not be promoted directly to a causal story. Smoking status, age, BMI, and other measured or unmeasured factors are not randomly assigned in this observational dataset.
]
