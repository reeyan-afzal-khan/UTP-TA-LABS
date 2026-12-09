# Enterprise Resource Planning

Follow the West End Bicycles case through eight Odoo 19 Community practicals and a capstone. This course is under review.

**Before you start**, use the database assigned by your instructor if your class has a hosted Odoo deployment. For a local installation, use a terminal in the `ENTERPRISE RESOURCE PLANNING` folder and allow about 2 GB of free space for the first setup.

## 1. Set up the lab

Run the launcher once to install the private Odoo environment and prepare the `west_end_bicycles_labs` database.

| System | Setup | Start | Show sign-in details |
| --- | --- | --- | --- |
| Windows | `.\setup_lab\setup.bat` | `.\setup_lab\setup.bat start` | `.\setup_lab\setup.bat login` |
| macOS or Linux | `sh setup_lab/setup.sh` | `sh setup_lab/setup.sh start` | `sh setup_lab/setup.sh login` |

Keep the server terminal open and sign in at [the local Odoo site](http://localhost:8070). PostgreSQL and other setup details are in the [lab setup guide](setup_lab/README.md).

## 2. Run the first lab

Open [Lab 1](labs/01-business-process-odoo.typ) and confirm your database uses Malaysia as its company country and the eight course apps are available. The local launcher has already configured both. Follow the practical to build the organisational records for West End Bicycles, then sign out and back in to verify that your changes were saved.

## 3. Find the remaining labs

The eight practicals follow the tutorial schedule. For an end-to-end build on one database, follow the record dependencies in the [capstone roadmap](chapters/capstone-odoo.typ).

| Lab | Practical | Tutorial | Read first |
| --- | --- | --- | --- |
| 1 | [Business Process and Odoo Environment Setup](labs/01-business-process-odoo.typ) | T1 | Ch. 1–2 |
| 2 | [ERP Benefits, Challenges, and Modular Integration](labs/02-erp-development-odoo.typ) | T2 | Ch. 2 |
| 3 | [Production Planning and Manufacturing in Odoo](labs/03-production-planning-odoo.typ) | T3 | Ch. 5 |
| 4 | [Customer Relationship Management in Odoo](labs/04-crm-odoo.typ) | T4 | Ch. 4 |
| 5 | [Sales Order Process: Order-to-Cash in Odoo](labs/05-sales-order-odoo.typ) | T5 | Ch. 3, 8 |
| 6 | [Sales Forecasting and S&OP with ERP Data](labs/06-forecast-sop-odoo.typ) | T6 | Ch. 6 |
| 7 | [Supply Chain Management: Procure, Receive, and Measure](labs/07-scm-odoo.typ) | T7 | Ch. 7 |
| 8 | [Human Resources and Recruitment Process Modelling](labs/08-hr-process-odoo.typ) | T8 | Ch. 9–10 |
| | [Capstone: West End Bicycles End-to-End ERP Story](chapters/capstone-odoo.typ) | | all |

The [Odoo task runner](all_experiments/odoo_tasks/run_all_labs.py) creates and checks the worked records in a fresh course database. The [setup guide](setup_lab/README.md#do-the-practicals) shows how to run it. [S&OP calculator](all_experiments/sop_planner.py)

## If you get stuck

| What you see | What to do |
| --- | --- |
| The browser cannot connect | Keep the terminal running Odoo open and check the address shown by the launcher. |
| Your sign-in fails | Run the launcher with `login` and use the generated password for `admin`, or use your assigned account on a hosted deployment. |
| A setup step fails | Rerun the setup command to repair missing components. Consult the [platform requirements and troubleshooting](setup_lab/README.md#troubleshooting). |

## Keep reading

The [complete book](../.all-pdfs/enterprise-resource-planning/ERP-Book.pdf) contains the chapters, practicals, and capstone. See the [Odoo quick reference](appendices/odoo-quick-reference.typ) for the menus used in the practicals. [All courses](../README.md)

| Stage | Chapters | Starts on page |
| --- | --- | --- |
| 1 ERP Foundations and Business Processes | 1–2 | 5 |
| 2 Customer, Sales, and Revenue | 3–4 | 17 |
| 3 Planning, Production, and Supply Chain | 5–7 | 29 |
| 4 Finance, People, and Process Improvement | 8–10 | 48 |
| 5 Integrated Odoo Practicals | Labs 1–8 | 63 |
| Capstone, Appendix A (Odoo quick reference), Appendix B (source map) | | 92 |

### Build and preview

Open the repository root in VS Code and preview [`main.typ`](main.typ) with Tinymist. From the repository root, run `python .typst-setup/scripts/build.py ERP` for a local build, or `python .typst-setup/scripts/publish.py ERP` to regenerate the lab bundles. [Typst setup](../.typst-setup/README.md) · [Published outputs](../.all-pdfs/enterprise-resource-planning)
