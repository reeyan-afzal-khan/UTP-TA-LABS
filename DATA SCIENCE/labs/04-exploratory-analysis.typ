#import "/.shared/typst/utp.typ": *
#unit("labs", "04-exploratory-analysis")

#labsection(4, label: <sec:lab04>)[Explore distributions, subgroups, and relationships]

#labproject[Exploratory analysis: develop a defensible EDA narrative][
  #strong[Coverage.] Chapter~#ref(<ch:eda>). \

  #strong[Goal.] Use robust summaries and charts to find subgroups, check misleading aggregates, and frame testable questions. \

  #strong[Dataset.] `medical_cost_personal_dataset.csv`. \

  #strong[Scenario.] An insurer wants to explain patterns in medical charges, identify possible interactions, and distinguish unusual records from invalid ones.

  #include "visuals/04-flow.typ"

  #labsetup[
    Run the complete script from the course folder in a fresh R session. Follow its comment headings as you work through the steps.

    ```terminal
    Rscript all_experiments/lab04_eda.R
    ```
  ]

  #labstep[Step 1 · Load, validate and prepare the data]

  #lstinput("/DATA SCIENCE/all_experiments/lab04_eda.R", first: 1, last: 8, lang: "r")

  #labstep[Step 2 · Summarise the shape of medical charges]

  #include "visuals/04-trace.typ"

  #include "visuals/04-worked-case.typ"

  #lstinput("/DATA SCIENCE/all_experiments/lab04_eda.R", first: 9, last: 19, lang: "r")

  #labstep[Step 3 · Inspect flagged records before excluding any row]

  #lstinput("/DATA SCIENCE/all_experiments/lab04_eda.R", first: 20, last: 26, lang: "r")

  #labnext[you have counted and inspected the flagged records before proposing any exclusions.]

  #labstep[Step 4 · Compare smoking groups]

  #lstinput("/DATA SCIENCE/all_experiments/lab04_eda.R", first: 27, last: 33, lang: "r")

  Use the smoking-group comparison as one of the comparisons in the EDA brief.

  #labstep[Step 5 · Compare regions cautiously]

  #lstinput("/DATA SCIENCE/all_experiments/lab04_eda.R", first: 34, last: 41, lang: "r")

  #labstep[Step 6 · Compare overall and conditional relationships]

  #lstinput("/DATA SCIENCE/all_experiments/lab04_eda.R", first: 42, last: 60, lang: "r")

  Build the EDA brief with three graphics and up to six evidence statements. State each comparison or relationship, its direction and size where applicable, and a limitation.

  #labstep[Step 7 · Extension · Compare age bands within smoking groups]

  #lstinput("/DATA SCIENCE/all_experiments/lab04_eda.R", first: 61, last: 65, lang: "r")

  Use the #link(<ch:eda>)[chapter explanation] to trace what changed at each step.

  #include "visuals/04-exploratory-analysis-chapter.typ"

  #labstep[Extend your result]

  Inspect one unusually high charge against similar-age records in the same smoking group. Explain what is unusual and what missing information prevents a causal explanation.

  Use the pattern as a hypothesis for further testing. Evidence from these same data does not independently confirm it.
]
