#import "/.shared/typst/utp.typ": *
#unit("labs", "02-data-quality")

#labsection(2, label: <sec:lab02>)[Audit missingness, categories, and validity]

#labproject[Data-quality audit: define rules before cleaning][
  #strong[Coverage.] Chapter~#ref(<ch:quality>). \

  #strong[Goal.] Distinguish missing, invalid, inconsistent, duplicate and structurally absent values. Choose treatments that fit the analysis. \

  #strong[Datasets.] `iris_dataset.csv` and `titanic_dataset.csv`; Ames Housing and Red Wine Quality are used as extensions. \

  #strong[Scenario.] Audit data from several sources for fitness, and document the rule behind each change.

  #include "visuals/02-flow.typ"

  #labsetup[
    Run the complete script from the course folder in a fresh R session. Follow its comment headings as you work through the steps.

    ```terminal
    Rscript all_experiments/lab02_data_quality.R
    ```
  ]

  #labstep[Step 1 · Load, validate and prepare the data]

  #lstinput("/DATA SCIENCE/all_experiments/lab02_data_quality.R", first: 1, last: 26, lang: "r")

  #labstep[Step 2 · Standardise labels and preserve raw categories]

  #include "visuals/02-trace.typ"

  #lstinput("/DATA SCIENCE/all_experiments/lab02_data_quality.R", first: 27, last: 48, lang: "r")

  Record every issue in a data-quality log using #emph[rule $arrow.r$ evidence $arrow.r$ action $arrow.r$ consequence].

  #labstep[Step 3 · Document a derived age field and keep the original]

  #include "visuals/02-worked-case.typ"

  #lstinput("/DATA SCIENCE/all_experiments/lab02_data_quality.R", first: 49, last: 68, lang: "r")

  #labnext[you can identify the changed rows, reproduce the count, and recover the original ages. For prediction, learn imputation values from the training rows only.]

  #labstep[Step 4 · Extension A · Inspect missing fields in Ames Housing]

  #lstinput("/DATA SCIENCE/all_experiments/lab02_data_quality.R", first: 69, last: 78, lang: "r")

  #labstep[Step 5 · Extension B · Investigate identical feature rows in Red Wine Quality]

  #lstinput("/DATA SCIENCE/all_experiments/lab02_data_quality.R", first: 79, last: 85, lang: "r")

  Use the #link(<ch:quality>)[chapter explanation] to trace what changed at each step.

  #include "visuals/02-data-quality-chapter.typ"

  #labstep[Extend your result]

  Audit one cleaning decision with before/after values and a reason. Compare the relevant distribution before and after treatment, including the count of observations.

  Record at least one issue you leave unchanged and explain what evidence is missing. Make each decision auditable using the original and derived values.
]
