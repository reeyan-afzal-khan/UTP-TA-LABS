#import "/.shared/typst/utp.typ": *
#unit("labs", "05-synchronization-and-shared-memory")

#labsection(5, label: <sec:lab05>)[Interprocess communication and synchronization]

#labproject[Compare a pipe, shared memory, and producer-consumer state][
  #strong[Read first.] Chapter~#ref(<ch:ipc>): IPC models, shared state, synchronization conditions.

  #strong[Goal.] Move one message through a pipe and another through a shared-memory segment. Explain who owns each communication object and why shared memory needs separate synchronization.

  #include "visuals/05-flow.typ"

  #labstep(outline: true)[Source code]

  #labsourcecard[`pipe_demo.c`][Parent writes bytes; child reads them through a unidirectional pipe.][Each process closes the pipe end it does not use. Closing the write end is also how end-of-stream can be signalled.]

  #strong[Start the file.] `pipe_demo.c`, lines 1--33.

  #include "visuals/05-trace.typ"

  #strong[Trace the code.] Map each close to its owner. The supplied example sends one short message and performs one read; a general stream reader would handle partial transfers in a loop. Do not interpret a single successful short read as a guarantee for arbitrary message sizes.

  #include "visuals/05-worked-case.typ"

  #numbered[#lstinput("/OPERATING SYSTEMS/all_experiments/Lab05/pipe_demo.c", first: 1, last: 33, lang: "c")]

  #strong[Continue the same file.] `pipe_demo.c`, lines 34--43.

  #numbered[#lstinput("/OPERATING SYSTEMS/all_experiments/Lab05/pipe_demo.c", first: 34, last: 43, lang: "c")]

  #labsourcecard[`producer_consumer_sim.c`][Make full/empty buffer state visible without threads yet.][The invariant is `empty + full = CAPACITY`; blocked operations do not change the counters.]

  #strong[Start the file.] `producer_consumer_sim.c`, lines 1--33.

  #numbered[#lstinput("/OPERATING SYSTEMS/all_experiments/Lab05/producer_consumer_sim.c", first: 1, last: 33, lang: "c")]

  #strong[Continue the same file.] `producer_consumer_sim.c`, lines 34--39.

  #numbered[#lstinput("/OPERATING SYSTEMS/all_experiments/Lab05/producer_consumer_sim.c", first: 34, last: 39, lang: "c")]

  #labsourcecard[`shm_writer.c`][Create/attach a System V shared-memory segment and place a message in it.][The writer detaches but deliberately leaves the segment available for another process.]

  #strong[Start the file.] `shm_writer.c`, lines 1--32.

  #numbered[#lstinput("/OPERATING SYSTEMS/all_experiments/Lab05/shm_writer.c", first: 1, last: 32, lang: "c")]

  #strong[Continue the same file.] `shm_writer.c`, lines 33--40.

  #numbered[#lstinput("/OPERATING SYSTEMS/all_experiments/Lab05/shm_writer.c", first: 33, last: 40, lang: "c")]

  #labsourcecard[`shm_reader.c`][Attach to the existing segment, read the message, then mark the segment for removal.][The reader demonstrates cleanup with `shmdt()` and `shmctl(..., IPC_RMID,...)`.]

  #strong[Start the file.] `shm_reader.c`, lines 1--34.

  #numbered[#lstinput("/OPERATING SYSTEMS/all_experiments/Lab05/shm_reader.c", first: 1, last: 34, lang: "c")]

  #strong[Continue the same file.] `shm_reader.c`, lines 35--42.

  #numbered[#lstinput("/OPERATING SYSTEMS/all_experiments/Lab05/shm_reader.c", first: 35, last: 42, lang: "c")]

  #labstep(outline: true)[Task 1 --- Pipe: follow the data path]

  ```bash
  cd all_experiments/Lab05
  gcc -Wall -Wextra -std=c11 pipe_demo.c -o pipe_demo
  ./pipe_demo
  ```

  Draw one arrow from parent to kernel pipe to child. Label which file descriptor end each process closes.

  #labstep(outline: true)[Task 2 --- Producer/consumer state]

  ```bash
  gcc -Wall -Wextra -std=c11 producer_consumer_sim.c -o producer_consumer_sim
  ./producer_consumer_sim
  ```

  For every row, verify `empty + full = 3`. Circle the first blocked produce and first blocked consume. Explain why the counters do not change on a blocked action.

  #labstep(outline: true)[Task 3 --- Shared-memory lifecycle]

  ```bash
  gcc -Wall -Wextra -std=c11 shm_writer.c -o shm_writer
  gcc -Wall -Wextra -std=c11 shm_reader.c -o shm_reader
  ./shm_writer
  ipcs -m
  ./shm_reader
  ipcs -m
  ```

  Record the segment ID after the writer. After the reader marks it for removal, check `ipcs -m`.

  #labnext[The recorded segment ID is absent from `ipcs -m`.]

  #labstep(outline: true)[Task 4 --- Failure case]

  Run `./shm_reader` again after the segment has been removed. The failure is intentional. Explain why a clear error message is better than creating a new empty segment in the reader.

  #labstep[Explain and extend your result]

  Annotate ownership of every descriptor after fork. Explain which close allows EOF, then verify that the complete message arrives and the processes exit without leftover IPC resources. Compare the pipe and shared memory by data movement, lifetime, and synchronization.

]
