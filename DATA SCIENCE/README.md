# Introduction to Data Science

Use R to frame questions, audit and explore data, and evaluate statistical and predictive models. The course has ten practicals and an end-to-end capstone.

**Before you start**, install R and open a terminal in the `DATA SCIENCE` folder. RStudio is optional for running the practicals. [Install R](https://cran.r-project.org/) · [Install RStudio](https://posit.co/download/rstudio-desktop/)

## 1. Set up the lab

Use the command for your operating system to check R against the first practical and install the five packages used in the chapters.

| System | Command |
| --- | --- |
| Windows | `.\setup_lab\setup.bat` |
| macOS or Linux | `sh setup_lab/setup.sh` |

Add `--check --labs-only` to verify R and the bundled Lab 1 data without installing packages. The [setup guide](setup_lab/README.md) covers R installation, package setup, and selecting an existing R installation.

## 2. Run the first lab

Read [Lab 1](labs/01-data-science-workflow.typ), then run the worked script. Confirm that the output shows 731 daily records, zero count-total mismatches, and plots in `.lab-output/`.

| System | Command |
| --- | --- |
| Windows | `.\setup_lab\setup.bat --run lab01_workflow.R` |
| macOS or Linux | `sh setup_lab/setup.sh --run lab01_workflow.R` |

You can also run `Rscript all_experiments/lab01_workflow.R` from the course folder, or open the script in RStudio and choose **Source** with the course folder as the working directory.

## 3. Find the remaining labs

Use the Typst lab sheets with the runnable scripts and bundled datasets below. Treat files in `all_datasets/` as source data. [Dataset guide](all_datasets/DATASET_GUIDE.md)

| Lab | Lab sheet | Read first | Script | Datasets |
| --- | --- | --- | --- | --- |
| 1 | [Frame a question and build a reproducible data profile](labs/01-data-science-workflow.typ) | Ch. 1–2 | [lab01_workflow.R](all_experiments/lab01_workflow.R) | bike sharing (day) |
| 2 | [Audit missingness, categories, and validity](labs/02-data-quality.typ) | Ch. 3 | [lab02_data_quality.R](all_experiments/lab02_data_quality.R) | Iris, Titanic; Ames housing and red wine as extensions |
| 3 | [Reshape time-aware data and engineer defensible features](labs/03-data-wrangling.typ) | Ch. 4 | [lab03_wrangling.R](all_experiments/lab03_wrangling.R) | bike sharing (hour) |
| 4 | [Explore distributions, subgroups, and relationships](labs/04-exploratory-analysis.typ) | Ch. 5 | [lab04_eda.R](all_experiments/lab04_eda.R) | medical cost |
| 5 | [Design graphics that answer a question](labs/05-visualization.typ) | Ch. 6 | [lab05_visualization.R](all_experiments/lab05_visualization.R) | red wine quality; bike sharing (hour) as an extension |
| 6 | [Quantify uncertainty with bootstrap and permutation logic](labs/06-inference.typ) | Ch. 7 | [lab06_inference.R](all_experiments/lab06_inference.R) | student performance |
| 7 | [Build and diagnose a regression model](labs/07-regression.typ) | Ch. 8 | [lab07_regression.R](all_experiments/lab07_regression.R) | Ames housing |
| 8 | [Evaluate probabilistic classification](labs/08-classification.typ) | Ch. 9 | [lab08_classification.R](all_experiments/lab08_classification.R) | heart failure; breast cancer and digits as extensions |
| 9 | [Validate an imbalanced classifier without leakage](labs/09-validation-preprocessing.typ) | Ch. 10 | [lab09_validation.R](all_experiments/lab09_validation.R) | credit card fraud; heart failure for calibration |
| 10 | [Discover structure with clustering and PCA](labs/10-unsupervised-learning.typ) | Ch. 11 | [lab10_unsupervised.R](all_experiments/lab10_unsupervised.R) | mall customers, wine recognition |
| | [Capstone project](chapters/capstone-project.typ) | all | | your choice |

## If you get stuck

| What you see | What to do |
| --- | --- |
| The launcher cannot find Rscript | Install R, reopen the terminal, and retry. Use the `RSCRIPT` option in the [setup guide](setup_lab/README.md) for a custom installation. |
| R cannot read a dataset | Keep `all_datasets/` beside `all_experiments/` and run from the course folder. |
| A chapter package cannot install or load | Confirm that the R user library is writable. Add `--labs-only` if you only need the base-R practicals. |

## Keep reading

The [complete book](../.all-pdfs/data-science/DS-Book.pdf) contains every lab sheet and the capstone. The course map and chapters are in [`chapters/`](chapters), and the figures are listed in the [figure manifest](figures/MANIFEST.md). [All courses](../README.md)

| Stage | Chapters | Starts on page | Labs |
| --- | --- | --- | --- |
| 1 Foundations: Questions, Data, and Reproducibility | 1–3 | 1 | 1, 2 |
| 2 Working with Data and Finding Patterns | 4–6 | 26 | 3, 4, 5 |
| 3 Uncertainty and Predictive Modelling | 7–10 | 50 | 6, 7, 8, 9 |
| 4 Unsupervised Learning and Integration | 11 | 91 | 10 |
| Capstone: an end-to-end analysis | 12 | 101 | |

### Build and preview

Open the repository root in VS Code and preview [`main.typ`](main.typ) with Tinymist. From the repository root, run `python .typst-setup/scripts/build.py DS` for a local build, or `python .typst-setup/scripts/publish.py DS` to regenerate the lab bundles. [Typst setup](../.typst-setup/README.md) · [Published outputs](../.all-pdfs/data-science)
