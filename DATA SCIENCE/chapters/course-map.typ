#import "/.shared/typst/utp.typ": *

#roadmap(
  [Introduction to Data Science],
  [Turn an answerable question into a reproducible R analysis.],
  (
    [Frame the question and audit the data],
    [R workflow · Units of observation · Data types · Missing values],
    [Write an answerable question and produce a reproducible data profile.],
    [#link(<ch:workflow>)[Workflow] \ #link(<sec:lab01>)[Lab 1] · #link(<sec:lab02>)[Lab 2]],
  ),
  (
    [Prepare and explore],
    [Wrangling · Time-based features · Distributions · Subgroups],
    [Prepare an analysis table and explain a pattern that differs by subgroup.],
    [#link(<ch:wrangling>)[Wrangling] \ #link(<sec:lab03>)[Lab 3] · #link(<sec:lab04>)[Lab 4]],
  ),
  (
    [Show patterns and quantify uncertainty],
    [Chart design · Sampling · Bootstrap intervals · Permutation tests],
    [Create a chart that answers a question and use resampling to check a claim.],
    [#link(<ch:inference>)[Inference] \ #link(<sec:lab05>)[Lab 5] · #link(<sec:lab06>)[Lab 6]],
  ),
  (
    [Build and validate predictions],
    [Regression · Classification · Decision thresholds · Leakage],
    [Compare models on held-out data and explain where their predictions fail.],
    [#link(<sec:lab07>)[Lab 7] · #link(<sec:lab08>)[Lab 8] · #link(<sec:lab09>)[Lab 9]],
  ),
  (
    [Discover structure],
    [Scaling · Clustering · Principal component analysis],
    [Interpret groups and explain what a lower-dimensional view preserves.],
    [#link(<ch:unsupervised>)[Unsupervised learning] \ #link(<sec:lab10>)[Lab 10]],
  ),
  (
    [Deliver an end-to-end analysis],
    [Data provenance · Method choice · Validation · Limitations],
    [Submit a reproducible analysis with figures that support your conclusion.],
    [#link(<ch:capstone>)[Project brief]],
  ),
  final-label: [Capstone],
  resources: [#link(<ch:toolkit>)[R setup] · #link(<sec:lab-datasets>)[Lab dataset index] · #link(<fig:analytical-cycle>)[Analytical cycle]],
)
