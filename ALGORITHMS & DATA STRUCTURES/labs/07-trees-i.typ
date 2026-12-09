#import "/.shared/typst/utp.typ": *
#unit("labs", "07-trees-i")

#labsection(7, label: <sec:lab07>)[Tree representation and traversal]

#labproject[Represent the same binary tree two ways][
  #strong[Official Lab Manual --- Lab VII.] Array/linked tree representations; traversal, update, insertion, and deletion.

  #strong[Goal.] Represent one binary tree twice and compare traversal results.

  #strong[Read first.] #link(<ch:trees-i>)[Tree Representation and Traversal].

  #labstep[Build each C++17 program]

  Copy the blocks in line order to reconstruct the complete file, from headers to `main()`.
  Save it in `Lab07` and build it individually with #strong[Ctrl+Shift+B] (#secref(<sec:build-run>)).
  Compare with the supplied file in `all_experiments/Lab07`.

  #include "programs/binary_tree.typ"

  #labnext[Your program builds and matches the reference output.]
]

#labstep[Rebuild a tree from two traversals]

With distinct values, preorder gives the root first. Find that root in inorder to split the left and right subtrees, then repeat in each subtree.

+ Draw the tree from preorder `8 4 2 6 12` and inorder `2 4 6 8 12`. Compare it with the index table.
+ Rebuild the tree from preorder `1 2 4 5 3 6` and inorder `4 2 5 1 6 3`. Store it in the array layout.

The second tree’s postorder is `4 5 2 6 3 1`.
