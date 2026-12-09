# UTP Teaching Assistant Labs

Laboratory materials and original Typst teaching companions for courses taught at Universiti Teknologi
PETRONAS. Each course is written as a book: chapters explain the ideas, and each lab sheet comes straight after
the chapter it practises. Finished courses also ship the code every lab runs, the data it reads, and PDFs of the
whole book and of each lab session.

[YouTube playlist: installing the software for these labs](https://youtube.com/playlist?list=PLinUrn8TVRE8TakJwrFYdOsH1i1GBBdVN)

## Courses

Start with [Git and GitHub assignment submission](0.GIT-REPO-SUBMISSION/README.md), the companion for all eight courses. The illustrated guide covers a first submission and a later correction. The [Git and GitHub PDF book](.all-pdfs/0-git-repo-submission/GIT-Book.pdf) covers setup and more Git workflows.

To edit and preview the Typst books locally, open this repository root in VS Code and follow the [local Typst setup and VS Code guide](.typst-setup/README.md).

| Course | Status | Labs | Lab tools | Setup | Book |
| --- | --- | --- | --- | --- | --- |
| [Algorithms & Data Structures](<ALGORITHMS & DATA STRUCTURES/README.md>) | in development | 11 | C++ | [Setup](<ALGORITHMS & DATA STRUCTURES/setup_lab/README.md>) | [PDF](.all-pdfs/algorithms-data-structures/ADS-Book.pdf) |
| [Artificial Intelligence](<ARTIFICIAL INTELLIGENCE/README.md>) | **ready** | 8 | Python, Jupyter | [Setup](<ARTIFICIAL INTELLIGENCE/setup_lab/README.md>) | [PDF](.all-pdfs/artificial-intelligence/AI-Book.pdf) |
| [Data Communication & Networking](<DATA COMMUNICATION & NETWORKING/README.md>) | in development | 9 | Wireshark, Huawei eNSP | [Setup](<DATA COMMUNICATION & NETWORKING/setup_lab/README.md>) | [PDF](.all-pdfs/data-communication-networking/DCN-Book.pdf) |
| [Introduction to Data Science](<DATA SCIENCE/README.md>) | **ready** | 10 | R | [Setup](<DATA SCIENCE/setup_lab/README.md>) | [PDF](.all-pdfs/data-science/DS-Book.pdf) |
| [Enterprise Resource Planning](<ENTERPRISE RESOURCE PLANNING/README.md>) | in development | 8 | Odoo 19 Community | [Setup](<ENTERPRISE RESOURCE PLANNING/setup_lab/README.md>) | [PDF](.all-pdfs/enterprise-resource-planning/ERP-Book.pdf) |
| [FinTech Innovation](<FINTECH INNOVATION/README.md>) | in development | 8 | Python | [Setup](<FINTECH INNOVATION/setup_lab/README.md>) | [PDF](.all-pdfs/fintech-innovation/FI-Book.pdf) |
| [Machine Learning](<MACHINE LEARNING/README.md>) | **ready** | 11 | Python, Jupyter, PyTorch | [Setup](<MACHINE LEARNING/setup_lab/README.md>) | [PDF](.all-pdfs/machine-learning/ML-Book.pdf) |
| [Operating Systems](<OPERATING SYSTEMS/README.md>) | **ready** | 10 | C and Bash on Linux or WSL | [Setup](<OPERATING SYSTEMS/setup_lab/README.md>) | [PDF](.all-pdfs/operating-systems/OS-Book.pdf) |

Each course guide follows the same sequence for setup, the first lab, the remaining labs and troubleshooting. **Ready** courses are complete. Courses **in development** are still being reviewed.

## Working through a lab

1. **Set up the course.** Open its setup guide above for prerequisites and the instructions for your platform. From the course folder, use `.\setup_lab\setup.bat` in Windows PowerShell or `sh setup_lab/setup.sh` on macOS/Linux. Add `--check` to verify an existing environment. Some labs use a Linux guest or an instructor-provided Windows environment.
2. **Find the lab and read its chapters.** The course guide links to the lab sheets and tells you what to read first. The full book PDF contains the typeset chapters and sheets.
3. **Run the lab and collect evidence.** Use the course guide and the lab checklist to find the code, data, commands and expected output.
4. **Submit your work.** Check the assignment brief for the required files, access and link. [GitHub submission guide](0.GIT-REPO-SUBMISSION/README.md)

## Published PDFs

The full books are in [`.all-pdfs/`](.all-pdfs). Step 05 of the [Typst setup guide](.typst-setup/README.md) generates the individual chapter and lab PDFs in this layout.

```text
.all-pdfs/<course>/
  <CODE>-Book.pdf          the whole book
  Lab-01/                  one folder per lab
    Chapter-01.pdf           each chapter the lab practises
    Lab-Activity.pdf         the lab sheet
  Lab-02/ ...
  Capstone-Project.pdf     the capstone or final project, where the course has one
  Appendix-A.pdf, ...      appendices and references after the last lab
```

Step 05 also writes `manifest.json` with the generated page ranges and chapter coverage.

## How a course is organised

Every course folder uses the same names, and holds only that course's content:

```text
<COURSE>/
  README.md          the course guide
  setup_lab/         setup guide, Windows and Unix launchers, course-specific prerequisites
  main.typ           the book: configuration and the chapter list
  chapters/          one .typ per chapter, plus course-map.typ
  labs/              one .typ per lab sheet
  appendices/        reference material printed after the labs           (some courses)
  figures/           images the book includes                            (some courses)
  all_datasets/      the data the labs read; treat it as read-only       (some courses)
  all_experiments/   the code each lab runs: notebooks, scripts, sources (some courses)
  results/           evidence the lab code writes, one folder per lab    (some courses)
  models/            trained models the labs save                        (some courses)
  0.from_lecturer/   the lecturer's slides, tutorials and manuals        (some courses)
```

## Repository layout

```text
.typst-setup/      numbered Windows/shell setup and build steps
.shared/
  typst/          shared book components, cover and palette
  setup_lab/      reusable lab setup scripts
  templates/      starter files for new courses
  assets/         bundled fonts, licenses and logos
  packages/       pinned CeTZ and its dependency, with licenses
  docs/           style, authoring and maintenance guides
.all-pdfs/        published books, lab PDFs and page manifests
.engine/          optional Typst-based lecture-video tooling
<COURSE>/         setup_lab, main.typ, chapters, labs, figures, code and data
```

See the [setup guide](.typst-setup/README.md) for live preview, numbered scripts, and portability. To add a course, start with [course template](.shared/templates/course/main.typ) and the [checklist](.shared/docs/adding-a-course.md).

## Disclaimer

These materials support teaching and independent study. They are not official university publications and do not replace the current course outline, assessment brief, or institutional policies.
