#import "/.shared/typst/utp.typ": *
#unit("labs", "03-p2p-loan-book")

#labsection(3, label: <sec:lab03-p2p>)[P2P loan-book economics and diversification]

#labproject[Price credit risk, then prove diversification does what the chapter claims][
  #strong[Read.] Chapter~#ref(<ch:p2p-crowdfunding>)

  Calculate realised P2P lending returns and test the effect of diversification.

  #include "visuals/03-flow.typ"
]

#labsetup[
  Run the synthetic example first. Then adapt the data or ratings using documented evidence. The listings come from one script.

  ```terminal
  python all_experiments/lab03_p2p_loan_book.py
  ```
]

#labstep[Setup and output folder]

#lstinput("/FINTECH INNOVATION/all_experiments/lab03_p2p_loan_book.py", first: 1, last: 10, lang: "python")

#labstep[Create loans with transparent grade assumptions]

#lstinput("/FINTECH INNOVATION/all_experiments/lab03_p2p_loan_book.py", first: 11, last: 24, lang: "python")

#labstep[Use one consistent cash-flow model]

#include "visuals/03-trace.typ"

Return and loss are different columns with different meanings. Follow np.where to see which return branch applies, then inspect one actual default row. The portfolio bootstrap samples these realised loan returns independently; it does not model correlated default shocks.

#include "visuals/03-worked-case.typ"

#lstinput("/FINTECH INNOVATION/all_experiments/lab03_p2p_loan_book.py", first: 25, last: 36, lang: "python")

#labstep[Resample equal-weight portfolios]

#lstinput("/FINTECH INNOVATION/all_experiments/lab03_p2p_loan_book.py", first: 37, last: 48, lang: "python")

#include "visuals/03-result.typ"

Compare your run with this synthetic baseline.

#refoutput[
  #lstinput("/FINTECH INNOVATION/labs/outputs/lab03.txt", lang: "terminal")
]

#include "visuals/03-p2p-loan-book-chapter.typ"

#labnext[the script runs in a fresh process and creates the named output files.]

#labstep[Explain and extend]

Compare portfolio sizes using mean return and downside quantiles. Explain why a narrower simulated distribution is conditional on the independence assumption.

State which borrowers each rate covers and which assumptions are fixed. Label the data synthetic and explain how the loss estimate moves when one assumption changes.
