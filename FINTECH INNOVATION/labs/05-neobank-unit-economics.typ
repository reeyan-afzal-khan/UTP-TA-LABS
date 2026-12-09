#import "/.shared/typst/utp.typ": *
#unit("labs", "05-neobank-unit-economics")

#labsection(5, label: <sec:lab05-unit-economics>)[Neobank unit economics]

#labproject[Find out whether a digital-only bank makes money per customer][
  #strong[Read.] Chapter~#ref(<ch:digital-banks>)

  Test per-customer profitability and identify the assumption it depends on most.

  #include "visuals/05-flow.typ"
]

#labsetup[
  Run the synthetic example first. Then adapt the data or ratings using documented evidence. The listings come from one script.

  ```terminal
  python all_experiments/lab05_neobank_unit_economics.py
  ```
]

#labstep[Setup and output folder]

#lstinput("/FINTECH INNOVATION/all_experiments/lab05_neobank_unit_economics.py", first: 1, last: 10, lang: "python")

#labstep[Define and validate unit economics]

#lstinput("/FINTECH INNOVATION/all_experiments/lab05_neobank_unit_economics.py", first: 11, last: 24, lang: "python")

#labstep[Project the customer stock and cumulative cash]

#include "visuals/05-trace.typ"

In project, churn applies to existing customers before new customers are added. New customers earn a full month of contribution under this teaching convention. cash += accumulates margin minus acquisition spending, so the returned cash is a balance rather than monthly profit. Compare the first two rows of fast.csv with this trace before interpreting the 60-month chart. Values are synthetic and omit fixed costs and financing.

#include "visuals/05-worked-case.typ"

#lstinput("/FINTECH INNOVATION/all_experiments/lab05_neobank_unit_economics.py", first: 25, last: 46, lang: "python")

#labstep[Change one assumption at a time]

#lstinput("/FINTECH INNOVATION/all_experiments/lab05_neobank_unit_economics.py", first: 47, last: 51, lang: "python")

#include "visuals/05-result.typ"

Compare your run with this synthetic baseline.

#refoutput[
  #lstinput("/FINTECH INNOVATION/labs/outputs/lab05.txt", lang: "terminal")
]

#include "visuals/05-neobank-unit-economics-chapter.typ"

#labnext[the script runs in a fresh process and creates the named output files.]

#labstep[Explain and extend]

Change churn while holding other assumptions fixed. Compare LTV/CAC and the lowest monthly cash balance; explain why they answer different business questions.

Label the simulation and its units. State which assumptions stayed fixed and use the rerun to explain which way the estimates moved.
