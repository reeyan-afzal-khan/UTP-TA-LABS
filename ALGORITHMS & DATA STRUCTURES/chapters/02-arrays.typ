#import "/.shared/typst/utp.typ": *
#unit("chapters", "02-arrays")

= Arrays and Two-Dimensional Arrays <ch:arrays>

#chapterguide[Primitive and composite structures in #chapref(<ch:introduction>).][Index contiguous arrays and traverse a matrix.]

An #term[array] stores same-type values in consecutive memory slots.

== What is an array?

#conceptfig([An index selects a position.], [With zero-based indexing, `A[3]` is the fourth element.], label: <fig:array-1d>)[
  #canvas({
    for (i, vv) in (12, 25, 18, 30, 22).enumerate() {
      node((1.55 * i, 0), [#vv], name: "c" + str(i), ..utpcell, min-width: 1.5, min-height: 0.95)
      node((1.55 * i, -0.78), [index #i], ..utplabel)
    }
    node((-0.95, 0), [`A`], ..utplabel, anchor: "east")
    connect((-0.78, 0.62), (6.98, 0.62), ..utpbrace)
    node((3.1, 0.86), [5 elements, all `int`, stored back to back], ..utplabel, anchor: "south")
  })
]

== Address calculation

#conceptfig([Base address + index × element size], [The highlighted slot starts 12 bytes after the array’s base.], label: <fig:array-memory>)[
  #canvas({
    for (i, vv) in (12, 25, 18, 30, 22).enumerate() {
      let addr = int(1000 + 4 * i)
      if i == 3 {
        node((1.68 * i, 0), [#vv], name: "m" + str(i), ..utphot, min-width: 1.62, min-height: 0.9)
      } else {
        node((1.68 * i, 0), [#vv], name: "m" + str(i), ..utpcell, min-width: 1.62, min-height: 0.9)
      }
      node((1.68 * i, -0.72), [#mono[#addr]], ..utplabel)
      node((1.68 * i, 0.75), [#mono[A\[#i\]]], ..utplabel)
    }
    node((-1.05, -0.72), [byte \
  address], ..utplabel, anchor: "east", align: right)
    brace((-0.86, -1.05), (5.9, -1.05), mirror: true, amplitude: 3.9851pt, raise: 1.9925pt, draw: orange, line-width: widths.semithick)
    node((2.5, -1.5), [offset $=3 times 4=12$ bytes#h(2em)address $=1000+12=1012$], ..utptag, anchor: "north", align: center)
  })
]

A zero-based index is an offset in elements. Multiplying by the element size gives the offset in bytes. Direct access takes #cxg[$O(1)$] time because each index uses the same arithmetic.

$ op("address")(A[i]) = op("base")(A) + i times op("sizeof")(A[0]). $

#example[
  If the base address is 1000 and each integer occupies 4 bytes, then the address of `A[3]` is

  $ 1000 + 3(4) = 1012. $
]

== One-dimensional vs two-dimensional arrays

#conceptfig([Choose the row, then the column.], [Row~1, column~2 holds 6.], label: <fig:array-2d>)[
  #canvas({
    for r in range(0, 3) {
      for c in range(0, 3) {
        let vv = int(3 * r + c + 1)
        if r == 1 {
          if c == 2 {
            node((1.15 * c, -0.85 * r), [#vv], ..utphot, min-width: 1.15, min-height: 0.85)
          } else {
            node((1.15 * c, -0.85 * r), [#vv], ..utpcell, min-width: 1.15, min-height: 0.85)
          }
        } else {
          node((1.15 * c, -0.85 * r), [#vv], ..utpcell, min-width: 1.15, min-height: 0.85)
        }
      }
    }
    for c in range(0, 3) {
      node((1.15 * c, 0.68), [col #c], ..utplabel)
    }
    for r in range(0, 3) {
      node((-0.72, -0.85 * r), [row #r], ..utplabel, anchor: "east")
    }
    node((2.9, -0.85), [$arrow.l$ `matrix[1][2]` $=6$], ..utptag, anchor: "west", align: left)
  })
]

#conceptfig([C++ stores matrix rows end to end.], [`matrix[r][c]` is at flat offset $r times 3 + c$ in this grid.], label: <fig:row-major>)[
  #canvas({
    for i in range(0, 9) {
      let vv = int(i + 1)
      let r = int(int(i / 3))
      let st = none
      if r == 0 {
        st = utpcell
      }
      if r == 1 {
        st = utpdone
      }
      if r == 2 {
        st = utphot
      }
      node((0.94 * i, 0), [#vv], name: "f" + str(i), ..st, min-width: 0.92, min-height: 0.8)
      node((0.94 * i, -0.66), [#i], ..utplabel)
    }
    brace((-0.45, 0.44), (2.33, 0.44), amplitude: 3.4869pt, raise: 1.9925pt, draw: blue, line-width: widths.semithick)
    brace((2.37, 0.44), (5.15, 0.44), amplitude: 3.4869pt, raise: 1.9925pt, draw: green, line-width: widths.semithick)
    brace((5.19, 0.44), (7.97, 0.44), amplitude: 3.4869pt, raise: 1.9925pt, draw: orange, line-width: widths.semithick)
    node((0.94, 0.72), [row 0], ..utplabel, anchor: "south", text: blue)
    node((3.76, 0.72), [row 1], ..utplabel, anchor: "south", text: green)
    node((6.58, 0.72), [row 2], ..utplabel, anchor: "south", text: orange)
    node((3.76, -1), [flat offset $=r times "(number of columns)"+c$], ..utplabel, anchor: "north", align: center)
  })
]

This layout is #term[row-major order]. Traversing row by row visits consecutive memory slots and is usually friendlier to the cache.

```cpp
int matrix[3][3] = {
    {1, 2, 3},
    {4, 5, 6},
    {7, 8, 9}
};

cout << matrix[1][2];   // 6
```

== Processing a 2D array with nested loops

The Week II summary explicitly connects 2D arrays with nested loops.

```cpp
    for (int c = 0; c < 3; ++c) {
        cout << matrix[r][c] << ' ';
    }
    cout << '\n';
}
```

The outer loop changes rows, while the inner loop visits the columns within the current row.

#example[
  To compute the sum of every element in a $3 times 3$ matrix, initialize `sum = 0`, visit each pair `[r][c]`, and add the value. The traversal touches each matrix cell once.
]

== Why arrays are useful

The Week II slides give three practical motivations:

- multiple values can be stored under one variable name;
- multiple values can be processed quickly and systematically;
- searching and sorting operations can be applied naturally to the indexed sequence.

Arrays are especially useful when the number of elements is known and direct index access is important.

== The cost of an insertion

#conceptfig([Open a slot by shifting the tail.], [Inserting 99 moves three elements one position to the right.], label: <fig:array-insert>)[
  #canvas({
    node((-0.7, 0), [before], ..utplabel, anchor: "east")
    for (i, vv) in (12, 25, 18, 30, 22).enumerate() {
      node((1.05 * i, 0), [#vv], name: "b" + str(i), ..utpcell, min-width: 1, min-height: 0.8)
    }
    node((5.25, 0), [], ..utpdim, min-width: 1, min-height: 0.8)
    for i in range(0, 6) {
      node((1.05 * i, -0.62), [#i], ..utplabel)
    }
    for i in range(2, 5) {
      let x = 1.05 * i
      connect((x, -1.15), (rel: (1.05, 0), to: (x, -1.15)), ..utparrow)
    }
    node((1.6, -1.15), [shift $arrow.r$], ..utptag, anchor: "east")
    draw.scope({
      draw.translate((0, -2.3))
      node((-0.7, 0), [after], ..utplabel, anchor: "east")
      node((0, 0), [12], ..utpcell, min-width: 1, min-height: 0.8)
      node((1.05, 0), [25], ..utpcell, min-width: 1, min-height: 0.8)
      node((2.1, 0), [99], ..utphot, min-width: 1, min-height: 0.8)
      node((3.15, 0), [18], ..utpdone, min-width: 1, min-height: 0.8)
      node((4.2, 0), [30], ..utpdone, min-width: 1, min-height: 0.8)
      node((5.25, 0), [22], ..utpdone, min-width: 1, min-height: 0.8)
      for i in range(0, 6) {
        node((1.05 * i, -0.62), [#i], ..utplabel)
      }
      node((6, 0), [3 elements moved], ..utptag, anchor: "west")
    })
  })
]

Indexing takes #cxg[$O(1)$], but inserting near the front takes #cxr[$O(n)$] moves. Deletion shifts the remaining elements left to close the gap.

== Array access vs later pointer-based access

The next chapter introduces linked lists. The contrast begins here.

#utptable[
  #tabularx(
    columns: (22%, 1fr, 1fr),
    styles: (navy-bold,),
    header: ([Question], [Array], [Linked-list preview]),
    [How do I reach item 4?], [Use an index directly.], [Start at the head and follow links.],
    [Memory layout], [Contiguous.], [Non-contiguous is allowed.],
    [Size], [Typically fixed for a raw C++ array.], [Nodes can be allocated dynamically.],
    [Extra pointer memory], [Not needed per element.], [Required for links.],
  )
]

== Matrix multiplication as a lab-style problem

The Week II material explicitly points to multi-dimensional array problems such as matrix multiplication. If $A$ is $m times k$ and $B$ is $k times n$, then the product $C$ is $m times n$ with

$ C[i][j] = sum _(t=0)^(k-1) A[i][t]B[t][j]. $

```cpp
    for (int j = 0; j < n; ++j) {
        C[i][j] = 0;
        for (int t = 0; t < k; ++t) {
            C[i][j] += A[i][t] * B[t][j];
        }
    }
}
```

#note[
  The matrix-multiplication formula and loop structure are an implementation expansion of the Week II lab prompt, which asks for multidimensional-array problems such as matrix multiplication but does not spell out the algorithm.
]

#warning[
  Do not confuse an index with the stored value. In the array `[12,25,18,30,22]`, index 3 is the position and 30 is the value at that position.
]
