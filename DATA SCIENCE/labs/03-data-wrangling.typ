#import "/.shared/typst/utp.typ": *
#unit("labs", "03-data-wrangling")

#labsection(3, label: <sec:lab03>)[Reshape time-aware data and engineer defensible features]

#labproject[Wrangling and feature engineering: build an analysis-ready table][
  #strong[Coverage.] Chapter~#ref(<ch:wrangling>). \

  #strong[Goal.] Build and validate derived variables while preserving what each row represents. Explain what aggregation hides. \

  #strong[Dataset.] `bike_sharing_dataset_hour.csv`. \

  #strong[Scenario.] A manager needs a traceable summary of commuting demand from hourly bike records.

  #include "visuals/03-flow.typ"

  #labsetup[
    Run the complete script from the course folder in a fresh R session. Follow its comment headings as you work through the steps.

    ```terminal
    Rscript all_experiments/lab03_wrangling.R
    ```
  ]

  #labstep[Step 1 · Load, validate and prepare the data]

  #lstinput("/DATA SCIENCE/all_experiments/lab03_wrangling.R", first: 1, last: 10, lang: "r")

  #labstep[Step 2 · Derive new fields and preserve source columns]

  #include "visuals/03-trace.typ"

  #lstinput("/DATA SCIENCE/all_experiments/lab03_wrangling.R", first: 11, last: 19, lang: "r")

  Write one reproducible sentence for each engineered column.

  #labstep[Step 3 · Use cyclical features to keep hour 23 close to hour 0]

  #include "visuals/03-worked-case.typ"

  #lstinput("/DATA SCIENCE/all_experiments/lab03_wrangling.R", first: 20, last: 23, lang: "r")

  Keep the original hour field, `hr`, for labelling.

  #labstep[Step 4 · Validate the engineered features]

  #lstinput("/DATA SCIENCE/all_experiments/lab03_wrangling.R", first: 24, last: 30, lang: "r")

  #labnext[your three validation checks pass. The cyclic coordinates have squared length near 1. If they do not, inspect the angle and confirm the columns correspond.]

  #labstep[Step 5 · Summarise 17,000+ observations as a demand profile]

  #lstinput("/DATA SCIENCE/all_experiments/lab03_wrangling.R", first: 31, last: 50, lang: "r")

  Keep the resulting grouped demand profile.

  #labstep[Step 6 · Plot the grouped demand profile]

  #lstinput("/DATA SCIENCE/all_experiments/lab03_wrangling.R", first: 51, last: 61, lang: "r")

  #labstep[Step 7 · Sensitivity check · Change the morning-peak end from 09:00 to 08:00]

  #lstinput("/DATA SCIENCE/all_experiments/lab03_wrangling.R", first: 62, last: 71, lang: "r")

  Use the #link(<ch:wrangling>)[chapter explanation] to trace what changed at each step.

  #include "visuals/03-data-wrangling-chapter.typ"

  #labstep[Extend your result]

  Reproduce one group summary directly from its raw rows. Shift a peak-hour boundary by one hour and identify the exact records whose category changes.

  Choose one feature to use in a demand model and one to treat carefully. Explain each choice using the variable’s meaning and its leakage or redundancy risk.
]
