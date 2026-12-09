#import "/.shared/typst/utp.typ": *
#unit("labs", "09-validation-preprocessing")

#labsection(9, label: <sec:lab09>)[Validate an imbalanced classifier without leakage]

#labproject[Validation and preprocessing: evaluate the process, not one lucky split][
  #strong[Coverage.] Chapter~#ref(<ch:validation>). \

  #strong[Goal.] Use stratified folds and fold-local preprocessing. Compare thresholds and metric variability, and distinguish discrimination from calibration. \

  #strong[Datasets.] `credit_card_fraud_dataset.csv`; Heart Failure is used for a calibration extension. \

  #strong[Scenario.] Fraud is rare. Use threshold-sensitive metrics to judge whether the modelling process is operationally useful.

  #include "visuals/09-flow.typ"

  #labsetup[
    Run the complete script from the course folder in a fresh R session. Follow its comment headings as you work through the steps.

    ```terminal
    Rscript all_experiments/lab09_validation.R
    ```
  ]

  #labstep[Step 1 · Load, validate and prepare the data]

  #lstinput("/DATA SCIENCE/all_experiments/lab09_validation.R", first: 1, last: 11, lang: "r")

  #labstep[Step 2 · Create stratified fold labels]

  #include "visuals/09-trace.typ"

  #lstinput("/DATA SCIENCE/all_experiments/lab09_validation.R", first: 12, last: 43, lang: "r")

  #include "visuals/09-worked-case.typ"

  #lstinput("/DATA SCIENCE/all_experiments/lab09_validation.R", first: 44, last: 75, lang: "r")

  #lstinput("/DATA SCIENCE/all_experiments/lab09_validation.R", first: 76, last: 81, lang: "r")

  #labnext[scaling is fitted inside each training fold and you have the majority-class baseline, five-fold metric summary and one measure of variability. Explain in one sentence how fitting a scaler globally would leak information.]

  #labstep[Step 3 · Compare thresholds when missing fraud costs five times a false alarm]

  #lstinput("/DATA SCIENCE/all_experiments/lab09_validation.R", first: 82, last: 88, lang: "r")

  Once you have compared the metric means and spread, recommend a threshold and state its assumed error costs. The `cost_5_to_1` column applies only to its stated ratio.

  #labstep[Step 4 · Extension · Check Heart Failure calibration on a fresh holdout split]

  #lstinput("/DATA SCIENCE/all_experiments/lab09_validation.R", first: 89, last: 113, lang: "r")

  Use the #link(<ch:validation>)[chapter explanation] to trace what changed at each step.

  #include "visuals/09-validation-preprocessing-chapter.typ"

  #labstep[Extend your result]

  Compare two thresholds at the stated cost ratio, then repeat with a second ratio. Explain whether the best decision threshold changes even when predicted probabilities stay fixed.

]
