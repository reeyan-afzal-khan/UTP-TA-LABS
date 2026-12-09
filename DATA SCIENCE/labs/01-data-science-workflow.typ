#import "/.shared/typst/utp.typ": *
#unit("labs", "01-data-science-workflow")

#labsection(1, label: <sec:lab01>)[Frame a question and build a reproducible data profile]

#labproject[Guided workflow: from question to evidence][
  #strong[Coverage.] Chapter~#ref(<ch:workflow>). \

  #strong[Goal.] Frame an estimable question, identify variable roles, profile the data, and document your R environment. \

  #strong[Dataset.] `bike_sharing_dataset_day.csv`. \

  #strong[Scenario.] A bike-sharing operator needs a first assessment of daily demand. Define what one row represents and which variables can answer the question.

  #include "visuals/01-flow.typ"

  #labsetup[
    Run the complete script from the course folder in a fresh R session. Follow its comment headings as you work through the steps.

    ```terminal
    Rscript all_experiments/lab01_workflow.R
    ```
  ]

  #labstep[Step 1 · Load, validate and prepare the data]

  #lstinput("/DATA SCIENCE/all_experiments/lab01_workflow.R", first: 1, last: 16, lang: "r")

  #labstep[Step 2 · Profile variable types, missingness and distinct values]

  #include "visuals/01-trace.typ"

  #include "visuals/01-worked-case.typ"

  #lstinput("/DATA SCIENCE/all_experiments/lab01_workflow.R", first: 17, last: 26, lang: "r")

  #labnext[the profile records column types, missingness and distinct counts. Start the analysis note with the observational unit, the three questions and this profile.]

  #labstep[Step 3 · Question 1 · Summarise typical daily demand and its variability]

  #lstinput("/DATA SCIENCE/all_experiments/lab01_workflow.R", first: 27, last: 31, lang: "r")

  #labstep[Step 4 · Question 2 · Compare demand on working and non-working days]

  #lstinput("/DATA SCIENCE/all_experiments/lab01_workflow.R", first: 32, last: 40, lang: "r")

  #labstep[Step 5 · Question 3 · Measure the association with normalised temperature]

  #lstinput("/DATA SCIENCE/all_experiments/lab01_workflow.R", first: 41, last: 44, lang: "r")

  Write two numerical findings as complete evidence statements.

  #labstep[Step 6 · Plot daily demand and its centred 30-day average]

  #lstinput("/DATA SCIENCE/all_experiments/lab01_workflow.R", first: 45, last: 60, lang: "r")

  Add the time-series figure to the analysis note. A centred average uses observations on both sides of a date, so it describes past demand.

  Use the #link(<ch:workflow>)[chapter explanation] to trace what changed at each step.

  #include "visuals/01-data-science-workflow-chapter.typ"

  #labstep[Extend your result]

  Choose one descriptive and one association question. State the rows and variables needed, produce the relevant summaries and distinguish the pattern observed from its possible explanation.

  Keep the analysis note to one page. State one limitation, propose one next analysis step and name the extra evidence required for an operational decision. Consider seasonality, registration status or weather.
]
