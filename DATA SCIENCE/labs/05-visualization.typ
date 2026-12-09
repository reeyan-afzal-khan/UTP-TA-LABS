#import "/.shared/typst/utp.typ": *
#unit("labs", "05-visualization")

#labsection(5, label: <sec:lab05>)[Design graphics that answer a question]

#labproject[Visual communication: turn analysis into evidence][
  #strong[Coverage.] Chapter~#ref(<ch:visualization>). \

  #strong[Goal.] Match questions to chart forms, spot misleading encodings, and write evidence captions for raw and grouped views. \

  #strong[Datasets.] `red_wine_quality_dataset.csv`; Bike Sharing hourly data are used for the extension. \

  #strong[Scenario.] Build report figures that make each audience comparison easy to see.

  #include "visuals/05-flow.typ"

  #labsetup[
    Run the complete script from the course folder in a fresh R session. Follow its comment headings as you work through the steps.

    ```terminal
    Rscript all_experiments/lab05_visualization.R
    ```
  ]

  #labstep[Step 1 · Load, validate and prepare the data]

  #lstinput("/DATA SCIENCE/all_experiments/lab05_visualization.R", first: 1, last: 8, lang: "r")

  #labstep[Step 2 · Figure 1 · Show the frequency of each quality score]

  #include "visuals/05-trace.typ"

  #lstinput("/DATA SCIENCE/all_experiments/lab05_visualization.R", first: 9, last: 13, lang: "r")

  As you build Figures 1–3, write one question in a sentence above each chart and a two- or three-sentence caption below it. Each caption should explain the claim on its own.

  #labstep[Step 3 · Figure 2 · Compare alcohol content across quality scores]

  #include "visuals/05-worked-case.typ"

  #lstinput("/DATA SCIENCE/all_experiments/lab05_visualization.R", first: 14, last: 22, lang: "r")

  #labnext[both charts use the same quality-score order and the appropriate denominator. The bar chart counts records by score, while the alcohol chart compares measurements within scores.]

  #labstep[Step 4 · Figure 3 · Show how two chemical measurements co-vary]

  #lstinput("/DATA SCIENCE/all_experiments/lab05_visualization.R", first: 23, last: 30, lang: "r")

  #labstep[Step 5 · Redesign a chart for a different question]

  #lstinput("/DATA SCIENCE/all_experiments/lab05_visualization.R", first: 31, last: 36, lang: "r")

  Prefer the simplest chart that makes the comparison accurately. Add visual detail only when it reveals additional structure.

  #labstep[Step 6 · Extension · Plot a Bike Sharing hour-by-weekday heatmap]

  #lstinput("/DATA SCIENCE/all_experiments/lab05_visualization.R", first: 37, last: 51, lang: "r")

  Use the #link(<ch:visualization>)[chapter explanation] to trace what changed at each step.

  #include "visuals/05-visualization-chapter.typ"

  #labstep[Extend your result]

  Revise one chart for one explicit audience question. Keep the data unchanged and explain how the axis, ordering or annotation improves the comparison.

]
