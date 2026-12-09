#import "/.shared/typst/utp.typ": *
#unit("labs", "02-arrays")

#labsection(2, label: <sec:lab02>)[Arrays, multidimensional storage, and matrices]

#labproject[Process and multiply matrices][
  #strong[Official Lab Manual --- Lab II.] 1D/2D arrays, nested loops, and matrix operations.

  #strong[Goal.] Multiply compatible matrices and trace one result cell.

  #strong[Read first.] #link(<ch:arrays>)[Arrays and Two-Dimensional Arrays].

  #labstep[Build each C++17 program]

  Copy the blocks in line order to reconstruct the complete file, from headers to `main()`.
  Save it in `Lab02` and build it individually with #strong[Ctrl+Shift+B] (#secref(<sec:build-run>)).
  Compare with the supplied file in `all_experiments/Lab02`.

  #include "programs/matrix_multiply.typ"

  #include "programs/matrix_operations.typ"

  #labnext[Your program builds and matches the reference output.]
]

#labstep[A matrix times its own transpose]

+ Build the transpose `T` of `A = [[1, 2, 3], [4, 5, 6]]` with the loop from Program 2.
+ Predict A × T, compute it with `multiply` from Program 1, and run the symmetry test from Program 2.

The 2 × 2 product is `[[14, 32], [32, 77]]`. Explain why symmetry holds for every A by comparing what entries $(i, j)$ and $(j, i)$ combine.
