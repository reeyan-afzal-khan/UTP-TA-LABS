#import "/.shared/typst/utp.typ": *
#unit("labs", "06-build-a-blockchain")

#labsection(6, label: <sec:lab06-blockchain>)[Build a blockchain from first principles]

#labproject[Implement hashing, Merkle roots, chaining, and proof of work --- then break it][
  #strong[Read.] Chapter~#ref(<ch:blockchain>)

  Build a local teaching chain in standard-library Python. Change one transaction and trace the first validation failure.

  #include "visuals/06-flow.typ"
]

#labsetup[
  Run the synthetic example first. Then adapt the data or ratings using documented evidence. The listings come from one script.

  ```terminal
  python all_experiments/lab06_build_a_blockchain.py
  ```
]

#labstep[Setup and output folder]

#lstinput("/FINTECH INNOVATION/all_experiments/lab06_build_a_blockchain.py", first: 1, last: 10, lang: "python")

#labstep[Hash unambiguous serialised data]

#lstinput("/FINTECH INNOVATION/all_experiments/lab06_build_a_blockchain.py", first: 11, last: 28, lang: "python")

#labstep[Define the block and bounded proof of work]

#include "visuals/06-trace.typ"

#lstinput("/FINTECH INNOVATION/all_experiments/lab06_build_a_blockchain.py", first: 29, last: 47, lang: "python")

#labstep[Build the complete chain, including genesis]

#lstinput("/FINTECH INNOVATION/all_experiments/lab06_build_a_blockchain.py", first: 48, last: 55, lang: "python")

#labstep[Verify every block, then deliberately tamper]

The changed transaction alters block 2’s Merkle root and hash. Block 3 still stores the old hash. Proof-of-work validity is checked independently; do not rely on a specific extra proof-of-work failure when explaining the guaranteed linkage failure.

#include "visuals/06-worked-case.typ"

#lstinput("/FINTECH INNOVATION/all_experiments/lab06_build_a_blockchain.py", first: 56, last: 78, lang: "python")

#include "visuals/06-result.typ"

Compare your run with this synthetic baseline.

#refoutput[
  #lstinput("/FINTECH INNOVATION/labs/outputs/lab06.txt", lang: "terminal")
]

#include "visuals/06-build-a-blockchain-chapter.typ"

#labnext[the script runs in a fresh process and creates the named output files.]

#labstep[Explain and extend]

Tamper with one transaction and report the first failed validation check. Explain the downstream work required to rebuild the local chain and why that alone does not model a real consensus attack.

Record the synthetic fixture and chain parameters used for the run, then explain how your one change affected the validation result.
