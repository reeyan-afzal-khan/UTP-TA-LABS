#import "/.shared/typst/utp.typ": *
#unit("labs", "09-graphs")

#labsection(9, label: <sec:lab09>)[Graph representation, traversal, and spanning trees]

#labproject[Build, traverse, and analyze one graph][
  #strong[Official Lab Manual --- Lab IX.] Adjacency lists, BFS/DFS, exact path length, and a greedy spanning-tree method.

  #strong[Goal.] Store, traverse, and find a minimum spanning tree of one graph.

  #strong[Read first.] #link(<ch:graphs>)[Graphs].

  #labstep[Build each C++17 program]

  Copy the blocks in line order to reconstruct the complete file, from headers to `main()`.
  Save it in `Lab09` and build it individually with #strong[Ctrl+Shift+B] (#secref(<sec:build-run>)).
  Compare with the supplied file in `all_experiments/Lab09`.

  #include "programs/graph_traversal.typ"

  #include "programs/minimum_spanning_tree.typ"

  #labnext[Your program builds and matches the reference output.]
]

#labstep[Count the connected pieces]

+ Write `countComponents`. Start a BFS from each still-unvisited vertex and count the starts. Each BFS visits one connected component.
+ Count the components in Program 1’s graph, after removing B–E and D–E, and after adding isolated F.
+ Run Kruskal from Program 2 on the five-vertex graph without B–E and D–E.

Expect `1`, `2`, and `3` components. The second graph has `{A, B, C, D}` and `{E}`. Kruskal returns `3` edges there. Explain why a spanning forest has $5 - 2$ edges in this case and $n - c$ edges for $n$ vertices and $c$ components.
