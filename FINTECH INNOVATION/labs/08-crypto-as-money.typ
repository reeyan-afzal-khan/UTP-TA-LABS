#import "/.shared/typst/utp.typ": *
#unit("labs", "08-crypto-as-money")

#labsection(8, label: <sec:lab08-crypto>)[Testing whether a cryptocurrency is money]

#labproject[Apply the three-function test with evidence rather than opinion][
  #strong[Read.] Chapter~#ref(<ch:cryptocurrencies>)

  Test an asset against all three functions of money with measured evidence.

  #include "visuals/08-flow.typ"
]

#labsetup[
  Run the synthetic example first. Then adapt the data or ratings using documented evidence. The listings come from one script.

  ```terminal
  python all_experiments/lab08_crypto_as_money.py
  ```
]

#labstep[Setup and output folder]

#lstinput("/FINTECH INNOVATION/all_experiments/lab08_crypto_as_money.py", first: 1, last: 10, lang: "python")

#labstep[Generate comparable daily teaching series]

#lstinput("/FINTECH INNOVATION/all_experiments/lab08_crypto_as_money.py", first: 11, last: 23, lang: "python")

#labstep[Measure volatility on the same observation frequency]

#include "visuals/08-trace.typ"

The frequency factor belongs to this daily fixture. Inspect the dates and missing values before reusing it for another series. Recovery is the gain from the trough back to the prior peak, not the negative of the drawdown percentage.

#include "visuals/08-worked-case.typ"

#lstinput("/FINTECH INNOVATION/all_experiments/lab08_crypto_as_money.py", first: 24, last: 30, lang: "python")

#labstep[Measure path-dependent drawdown and recovery]

#lstinput("/FINTECH INNOVATION/all_experiments/lab08_crypto_as_money.py", first: 31, last: 39, lang: "python")

#labstep[Compare explicit payment assumptions]

#lstinput("/FINTECH INNOVATION/all_experiments/lab08_crypto_as_money.py", first: 40, last: 45, lang: "python")

#include "visuals/08-result.typ"

Compare your run with this synthetic baseline.

#refoutput[
  #lstinput("/FINTECH INNOVATION/labs/outputs/lab08.txt", lang: "terminal")
]

#include "visuals/08-crypto-as-money-chapter.typ"

#labnext[the script runs in a fresh process and creates the named output files.]

#labstep[Explain and extend]

Identify the largest synthetic drawdown and calculate the recovery needed. Compare each fee with a small purchase amount and state which assumption most affects payment practicality.

Label the synthetic series and its assumptions. Change one input, rerun the calculations and explain the direction of the change.
