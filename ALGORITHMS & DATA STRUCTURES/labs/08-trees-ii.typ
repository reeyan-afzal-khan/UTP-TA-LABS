#import "/.shared/typst/utp.typ": *
#unit("labs", "08-trees-ii")

#labsection(8, label: <sec:lab08>)[BSTs, heaps, and balancing structures]

#labproject[Compare ordering rules across specialized trees][
  #strong[Official Lab Manual --- Lab VIII.] BST operations, min/max heaps, height balancing, and instructor-led B-tree practice.

  #strong[Goal.] Compare BST ordering, heap ordering, and the effect of tree height.

  #strong[Read first.] #link(<ch:trees-ii>)[BSTs, Heaps, and Height Balancing].

  #labstep[Build each C++17 program]

  Copy the blocks in line order to reconstruct the complete file, from headers to `main()`.
  Save it in `Lab08` and build it individually with #strong[Ctrl+Shift+B] (#secref(<sec:build-run>)).
  Compare with the supplied file in `all_experiments/Lab08`.

  #include "programs/bst.typ"

  #include "programs/heap.typ"

  #labnext[Your program builds and matches the reference output.]

  #strong[Instructor-led B-tree extension.] Use the degree and occupancy rules specified in class to draw split, borrow, and merge. The complete programs here cover BSTs, height checks, and min/max heaps; B-tree implementation is outside these supplied program files.
]

#labstep[The k-th smallest key]

Write `kthSmallest(root, k)` with an inorder walk, which visits BST keys in ascending order. Count visits and stop at the $k$th node.

On the first tree in Program 1, $k = 3$ gives `40`, $k = 7$ gives `80`, and $k = 8$ reports no such key.

How would you find the same key with the min-heap in Program 2? Compare the costs for height $h$ and $n$ keys.
