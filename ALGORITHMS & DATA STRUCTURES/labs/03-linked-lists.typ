#import "/.shared/typst/utp.typ": *
#unit("labs", "03-linked-lists")

#labsection(3, label: <sec:lab03>)[Singly and doubly linked lists]

#labproject[Implement both pointer structures][
  #strong[Official Lab Manual --- Lab III.] Create, display, search, insert, and delete in singly and doubly linked lists.

  #strong[Goal.] Implement singly and doubly linked lists; preserve links after every change.

  #strong[Read first.] #link(<ch:linked-lists>)[Singly and Doubly Linked Lists].

  #labstep[Build each C++17 program]

  Copy the blocks in line order to reconstruct the complete file, from headers to `main()`.
  Save it in `Lab03` and build it individually with #strong[Ctrl+Shift+B] (#secref(<sec:build-run>)).
  Compare with the supplied file in `all_experiments/Lab03`.

  #include "programs/singly_linked_list.typ"

  #include "programs/doubly_linked_list.typ"

  #labnext[Your program builds and matches the reference output.]
]

#labstep[Reverse both lists in place]

Write `reverse` for both lists using the existing nodes.

- #strong[Singly linked.] Walk once with previous, current, and next pointers. Reverse each link and move `head` to the old last node.
- #strong[Doubly linked.] Swap `next` and `prev` on each node, then swap `head` and `tail`.

Test both on `10 20 30 40`. The forward output becomes `40 30 20 10`, and the doubly linked list still reports `[ok]`.
