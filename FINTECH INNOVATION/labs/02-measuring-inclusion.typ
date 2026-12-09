#import "/.shared/typst/utp.typ": *
#unit("labs", "02-measuring-inclusion")

#labsection(2, label: <sec:lab02-inclusion>)[Measuring financial inclusion]

#labproject[Turn an inclusion claim into a number you can defend][
  #strong[Read.] Chapter~#ref(<ch:financial-inclusion>)

  Test a specific financial inclusion claim with a rate and its denominator.

  #include "visuals/02-flow.typ"
]

#labsetup[
  Run the synthetic example first. Then adapt the data or ratings using documented evidence. The listings come from one script.

  ```terminal
  python all_experiments/lab02_measuring_inclusion.py
  ```
]

#labstep[Setup and output folder]

#lstinput("/FINTECH INNOVATION/all_experiments/lab02_measuring_inclusion.py", first: 1, last: 10, lang: "python")

#labstep[Generate a reproducible respondent fixture]

#lstinput("/FINTECH INNOVATION/all_experiments/lab02_measuring_inclusion.py", first: 11, last: 32, lang: "python")

#labstep[Measure access and subgroup denominators]

#include "visuals/02-trace.typ"

#lstinput("/FINTECH INNOVATION/all_experiments/lab02_measuring_inclusion.py", first: 33, last: 38, lang: "python")

#labstep[Define nested inclusion levels]

Check one respondent through all three boolean expressions. The barrier analysis later changes the denominator to unbanked respondents. Its percentages cannot be compared as though they used the same population as the overall inclusion rates.

#include "visuals/02-worked-case.typ"

#lstinput("/FINTECH INNOVATION/all_experiments/lab02_measuring_inclusion.py", first: 39, last: 47, lang: "python")

#labstep[Rank barriers within the appropriate population]

#lstinput("/FINTECH INNOVATION/all_experiments/lab02_measuring_inclusion.py", first: 48, last: 57, lang: "python")

#include "visuals/02-result.typ"

Compare your run with this synthetic baseline.

#expectedoutput

#lstinput("/FINTECH INNOVATION/labs/outputs/lab02.txt", lang: "terminal")

#include "visuals/02-measuring-inclusion-chapter.typ"

#labnext[the script runs in a fresh process and creates the named output files.]

#labstep[Explain and extend]

Select two groups and report counts beside rates. Recalculate one measure with a different denominator and explain why the interpretation changes.

Label each population and denominator. Change one recorded input, rerun the script and explain which way the result moved.
