# Artificial Intelligence

Learn and compare eight AI techniques through worked Python notebooks, including search, fuzzy logic,
robotics, natural language processing and genetic algorithms. The book closes with adversarial search.

**Before you start.** Clone the full repository and install 64-bit Python 3.12, 3.13, or 3.14.
[Book (PDF)](../.all-pdfs/artificial-intelligence/AI-Book.pdf) · [All courses](../README.md)

## 1. Set up the lab

Open a terminal in the course folder. Run `.\setup_lab\setup.bat` on Windows or `sh setup_lab/setup.sh` on
macOS or Linux. Add `--check` to verify an existing environment. The [setup guide](setup_lab/README.md)
covers JupyterLab and the optional Tesseract engine for live OCR in Lab 6.

## 2. Run the first lab

Start JupyterLab from `all_experiments/` using the course interpreter as shown in the setup guide.
Open [Search Foundations](all_experiments/lab01_search_foundations_worked.ipynb) and choose
**Restart Kernel and Run All Cells**. Check the route comparisons and the figures and tables written to
`results/lab01/`. Work in a copy of the notebook when changing the supplied experiment.

## 3. Find the remaining labs

Lab 8 uses Chapters 9 and 10. Chapter 11 has a game-search demo.

| Lab | Lab sheet | Read first | Worked notebook | Datasets |
| --- | --- | --- | --- | --- |
| 1 | [Search Foundations on an Airline Network](labs/01-search-foundations.typ) | Ch. 1A–2 | [lab01_search_foundations_worked](all_experiments/lab01_search_foundations_worked.ipynb) | OpenFlights airports and routes |
| 2 | [Heuristic Search on the Airline Network](labs/02-informed-search.typ) | Ch. 3 | [lab02_informed_search_worked](all_experiments/lab02_informed_search_worked.ipynb) | OpenFlights airports and routes |
| 3 | [Search Engineering: Package, Tests, CLI, and Benchmark](labs/03-search-consolidation.typ) | Ch. 4 | [lab03_search_engineering_worked](all_experiments/lab03_search_engineering_worked.ipynb) | OpenFlights airports and routes |
| 4 | [Fuzzy Logic and ANFIS with Air-Quality Data](labs/04-fuzzy-anfis.typ) | Ch. 5 | [lab04_fuzzy_anfis_worked](all_experiments/lab04_fuzzy_anfis_worked.ipynb) | UCI Air Quality |
| 5 | [Robotics: Sensor-to-Action Control](labs/05-robotics.typ) | Ch. 6 | [lab05_robotics_sensor_control_worked](all_experiments/lab05_robotics_sensor_control_worked.ipynb) | wall-following robot sensor readings |
| 6 | [NLP Foundations: Handwriting OCR Evaluation](labs/06-nlp-part-a.typ) | Ch. 7 | [lab06_handwriting_ocr_worked](all_experiments/lab06_handwriting_ocr_worked.ipynb) | handwritten prescriptions (zip) |
| 7 | [NLP Evaluation: Airline Tweet Sentiment Classification](labs/07-nlp-part-b.typ) | Ch. 8 | [lab07_airline_sentiment_worked](all_experiments/lab07_airline_sentiment_worked.ipynb) | airline tweets |
| 8 | [Genetic Algorithms: Regression and Reproducibility](labs/08-genetic-algorithms.typ) | Ch. 9–10 | [lab08_genetic_algorithm_regression_worked](all_experiments/lab08_genetic_algorithm_regression_worked.ipynb) | medical insurance costs |

### Stages at a glance

| Stage | Chapters | Starts on page | Labs |
| --- | --- | --- | --- |
| Setup: Python toolkit, environment and Git | 1A–1B | 1 | |
| 1 Search and Problem Solving | 2–4 | 9 | 1, 2, 3 |
| 2 Approximate Reasoning and Intelligent Control | 5–6 | 61 | 4, 5 |
| 3 Language Intelligence | 7–8 | 93 | 6, 7 |
| 4 Local Search and Evolutionary Optimization | 9–10 | 121 | 8 |
| 5 Adversarial Search | 11 | 143 | |

## If you get stuck

| What you see | What to do |
| --- | --- |
| Jupyter cannot import `utils` | Start JupyterLab from `all_experiments/` with the course interpreter. |
| Lab 6 prints `OCR mode: cached` | It is evaluating the supplied predictions. To test a new OCR pipeline, install and verify Tesseract using the [setup guide](setup_lab/README.md). |
| A Lab 4 ANFIS value differs in the third decimal | Small differences across SciPy versions are expected. |

## Keep reading

- [Published book](../.all-pdfs/artificial-intelligence/AI-Book.pdf) and [Typst entry point](main.typ).
- [Datasets](all_datasets) and [worked notebooks, Python companions and search utilities](all_experiments).
- [Submit lab work with Git](../0.GIT-REPO-SUBMISSION/README.md).

## Demos

Four small programs print the numbers the chapters quote. They need no dataset and run from this course folder,
for example `python all_experiments/demo_robot_maze.py`.

| Demo | Chapters | What it runs | Time |
| --- | --- | --- | --- |
| [`demo_robot_maze.py`](all_experiments/demo_robot_maze.py) | 2–4 | every route search on the robot's maze, dry and in the rain | seconds |
| [`demo_sliding_puzzle.py`](all_experiments/demo_sliding_puzzle.py) | 2–3 | breadth-first search, two ripples and A* with two heuristics on the 8-puzzle | seconds |
| [`demo_local_search.py`](all_experiments/demo_local_search.py) | 9–10 | hill climbing, restarts, simulated annealing and a genetic algorithm on eight queens, and beam search | about a minute |
| [`demo_game_search.py`](all_experiments/demo_game_search.py) | 11 | minimax, alpha-beta, evaluation functions and Monte Carlo Tree Search on noughts and crosses | about a second |

The demos assert their key results, and the maze demo checks every number it prints against the book, so to
experiment, work in a copy. Chapter 2 explains the maze demo's `CHECK_BOOK_NUMBERS` switch.

To run the Lab 3 search checks, start in `all_experiments/` with the course environment active.

```sh
python -m pytest utils -q
python -m utils --algorithm astar --start KUL --goal KEF
```

### Build and publish

From the repository root, follow the [Typst setup guide](../.typst-setup/README.md), then run
`python .typst-setup/scripts/build.py AI` for a local build or
`python .typst-setup/scripts/publish.py AI` to generate the book and individual PDF bundles.
