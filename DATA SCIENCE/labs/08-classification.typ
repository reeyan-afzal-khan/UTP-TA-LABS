#import "/.shared/typst/utp.typ": *
#unit("labs", "08-classification")

#labsection(8, label: <sec:lab08>)[Evaluate probabilistic classification]

#labproject[Classification: preserve probabilities and make error trade-offs explicit][
  #strong[Coverage.] Chapter~#ref(<ch:classification>). \

  #strong[Goal.] Fit logistic regression on a stratified split, compare threshold metrics, and distinguish binary from multiclass evaluation. \

  #strong[Datasets.] `heart_failure_dataset.csv`; Breast Cancer and Optical Digits are used as extensions. \

  #strong[Scenario.] Use a binary risk classifier to study probabilities, thresholds, and asymmetric errors in a statistical exercise.

  #include "visuals/08-flow.typ"

  #labsetup[
    Run the complete script from the course folder in a fresh R session. Follow its comment headings as you work through the steps.

    ```terminal
    Rscript all_experiments/lab08_classification.R
    ```
  ]

  #labstep[Step 1 · Load, validate and prepare the data]

  #lstinput("/DATA SCIENCE/all_experiments/lab08_classification.R", first: 1, last: 11, lang: "r")

  #labstep[Step 2 · Preserve class prevalence with a stratified split]

  #include "visuals/08-trace.typ"

  #lstinput("/DATA SCIENCE/all_experiments/lab08_classification.R", first: 12, last: 43, lang: "r")

  #include "visuals/08-worked-case.typ"

  #lstinput("/DATA SCIENCE/all_experiments/lab08_classification.R", first: 44, last: 52, lang: "r")

  #labstep[Step 3 · Read the reference confusion matrix at 0.50]

  #lstinput("/DATA SCIENCE/all_experiments/lab08_classification.R", first: 53, last: 59, lang: "r")

  Keep the holdout confusion matrix. In `cm`, rows are predicted and columns are observed.

  #labstep[Step 4 · Compare fitted probabilities with hard decisions]

  #lstinput("/DATA SCIENCE/all_experiments/lab08_classification.R", first: 60, last: 67, lang: "r")

  #labnext[you have a probability-distribution view, a threshold comparison and a row that changes class between 0.30 and 0.70. The probabilities for that row remain fixed.]

  #labstep[Step 5 · Extension A · Explore Breast Cancer feature geometry]

  #lstinput("/DATA SCIENCE/all_experiments/lab08_classification.R", first: 68, last: 79, lang: "r")

  #labstep[Step 6 · Extension B · Compare classes in high-dimensional Optical Digits data]

  #lstinput("/DATA SCIENCE/all_experiments/lab08_classification.R", first: 80, last: 94, lang: "r")

  Use the #link(<ch:classification>)[chapter explanation] to trace what changed at each step.

  #include "visuals/08-classification-chapter.typ"

  #labstep[Extend your result]

  Compute two confusion matrices and identify the records that change decision. Explain the false-positive/false-negative trade-off in the task’s context.

  In your decision note, state a hypothetical use case and explain which kind of error would cost more.
]
