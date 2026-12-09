#import "/.shared/typst/utp.typ": *
#unit("labs", "10-searching-sorting")

#labsection(10, label: <sec:lab10>)[Searching and sorting experiments]

#labproject[Trace, implement, and compare algorithms][
  #strong[Official Lab Manual --- Lab X.] Descending quick sort, binary search, three-array merge, and heap sort.

  #strong[Goal.] Implement four algorithms and compare results on controlled inputs.

  #strong[Read first.] #link(<ch:search-sort>)[Searching and Sorting].

  #labstep[Build each C++17 program]

  Copy the blocks in line order to reconstruct the complete file, from headers to `main()`.
  Save it in `Lab10` and build it individually with #strong[Ctrl+Shift+B] (#secref(<sec:build-run>)).
  Compare with the supplied file in `all_experiments/Lab10`.

  #include "programs/quick_sort_descending.typ"

  #include "programs/binary_search.typ"

  #include "programs/merge_three_arrays.typ"

  #include "programs/heap_sort.typ"

  #labnext[Your program builds and matches the reference output.]
]

#labstep[One dataset through all four programs]

+ Heap-sort `29 10 14 37 13` in ascending order and quick-sort it in descending order. Reverse the quick-sort result and compare the arrays.
+ Binary-search the ascending array for `13` and `30`. Then merge the array with `5 15` and an empty third array.

The sorted arrays agree after reversal. Search finds `13` at index `1` and cannot find `30`. The merge gives `5 10 13 14 15 29 37`.

Quick sort made 6 comparisons and heap sort made 12 on this input. Explain why these counts cannot settle which will be faster on a million values.
