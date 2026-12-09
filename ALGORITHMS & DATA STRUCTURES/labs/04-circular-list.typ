#import "/.shared/typst/utp.typ": *
#unit("labs", "04-circular-list")

#labsection(4, label: <sec:lab04>)[Circular linked-list operations]

#labproject[Maintain a circular list without breaking the loop][
  #strong[Official Lab Manual --- Lab IV.] Circular linked-list insertion/deletion; compare list representations.

  #strong[Goal.] Insert, delete, and traverse without breaking the ring.

  #strong[Read first.] #link(<ch:circular-list>)[Circular Linked Lists].

  #labstep[Build each C++17 program]

  Copy the blocks in line order to reconstruct the complete file, from headers to `main()`.
  Save it in `Lab04` and build it individually with #strong[Ctrl+Shift+B] (#secref(<sec:build-run>)).
  Compare with the supplied file in `all_experiments/Lab04`.

  #include "programs/circular_linked_list.typ"

  #include "programs/list_comparison.typ"

  #labnext[Your program builds and matches the reference output.]
]

#labstep[The Josephus circle]

+ Build the ring `1` through `7` with Program 1. Count from person 1 by starting your pointer at node 7.
+ Move two nodes forward and delete the next node. Resume counting at the successor and repeat until one node remains.

The removal order is `3 6 2 7 5 1`, leaving `4`. Explain the extra work needed to continue counting in a list ending in `nullptr`.
