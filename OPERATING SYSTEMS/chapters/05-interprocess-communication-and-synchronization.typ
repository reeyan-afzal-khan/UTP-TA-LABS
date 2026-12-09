#import "/.shared/typst/utp.typ": *
#unit("chapters", "05-interprocess-communication-and-synchronization")

= Interprocess Communication and Synchronization <ch:ipc>

#chapterguide[Processes, standard I/O, and pipelines.][Compare pipes and shared memory and identify races in critical sections.]

== Concurrency creates more than one valid execution order

When two activities can make progress at the same time, their individual instructions may interleave in several valid ways. The operating system may preempt one process or thread, run another, and later return to the first.

If the activities touch only private state, this may not matter. If they both read and update the same state, the exact interleaving can change the result.

== Race conditions and critical sections

#conceptfig([Two increments can leave the counter at 1.], [The counter starts at 0. A mutex lets each worker complete its update before the next one reads.], label: <fig:ipc-lost-update>)[
  #canvas({
    let step = (..utpbox, min-width: 2.1, min-height: 0.78, inner-sep: 1.6mm)
    let final = (..step, font: font("small", weight: "bold", fill: navy))
    let rows = (
      ([Interleaved], ([A reads 0], [B reads 0], [A writes 1], [B writes 1]), [Counter = 1], red, pale-red),
      ([With a mutex], ([A reads 0], [A writes 1], [B reads 1], [B writes 2]), [Counter = 2], teal, pale-teal),
    )
    for (r, (title, actions, outcome, paint, tint)) in rows.enumerate() {
      let y = -1.32 * r
      node((-1.3, y), title, anchor: "east", font: font("small", weight: "bold", fill: navy))
      for (i, action) in actions.enumerate() {
        node((2.65 * i, y), action, name: "step" + str(r) + str(i), ..step)
      }
      node((10.6, y), outcome, name: "result" + str(r), ..final, fill: tint, draw: paint)
      for i in range(3) { connect("step" + str(r) + str(i), "step" + str(r) + str(i + 1), ..utparrow) }
      connect("step" + str(r) + "3", "result" + str(r), ..utparrow)
    }
  })
]

A #term[race condition] occurs when correctness depends on timing the program leaves uncontrolled. Each worker reads the counter, adds one to its local copy, and writes the result. If both read the same old value before either writes, both calculate the same new value, so one increment is lost.

The code that must behave as one indivisible logical action is called a #term[critical section]. Here it covers the read, addition, and write together. A mutex prevents unsafe overlap by allowing one worker at a time to enter that section.

#note[
  Synchronization is not about forcing the whole program to run one step at a time. It protects only the state transition that must not be interleaved incorrectly.
]

== Mutexes and semaphores in plain language

A #term[mutex] is commonly used to give one thread at a time exclusive access to a critical section. A #term[semaphore] maintains a count that can represent available units of a resource or coordinate producer-consumer conditions.

#utptable[
  #tabularx(
    columns: (22%, 32%, 1fr),
    styles: (navy-bold,),
    header: ([Mechanism], [Think of it as], [Typical use]),
    [Mutex], [one key to a protected region], [protect a shared counter or data structure],
    [Counting semaphore], [a controlled count of available units], [free slots, queued items, limited resources],
  )
]

== Producer-consumer and the bounded buffer

A bounded buffer with capacity $N$ can be reasoned about using two counts:

$ mono("empty") + mono("full") = N. $

A producer requires an empty slot before adding an item. A consumer requires a full slot before removing one. In a real concurrent implementation, checking and changing these synchronization values must itself be performed safely.

#example[
  For capacity 3, the initial state may be `empty=3, full=0`. After one successful production it becomes `empty=2, full=1`. A fourth production without any intervening consumption must wait because no empty slot remains.
]

== Communication and synchronization are different questions

Processes have separate address spaces, so they need an interprocess communication (IPC) mechanism to exchange data. Common models include:

#utptable[
  #tabularx(
    columns: (19%, 35%, 1fr),
    styles: (navy-bold,),
    header: ([IPC model], [Main idea], [Introductory trade-off]),
    [Pipe], [ordered byte stream between endpoints], [simple flow, usually directional],
    [Message queue], [discrete messages managed by the kernel], [message boundaries are preserved],
    [Shared memory], [multiple processes map the same memory region], [fast sharing, but concurrent writers need coordination],
    [Socket], [endpoint-based communication], [works locally or across networks],
  )
]

== A pipe moves data; shared memory exposes common data

With a pipe, one process writes bytes and another reads them. Data conceptually travels through a kernel-managed channel.

With shared memory, processes attach the same kernel-managed memory object into their separate address spaces. The bytes do not need to be copied through a read/write stream each time, but the processes must agree on when data is ready and who may modify it.

#warning[
  Shared memory solves the “where can both processes see the data?” problem. It does not by itself solve the “who may update it now?” problem.
]

== System V shared-memory lifecycle

The lab uses System V shared memory because its lifecycle is visible:

+ create or locate a key;
+ create/find a segment with `shmget`;
+ attach it with `shmat`;
+ read or write the shared bytes;
+ detach with `shmdt`;
+ remove the segment with `shmctl(..., IPC_RMID, ...)`.

The `ipcs -m` command lets students observe these kernel-managed objects while they exist.

== How to reason about synchronization problems

For an introductory problem, ask four questions:

+ What state is shared?
+ What invariant should always remain true?
+ Which operation changes that state?
+ What must wait when the required condition is not available?

This approach is more reliable than memorising a sequence of `wait()` and `signal()` calls without understanding the state they protect.
