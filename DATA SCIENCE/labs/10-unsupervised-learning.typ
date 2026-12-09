#import "/.shared/typst/utp.typ": *
#unit("labs", "10-unsupervised-learning")

#labsection(10, label: <sec:lab10>)[Discover structure with clustering and PCA]

#labproject[Unsupervised learning: discover structure without inventing meaning][
  #strong[Coverage.] Chapter~#ref(<ch:unsupervised>). \

  #strong[Goal.] Scale distance features, justify and test the stability of $k$, and profile clusters in original units. Fit PCA without labels and interpret its variance and loadings. \

  #strong[Datasets.] `mall_customers_dataset.csv` and `wine_recognition_dataset.csv`. \

  #strong[Scenario.] Find useful customer groups and compress correlated chemical measurements. Use diagnostics and domain context to interpret the results.

  #include "visuals/10-flow.typ"

  #labsetup[
    Run the complete script from the course folder in a fresh R session. Follow its comment headings as you work through the steps.

    ```terminal
    Rscript all_experiments/lab10_unsupervised.R
    ```
  ]

  #labstep[Step 1 · Load, validate and prepare the data]

  #lstinput("/DATA SCIENCE/all_experiments/lab10_unsupervised.R", first: 1, last: 6, lang: "r")

  #labstep[Step 2 · Part A · Segment customers with k-means]

  #include "visuals/10-trace.typ"

  #lstinput("/DATA SCIENCE/all_experiments/lab10_unsupervised.R", first: 7, last: 12, lang: "r")

  #labstep[Step 3 · Compare $k$ values using total within-cluster sum of squares]

  #lstinput("/DATA SCIENCE/all_experiments/lab10_unsupervised.R", first: 13, last: 27, lang: "r")

  #labstep[Step 4 · Justify or challenge the teaching choice of $k = 5$]

  #lstinput("/DATA SCIENCE/all_experiments/lab10_unsupervised.R", first: 28, last: 41, lang: "r")

  Record a cluster-selection diagnostic and a cluster profile. Use customer “type” labels only when the feature profiles are stable and the labels make sense for a real decision.

  #labstep[Step 5 · Check co-clustering agreement across seeds despite label changes]

  #lstinput("/DATA SCIENCE/all_experiments/lab10_unsupervised.R", first: 42, last: 65, lang: "r")

  #labstep[Step 6 · Part B · Fit PCA on chemical measurements with labels withheld]

  #include "visuals/10-worked-case.typ"

  #lstinput("/DATA SCIENCE/all_experiments/lab10_unsupervised.R", first: 66, last: 97, lang: "r")

  #labnext[your explained-variance summary reaches 80% at five components. Square and normalise `pca$sdev` to derive those proportions. The first two components leave about 44.59% unrepresented, regardless of the sign of their loadings.]

  #labstep[Step 7 · Add labels after PCA to interpret the scores]

  #lstinput("/DATA SCIENCE/all_experiments/lab10_unsupervised.R", first: 98, last: 105, lang: "r")

  Keep the PCA score plot. Name a component only when its loading pattern and domain meaning justify that interpretation.

  Use the #link(<ch:unsupervised>)[chapter explanation] to trace what changed at each step.

  #include "visuals/10-unsupervised-learning-chapter.typ"

  #labstep[Extend your result]

  Describe one cluster’s size and feature profile. Compare a two-component projection with the full scaled representation and identify distinctions the plot can hide.

  For each task, write two sentences stating what the algorithm found and what it means in context.
]
