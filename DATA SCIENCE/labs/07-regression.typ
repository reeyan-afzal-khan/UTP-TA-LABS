#import "/.shared/typst/utp.typ": *
#unit("labs", "07-regression")

#labsection(7, label: <sec:lab07>)[Build and diagnose a regression model]

#labproject[Regression: predict, benchmark, and diagnose][
  #strong[Coverage.] Chapter~#ref(<ch:regression>). \

  #strong[Goal.] Compare holdout metrics with a baseline, diagnose residuals, and test whether a categorical feature improves predictions without leakage. \

  #strong[Dataset.] `ames_housing_dataset.csv`. \

  #strong[Scenario.] Build a first house-price model. Measure its error on unseen records and identify where it fails.

  #include "visuals/07-flow.typ"

  #labsetup[
    Run the complete script from the course folder in a fresh R session. Follow its comment headings as you work through the steps.

    ```terminal
    Rscript all_experiments/lab07_regression.R
    ```
  ]

  #labstep[Step 1 · Load, validate and prepare the data]

  #lstinput("/DATA SCIENCE/all_experiments/lab07_regression.R", first: 1, last: 27, lang: "r")

  #labstep[Step 2 · Use the training median as a constant baseline]

  #include "visuals/07-trace.typ"

  #include "visuals/07-worked-case.typ"

  #lstinput("/DATA SCIENCE/all_experiments/lab07_regression.R", first: 28, last: 57, lang: "r")

  #labnext[the baseline is fitted on training rows and the baseline and model scores use the same target rows.]

  #labstep[Step 3 · Check whether overall error hides worse predictions for expensive homes]

  #lstinput("/DATA SCIENCE/all_experiments/lab07_regression.R", first: 58, last: 65, lang: "r")

  Record the baseline and model metrics, two diagnostic plots and one subgroup error summary.

  #labstep[Step 4 · Extension · Add `Neighborhood` using the same split]

  #lstinput("/DATA SCIENCE/all_experiments/lab07_regression.R", first: 66, last: 74, lang: "r")

  #labstep[Step 5 · Find levels absent from the training set]

  #lstinput("/DATA SCIENCE/all_experiments/lab07_regression.R", first: 75, last: 97, lang: "r")

  For the `Neighborhood` extension, report which test rows have categories present in training.

  Use the #link(<ch:regression>)[chapter explanation] to trace what changed at each step.

  #include "visuals/07-regression-chapter.typ"

  #labstep[Extend your result]

  Inspect one large residual in the original record. Compare expensive-home error with overall error, reporting both sample sizes and the baseline on each segment.

  Write a short model card with the intended use, strongest observed limitation and one improvement to test next. Interpret performance relative to that use and the baseline. Training $R^2$ alone cannot establish predictive performance.
]
