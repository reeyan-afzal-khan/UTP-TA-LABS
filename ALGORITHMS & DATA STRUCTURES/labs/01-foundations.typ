#import "/.shared/typst/utp.typ": *
#unit("labs", "01-foundations")

#labsection(1, label: <sec:lab01>)[Programming foundations and structured records]

#labproject[Build a small record-based application][
  #strong[Official Lab Manual --- Lab I.] Structures, unions, pointers, and 1D arrays; build a small record application.

  #strong[Goal.] Store, search, and update five student records.

  #strong[Read first.] #link(<ch:introduction>)[Introduction to Data Structures].

  #labstep[Build each C++17 program]

  Copy the blocks in line order to reconstruct the complete file, from headers to `main()`.
  Save it in `Lab01` and build it individually with #strong[Ctrl+Shift+B] (#secref(<sec:build-run>)).
  Compare with the supplied file in `all_experiments/Lab01`.

  #include "programs/student_records.typ"

  #include "programs/union_review.typ"

  #labnext[Your program builds and matches the reference output.]
]

#labstep[One record, two kinds of grade]

+ Add a union of `int mark` and `char letter` to `Student`. Track which member was written last. Update that field on every write and use it to select the member on every read.
+ Set Amina (1001) to 78 and Chen (1003) to B. Extend `display` so the rows end in `78` and `B`.

When both rows show the intended grade, point out to your TA the line that keeps `display` from reading `mark` for Chen.
