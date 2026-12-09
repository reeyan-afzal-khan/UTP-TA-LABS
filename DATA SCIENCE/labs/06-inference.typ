#import "/.shared/typst/utp.typ": *
#unit("labs", "06-inference")

#labsection(6, label: <sec:lab06>)[Quantify uncertainty with bootstrap and permutation logic]

#labproject[Sampling and inference: estimate, quantify, challenge][
  #strong[Coverage.] Chapter~#ref(<ch:inference>). \

  #strong[Goal.] Define an estimand, estimate an effect size and bootstrap interval, and interpret a permutation test in light of the study design. \

  #strong[Dataset.] `student_performance_dataset.csv`. \

  #strong[Scenario.] Compare grades for students with and without higher-education aspirations. Quantify the difference and separate association from causation.

  #include "visuals/06-flow.typ"

  #labsetup[
    Run the complete script from the course folder in a fresh R session. Follow its comment headings as you work through the steps.

    ```terminal
    Rscript all_experiments/lab06_inference.R
    ```
  ]

  #labstep[Step 1 · Load, validate and prepare the data]

  #lstinput("/DATA SCIENCE/all_experiments/lab06_inference.R", first: 1, last: 24, lang: "r")

  #labstep[Step 2 · Bootstrap an interval for the mean difference]

  #include "visuals/06-trace.typ"

  #include "visuals/06-worked-case.typ"

  #lstinput("/DATA SCIENCE/all_experiments/lab06_inference.R", first: 25, last: 35, lang: "r")

  Record the observed effect, the 95% interval and the bootstrap distribution graphic. Resampling within groups estimates uncertainty for the observed contrast.

  #labstep[Step 3 · Permute group labels under no association]

  #lstinput("/DATA SCIENCE/all_experiments/lab06_inference.R", first: 36, last: 55, lang: "r")

  #labnext[you have the permutation p-value alongside the effect and its interval. Shuffling labels gives a no-association reference for these observational groups.]

  #labstep[Step 4 · Audit potential confounders]

  #lstinput("/DATA SCIENCE/all_experiments/lab06_inference.R", first: 56, last: 64, lang: "r")

  #labstep[Step 5 · Sensitivity check · Compare within prior-grade quartiles (G2)]

  #lstinput("/DATA SCIENCE/all_experiments/lab06_inference.R", first: 65, last: 75, lang: "r")

  Use the #link(<ch:inference>)[chapter explanation] to trace what changed at each step.

  #include "visuals/06-inference-chapter.typ"

  #labstep[Extend your result]

  Repeat with a different seed and compare interval endpoints. Then inspect prior-grade bands and explain why an observational association cannot isolate the causal effect of aspiration.

  Write four sentences covering magnitude, uncertainty, evidence against the null and one study-design limitation. Report the effect size alongside its uncertainty.
]
