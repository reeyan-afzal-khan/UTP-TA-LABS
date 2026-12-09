#import "/.shared/typst/utp.typ": *
#unit("chapters", "07-contiguous-memory-allocation")

= Contiguous Memory Allocation <ch:allocation>

#chapterguide[Arithmetic and a process’s memory needs.][Trace First, Best, and Worst Fit and distinguish both types of fragmentation.]

== The allocation problem

A request must fit inside one free region, or #term[hole]. Putting 120 bytes into a 500-byte hole leaves a 380-byte hole.

== Internal and external fragmentation

#conceptfig([Wasted space can sit inside a block or between blocks.], [The free holes total 170 bytes, but the largest holds 70. A 100-byte request fails.], label: <fig:fragmentation-types>)[
  #canvas({
    let cell-style = (min-height: 0.8)
    node((0, 0), [Internal], ..utplabel, anchor: "east")
    node((1.75, 0), [120 used], ..utpcell, ..cell-style, min-width: 2.8)
    node((3.8, 0), [30 unused], ..utphot, ..cell-style, min-width: 1.3)
    brace((0.35, 0.49), (4.45, 0.49), ..utpbrace)
    node((2.4, 0.77), [150-byte allocation], ..utplabel, anchor: "south")
    node((0, -1.55), [External], ..utplabel, anchor: "east")
    node((1.3, -1.55), [70 free], ..utphot, ..cell-style, min-width: 1.9)
    node((3.02, -1.55), [Used], ..utpcell, ..cell-style, min-width: 1.54)
    node((4.42, -1.55), [40 free], ..utphot, ..cell-style, min-width: 1.25)
    node((5.94, -1.55), [Used], ..utpcell, ..cell-style, min-width: 1.79)
    node((7.66, -1.55), [60 free], ..utphot, ..cell-style, min-width: 1.65)
  })
]

#term[Internal fragmentation] is space reserved by an allocation but left unused. #term[External fragmentation] leaves several separate free holes.

== How placement policies choose a hole

For a request of 200, start with holes of 120, 500, and 250 in that order.

#utptable[
  #tabularx(
    columns: (18%, 1fr, 20%, 23%),
    styles: (navy-bold,),
    header: ([Policy], [Search rule], [Selected hole], [Hole sizes after]),
    [First fit], [Stop at the first sufficient hole.], [500], [120, 300, 250],
    [Best fit], [Use the smallest sufficient hole.], [250], [120, 500, 50],
    [Worst fit], [Use the largest hole.], [500], [120, 300, 250],
  )
]

Best fit can leave a remainder too small for the next request. Worst fit leaves a larger remainder but uses up the largest available hole. All three make an #emph[online] choice using the current request and free list.

== Freeing memory and coalescing holes

Real allocators must also handle deallocation. If two free holes become physically adjacent, the allocator may #term[coalesce] them into one larger hole.

For example, imagine allocated block A lies between two free regions of 100 and 80. If A is later freed and has size 50, all three adjacent regions can potentially become one 230-unit hole. Without coalescing, the allocator would see several smaller pieces instead.

== Compaction is conceptually different

Coalescing combines only free regions that are already adjacent. #term[Compaction] moves allocated regions so scattered free space becomes contiguous. Moving live memory is expensive and requires address-management support, which is one reason paging becomes attractive in later chapters.

== How to compare placement policies fairly

Keep the initial holes and request order identical. Record after every request:

- selected hole;
- hole size before allocation;
- request size;
- remainder;
- complete free-hole list.

Useful summary measures include total free memory, the largest remaining hole, number of holes, and whether a request failed.

#warning[
  A result from one request sequence is evidence about that workload, not proof that one policy is universally superior.
]

== What the Lab 7 simulator leaves out

The lab intentionally ignores many details of production allocators: metadata overhead, alignment, multiple free lists, coalescing strategies, page-based allocation, and concurrency. Its purpose is to make the placement decision itself easy to see.
