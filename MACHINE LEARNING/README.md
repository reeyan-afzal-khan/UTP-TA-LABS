# Machine Learning

Follow the machine-learning workflow from data exploration and features to models, evaluation and
deployment. The 11 worked Python labs use public datasets and include supervised learning, clustering,
reinforcement learning, neural networks and text modeling.

**Before you start.** Clone the full repository and install 64-bit Python 3.12, 3.13, or 3.14.
[Book (PDF)](../.all-pdfs/machine-learning/ML-Book.pdf) · [All courses](../README.md)

## 1. Set up the lab

Open a terminal in the course folder. Run `.\setup_lab\setup.bat` on Windows or `sh setup_lab/setup.sh` on
macOS or Linux. Add `--check` to verify an existing environment. The [setup guide](setup_lab/README.md)
shows how to start JupyterLab and covers PyTorch on Apple Silicon and Intel Macs.

## 2. Run the first lab

Start JupyterLab from the course folder with the course interpreter. Open [Lab 0: Python Data Toolkit
and Exploratory Data Analysis](all_experiments/lab00_data_toolkit_eda/lab00_data_toolkit_eda_worked.ipynb)
and choose **Restart Kernel and Run All Cells**. Check the summaries and figures generated under
`results/lab00/`. Work in a copy if you want to change the supplied notebook.

## 3. Find the remaining labs

| Lab | Lab sheet | Read first | Worked notebook | Datasets |
| --- | --- | --- | --- | --- |
| 0 | [Python data toolkit and exploratory data analysis](labs/00-data-toolkit-eda.typ) | Ch. 3, 7 | [lab00_data_toolkit_eda_worked](all_experiments/lab00_data_toolkit_eda/lab00_data_toolkit_eda_worked.ipynb) | Heart disease |
| 1 | [Feature engineering and feature selection](labs/01-features.typ) | Ch. 4, 9 | [lab01_features_worked](all_experiments/lab01_features/lab01_features_worked.ipynb) | Hotel booking demand, Telco churn, bank marketing |
| 2 | [Supervised learning I: regression, classification, and the workflow](labs/02-supervised-workflow.typ) | Ch. 10–14 | [lab02_supervised_workflow_worked](all_experiments/lab02_supervised_workflow/lab02_supervised_workflow_worked.ipynb) | Used-car listings (Cars.com), hotel booking demand, Telco churn |
| 3 | [Supervised learning II: model families](labs/03-supervised-models.typ) | Ch. 15–18 | [lab03_supervised_models_worked](all_experiments/lab03_supervised_models/lab03_supervised_models_worked.ipynb) | Lending Club loans, used-car listings, SMS spam (Try-it) |
| 4 | [Unsupervised learning I: clustering and PCA](labs/04-clustering-pca.typ) | Ch. 20–22 | [lab04_clustering_pca_worked](all_experiments/lab04_clustering_pca/lab04_clustering_pca_worked.ipynb) | Online Retail II invoices, wood surface defects |
| 5 | [Unsupervised learning II: anomaly detection and limited labels](labs/05-anomaly-limited-labels.typ) | Ch. 23, 25 | [lab05_anomaly_limited_labels_worked](all_experiments/lab05_anomaly_limited_labels/lab05_anomaly_limited_labels_worked.ipynb) | ULB card fraud, Banking77 support messages |
| 6 | [Reinforcement learning](labs/06-reinforcement.typ) | Ch. 26 | [lab06_reinforcement_worked](all_experiments/lab06_reinforcement/lab06_reinforcement_worked.ipynb) | none (the notebook builds a GridWorld) |
| 7 | [Deep learning I: a first neural network and a CNN for images](labs/07-deep-learning-cnn.typ) | Ch. 27–29 | [lab07_deep_learning_cnn_worked](all_experiments/lab07_deep_learning_cnn/lab07_deep_learning_cnn_worked.ipynb) | Wood surface defects |
| 8 | [Deep learning II: an LSTM for time series](labs/08-deep-learning-lstm.typ) | Ch. 30 (with 28 and 4) | [lab08_deep_learning_lstm_worked](all_experiments/lab08_deep_learning_lstm/lab08_deep_learning_lstm_worked.ipynb) | Portuguese electricity load, 2011–2014 |
| 9 | [Learning from text](labs/09-learning-from-text.typ) | Ch. 31 | [lab09_learning_from_text_worked](all_experiments/lab09_learning_from_text/lab09_learning_from_text_worked.ipynb) | SMS spam, Banking77 support messages |
| 10 | [The end-to-end project](labs/10-end-to-end-project.typ) | Ch. 32–33 | [lab10_end_to_end_project_worked](all_experiments/lab10_end_to_end_project/lab10_end_to_end_project_worked.ipynb) | Hotel booking demand |
| | [Capstone project](chapters/capstone-project.typ) | all | | your choice |

### Stages at a glance

| Stage | Chapters | Starts on page | Labs |
| --- | --- | --- | --- |
| Setup | 1 | 1 | |
| 1 Orientation and Tools | 2–3 | 7 | |
| 2 Foundations Shared by Machine Learning | 4–9 | 27 | 0, 1 |
| 3 Supervised Learning | 10–19 | 132 | 2, 3 |
| 4 Unsupervised Learning | 20–24 | 258 | 4 |
| 5 Limited Labels and Rewards | 25–26 | 316 | 5, 6 |
| 6 Deep Learning | 27–30 | 356 | 7, 8 |
| 7 Language and Products | 31–33 | 417 | 9, 10 |
| Capstone project | | 512 | |

Lab 5 practises Chapters 23 and 25, so its sheet comes after Chapter 25, at the start of Stage 5. Stage 4 ends with
recommender systems (Chapter 24), built on the same online shop as Lab 4.

## If you get stuck

| What you see | What to do |
| --- | --- |
| A notebook cannot find its packages | Start JupyterLab with the course interpreter. In VS Code, select that interpreter as the notebook kernel. |
| A notebook cannot find its dataset | Open the worked notebook in its own lab folder under `all_experiments/`. The data stays in the repository's `all_datasets/` tree. |
| PyTorch was skipped on Intel macOS | Use Linux in a VM or a course-provided Linux runtime for Labs 7–8 and the PyTorch demos. |
| GPU results differ from the reference outputs | The reference outputs came from a CPU run. See the [notebook guide](all_experiments/README.md) for kernel and device details. |

## Keep reading

- [Published book](../.all-pdfs/machine-learning/ML-Book.pdf) and [Typst entry point](main.typ).
- [Notebook guide](all_experiments/README.md), [dataset cards](all_datasets/README.md),
  and [trained models and model cards](models).
- [Book verification scripts](all_experiments/book_checks) and [Lab 10 booking project](all_experiments/lab10_end_to_end_project/booking_project).
- [Submit lab work with Git](../0.GIT-REPO-SUBMISSION/README.md).

Notebooks write figures and tables to `results/labNN/` and save trained models to `models/`.
The reference outputs came from Python 3.13.9, NumPy 2.3.5, pandas 2.3.3, Matplotlib 3.10.6,
scikit-learn 1.7.2, PyTorch 2.11.0, Flask 3.1.2 and Streamlit 1.51.0.

### Build and publish

From the repository root, follow the [Typst setup guide](../.typst-setup/README.md), then run
`python .typst-setup/scripts/build.py ML` for a local build or
`python .typst-setup/scripts/publish.py ML` to generate the book and individual PDF bundles.
