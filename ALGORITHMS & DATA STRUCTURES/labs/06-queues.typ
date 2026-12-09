#import "/.shared/typst/utp.typ": *
#unit("labs", "06-queues")

#labsection(6, label: <sec:lab06>)[Linear, linked, circular, and priority queues]

#labproject[Implement queues and demonstrate wrap-around][
  #strong[Official Lab Manual --- Lab VI.] Linear, linked, circular, and priority queues.

  #strong[Goal.] Preserve FIFO order across array wrap-around.

  #strong[Read first.] #link(<ch:queues>)[Queues].

  #labstep[Build each C++17 program]

  Copy the blocks in line order to reconstruct the complete file, from headers to `main()`.
  Save it in `Lab06` and build it individually with #strong[Ctrl+Shift+B] (#secref(<sec:build-run>)).
  Compare with the supplied file in `all_experiments/Lab06`.

  #include "programs/linear_queue.typ"

  #include "programs/linked_queue.typ"

  #include "programs/circular_queue.typ"

  #include "programs/priority_queue.typ"

  #labnext[Your program builds and matches the reference output.]
]

#labstep[Share a processor in turns]

+ Simulate round-robin processor scheduling with a circular queue. At time 0, enqueue A, B, and C in that order with `5`, `2`, and `4` units of work.
+ Store each job’s name and remaining time. Run each job for up to `2` units, print its turn, and requeue it if it has work left.

B finishes at time `4`, C at `10`, and A at `11`. Identify which of the lab’s four queues works worst here and explain what would go wrong.
