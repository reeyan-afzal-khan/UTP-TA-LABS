#import "/.shared/typst/utp.typ": *
#unit("labs", "04-mobile-banking-audit")

#labsection(4, label: <sec:lab04-mobile>)[Mobile banking heuristic audit and funnel analysis]

#labproject[Score two banking apps against the chapter’s five principles, then find where users are lost][
  #strong[Read.] Chapter~#ref(<ch:mobile-banking>)

  Score two banking apps and find the largest onboarding drop-off.

  #include "visuals/04-flow.typ"
]

#labsetup[
  Run the synthetic example first. Then adapt the data or ratings using documented evidence. The listings come from one script.

  ```terminal
  python all_experiments/lab04_mobile_banking_funnel.py
  ```
]

#labstep[Setup and output folder]

#lstinput("/FINTECH INNOVATION/all_experiments/lab04_mobile_banking_funnel.py", first: 1, last: 10, lang: "python")

#labstep[Generate one ordered cohort]

#lstinput("/FINTECH INNOVATION/all_experiments/lab04_mobile_banking_funnel.py", first: 11, last: 25, lang: "python")

#labstep[Validate sequence before counting conversion]

#include "visuals/04-trace.typ"

The sequence validation rejects missing earlier steps before rates are calculated. The first step has no previous denominator, so its step conversion is missing rather than zero. Keep user counts separate from raw event-row counts.

#include "visuals/04-worked-case.typ"

#lstinput("/FINTECH INNOVATION/all_experiments/lab04_mobile_banking_funnel.py", first: 26, last: 42, lang: "python")

#labstep[Inspect a suspected friction point using a denominator]

#lstinput("/FINTECH INNOVATION/all_experiments/lab04_mobile_banking_funnel.py", first: 43, last: 48, lang: "python")

#include "visuals/04-result.typ"

Compare your run with this synthetic baseline.

#refoutput[
  #lstinput("/FINTECH INNOVATION/labs/outputs/lab04.txt", lang: "terminal")
]

#include "visuals/04-mobile-banking-audit-chapter.typ"

#labnext[the script runs in a fresh process and creates the named output files.]

#labstep[Explain and extend]

Recalculate one stage from the underlying events. Identify the largest absolute drop and propose a measurable change, including the metric and denominator needed to evaluate it.

Report a population and denominator beside each conversion rate. Label the cohort synthetic, then change one input and rerun the calculation.
