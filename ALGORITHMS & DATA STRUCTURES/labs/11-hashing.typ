#import "/.shared/typst/utp.typ": *
#unit("labs", "11-hashing")

#labsection(11, label: <sec:lab11>)[Hashing and collision resolution]

#labproject[Resolve the same collision three ways][
  #strong[Official Lab Manual --- Lab XI.] Linear, quadratic, and double-hash collision resolution.

  #strong[Goal.] Resolve identical collisions using three probe rules.

  #strong[Read first.] #link(<ch:hashing>)[Hashing].

  #labstep[Build each C++17 program]

  Copy the blocks in line order to reconstruct the complete file, from headers to `main()`.
  Save it in `Lab11` and build it individually with #strong[Ctrl+Shift+B] (#secref(<sec:build-run>)).
  Compare with the supplied file in `all_experiments/Lab11`.

  #include "programs/hashing_collisions.typ"

  #labnext[Your program builds and matches the reference output.]
]

#labstep[Grow the table before it fills]

Four keys in five slots gives a load factor of 0.8. With a threshold of 0.7, the table should grow and reinsert each key using the new size.

+ Write `rehash` for the linear-probing table. Grow it to 11 slots and reinsert `10 12 14 15`.
+ Insert `26` and compare its probe count with the count for the original five-slot table.

Each existing key takes one probe. The keys `10 12 14 15` land in slots `10 1 3 4`, respectively.
