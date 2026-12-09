#import "/.shared/typst/utp.typ": *

#roadmap(
  [Machine Learning],
  [Prepare data, choose a learning method, and test the model in context.],
  (
    [Set up the toolkit],
    [Python environment · Notebooks · NumPy · pandas],
    [Verify the environment and run a first notebook.],
    [#link(<ch:toolkit>)[Setup] · #link(<ch:pydata>)[Python toolkit]],
  ),
  (
    [Prepare data and features],
    [Exploratory analysis · Similarity · Distributions · Features],
    [Profile a dataset and fit feature transforms on training data.],
    [#link(<ch:data>)[Data preparation] \ #link(<sec:lab00-data-toolkit-eda>)[Lab 0] · #link(<sec:lab01-features>)[Lab 1]],
  ),
  (
    [Supervised learning],
    [Regression · Classification · Validation · Model families],
    [Predict a known target and compare families on held-out labels.],
    [#link(<ch:supervised>)[Supervised workflow] \ #link(<sec:lab02-supervised-workflow>)[Lab 2] · #link(<sec:lab03-supervised-models>)[Lab 3]],
  ),
  (
    [Unsupervised learning],
    [Clustering · PCA · Anomaly scores · Recommenders],
    [Find structure without target labels and check its stability.],
    [#link(<ch:unsupervised>)[Unsupervised workflow] \ #link(<sec:lab04-clustering-pca>)[Lab 4]],
  ),
  (
    [Limited labels and rewards],
    [Semi-supervised learning · Active learning · Reinforcement],
    [Show how fewer labels or a new reward changes behavior.],
    [#link(<sec:lab05-anomaly-limited-labels>)[Lab 5] · #link(<sec:lab06-reinforcement>)[Lab 6]],
  ),
  (
    [Deep learning],
    [Neural networks · Training · CNNs · Sequence models],
    [Test image and time-series models against baselines.],
    [#link(<ch:deep>)[Neural networks] \ #link(<sec:lab07-cnn>)[Lab 7] · #link(<sec:lab08-lstm>)[Lab 8]],
  ),
  (
    [Text models and deployment],
    [Text features · Serving · Data contracts · Drift],
    [Evaluate a text model and check a deployed service for drift.],
    [#link(<ch:text>)[Text models] \ #link(<sec:lab09-learning-from-text>)[Lab 9] · #link(<sec:lab10-end-to-end-project>)[Lab 10]],
  ),
  (
    [Compare and deliver a model],
    [Baselines · Model comparison · Error analysis · Model card],
    [Compare three model families and justify your choice.],
    [#link(<ch:capstone>)[Project brief]],
  ),
  final-label: [Capstone],
  resources: [#link(<fig:ml-map>)[Choose a learning task] · #link(<ch:evaluation>)[Evaluation metrics] · #link(<ch:serving>)[Serving and monitoring]],
)
