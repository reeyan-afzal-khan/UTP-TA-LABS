# FinTech Innovation

Work through eight TFB3323 practicals on banking, financial inclusion, P2P lending, digital banking,
blockchain, platform competition and cryptocurrencies. The worked Python scripts use labelled synthetic
fixtures. Dated examples and regulatory snapshots in the book follow the lecturer's materials.

**Before you start.** Clone the full repository and install 64-bit Python 3.12, 3.13, or 3.14.
[Book (PDF)](../.all-pdfs/fintech-innovation/FI-Book.pdf) · [All courses](../README.md)

## 1. Set up the lab

Open a terminal in the course folder. Run `.\setup_lab\setup.bat` on Windows or `sh setup_lab/setup.sh` on
macOS or Linux. Add `--check` to verify an existing environment. See the [setup guide](setup_lab/README.md)
for the Python commands and troubleshooting.

## 2. Run the first lab

Open [Unbundling Teardown](labs/01-unbundling-teardown.typ) or read Lab 1 in the published book.
Run [the worked scorecard](all_experiments/lab01_unbundling_scorecard.py) with the course interpreter.

```powershell
.\.venv\Scripts\python.exe all_experiments/lab01_unbundling_scorecard.py
```

```sh
./.venv/bin/python all_experiments/lab01_unbundling_scorecard.py
```

Compare the printed scores with the lab sheet. Open `results/lab01/` to see the generated `value_chain.csv`
and `evidence_template.csv`. Make a copy of the template before filling in your own evidence.

## 3. Find the remaining labs

Each lab practises the chapter with the matching number. Its script creates the teaching inputs and
writes its results to `results/labNN/`.

| Lab | Lab sheet source | Worked script |
| --- | --- | --- |
| 1 | [Unbundling teardown of an incumbent bank](labs/01-unbundling-teardown.typ) | [Scorecard](all_experiments/lab01_unbundling_scorecard.py) |
| 2 | [Measuring financial inclusion](labs/02-measuring-inclusion.typ) | [Inclusion metrics](all_experiments/lab02_measuring_inclusion.py) |
| 3 | [P2P loan-book economics and diversification](labs/03-p2p-loan-book.typ) | [Loan book](all_experiments/lab03_p2p_loan_book.py) |
| 4 | [Mobile banking heuristic audit and funnel analysis](labs/04-mobile-banking-audit.typ) | [Funnel analysis](all_experiments/lab04_mobile_banking_funnel.py) |
| 5 | [Neobank unit economics](labs/05-neobank-unit-economics.typ) | [Unit economics](all_experiments/lab05_neobank_unit_economics.py) |
| 6 | [Build a blockchain from first principles](labs/06-build-a-blockchain.typ) | [Blockchain](all_experiments/lab06_build_a_blockchain.py) |
| 7 | [Platform competition and the Big Tech threat](labs/07-platform-competition.typ) | [Platform scorecard](all_experiments/lab07_platform_scorecard.py) |
| 8 | [Testing whether a cryptocurrency is money](labs/08-crypto-as-money.typ) | [Money indicators](all_experiments/lab08_crypto_as_money.py) |

### Stages at a glance

| Stage | Chapters | Labs |
| --- | --- | --- |
| 1. FinTech Foundations and Access | 1–2 | 1–2 |
| 2. Alternative Finance and Digital Banking | 3–5 | 3–5 |
| 3. Distributed Infrastructure and Platform Competition | 6–8 | 6–8 |

## If you get stuck

| What you see | What to do |
| --- | --- |
| A script cannot import pandas or NumPy | Rerun setup from the course folder, then use the course interpreter. |
| You need a CSV from the worked example | Run the matching worked script and open `results/labNN/`. |
| Your researched evidence differs from the teaching example | Record the source, year and assumptions used to calculate your figures. The worked numbers come from seeded synthetic inputs. |

## Keep reading

- [Published book](../.all-pdfs/fintech-innovation/FI-Book.pdf) and [Typst entry point](main.typ).
- [Course map](chapters/course-map.typ) and [final revision map](chapters/final-revision-map.typ).
- [Submit lab work with Git](../0.GIT-REPO-SUBMISSION/README.md).

### Build and publish

From the repository root, follow the [Typst setup guide](../.typst-setup/README.md), then run
`python .typst-setup/scripts/build.py FI` for a local build or
`python .typst-setup/scripts/publish.py FI` to generate the book and individual PDF bundles.
