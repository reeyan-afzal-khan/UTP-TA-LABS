#import "/.shared/typst/utp.typ": *
#unit("chapters", "01-introduction")

= Introduction to Data Structures <ch:introduction>

#chapterguide[C++ variables and control flow.][Choose a data structure and model a record with `struct`.]

A #term[data structure] organises values and their relationships in memory.

== Classification of data structures

#conceptfig([Store a value, a sequence, or a set of relationships.], [The course groups structures by what they hold and how their elements connect.], label: <fig:ds-classification>)[
  #canvas({
    let root = (..utpbox, min-width: 4.2, min-height: 1, font: font("normal", weight: "bold", fill: navy))
    let category = (..utpbox, line-width: 0.6pt, text-width: 4.45, min-height: 1.85, inner-ysep: 2.5mm)
    let branch = (..category, draw: teal, fill: pale-teal, min-height: 2.0)
    let trunk = (line-width: widths.thick, draw: teal)
    let link-style = (..utparrow, shorten-end: 0.8pt)
    node((0, 0), [Data Structures], name: "ds", ..root)
    node((-3.5, -2.5), [*Primitive* \
      #fsize("footnote")[Basic values handled directly \
      Integer, floating-point, character, string constant, pointer]], name: "p", ..category)
    node((2.65, -2.5), [*Non-primitive* \
      #fsize("footnote")[Built from primitive values to store collections or relationships]], name: "np", ..category)
    node((-0.2, -5.85), [*Linear* \
      #fsize("footnote")[Elements form a single sequence \
      Array, linked list, stack, queue]], name: "lin", ..branch)
    node((5.5, -5.85), [*Non-linear* \
      #fsize("footnote")[Elements form hierarchies or networks \
      Tree, graph]], name: "nonlin", ..branch)
    coordinate("topfork", (0, -0.78))
    connect("ds.south", "topfork", ..trunk)
    connect("topfork", "-|", "p.north", ..link-style)
    connect("topfork", "-|", "np.north", ..link-style)
    circle-at("topfork", 0.9963pt, fill: teal, draw: none)
    coordinate("lowerfork", (2.65, -4.15))
    connect("np.south", "lowerfork", ..trunk)
    connect("lowerfork", "-|", "lin.north", ..link-style)
    connect("lowerfork", "-|", "nonlin.north", ..link-style)
    circle-at("lowerfork", 0.9963pt, fill: teal, draw: none)
  })
]

$ "Program" = "Algorithm" + "Data Structure". $

An algorithm specifies the steps. The data structure arranges the values those steps use.

=== Primitive data structures

Primitive values support four basic operations: create, access, update, and delete.

#note[
  The Week I classification is the course framing. In modern C++, types such as `std::string` are library classes rather than built-in primitive machine types. Keep the slide classification for this course, but be aware that language-level terminology can be more precise.
]

=== Non-primitive data structures

A non-primitive structure can hold values of the same type (homogeneous) or different types (heterogeneous).

=== Linear data structures

#conceptfig([A linear structure has a single sequence.], [Each element has at most one predecessor and one successor along that sequence.], label: <fig:linear-shape>)[
  #canvas({
    for (i, vv) in ("A", "B", "C", "D").enumerate() {
      node((1.85 * i, 0), [#vv], name: "c" + str(i), ..utpcell, min-width: 1.3)
    }
    for i in range(0, 3) {
      let j = int(i + 1)
      connect("c" + str(i), "c" + str(j), ..utparrow)
    }
    node(below-of("c1", 0.5), [one predecessor, one successor: a single chain], ..utplabel, xshift: 0.9cm)
  })
]

=== Non-linear data structures

A non-linear structure allows one item to connect to several other items. The slides emphasize hierarchical or parent-child relationships and give #term[trees] and #term[graphs] as the main examples.

#utpfig([Two non-linear shapes. A tree imposes a strict hierarchy with one path between any two nodes; a graph allows cycles and several competing paths, which is why graph traversal must remember what it has already visited.], label: <fig:nonlinear-shape>)[
  #canvas({
    let figuretitle = (font: font("small", weight: "bold"), align: center, text: navy)
    draw.scope({
      node((0, 0), [A], name: "a", ..utpnode)
      node((-1.1, -1.15), [B], name: "b", ..utpnode)
      node((1.1, -1.15), [C], name: "c", ..utpnode)
      node((-1.75, -2.3), [D], name: "d", ..utpnode)
      node((-0.45, -2.3), [E], name: "e", ..utpnode)
      connect("a", "b", ..utpedge)
      connect("a", "c", ..utpedge)
      connect("b", "d", ..utpedge)
      connect("b", "e", ..utpedge)
      node((0, 0.92), [Rooted tree], ..figuretitle)
      node((0, -3.55), [#strong[Hierarchical structure] \ #v(0.9963pt)
   Unique path: $A arrow.r B arrow.r E$], ..utplabel, align: center)
    })
    draw.scope({
      draw.translate((6.1, 0))
      node((0, 0), [P], name: "p", ..utpnode)
      node((-1.15, -1.3), [Q], name: "q", ..utpnode)
      node((1.15, -1.3), [R], name: "r", ..utpnode)
      node((0, -2.45), [S], name: "s", ..utpnode)
      connect("p", "q", ..utpedge)
      connect("p", "r", ..utpedge)
      connect("q", "s", ..utpedge)
      connect("r", "s", ..utpedge)
      connect("q", "r", ..utpedge)
      node((0, 0.92), [Undirected graph], ..figuretitle)
      node((0, -3.55), [#strong[Network structure] \ #v(0.9963pt)
   Alternative paths: $P arrow.r Q arrow.r S$ or $P arrow.r R arrow.r S$], ..utplabel, align: center)
    })
  })
]

#note[
  Five student ages are data. Storing them as an array is a structural choice. Storing each student’s ID, name, age, and course together in one record is a different structural choice. The values may be similar, but the relationships you need to preserve are different.
]

Figures~#ref(<fig:same-data-array>)--@fig:same-data-tree make the point concrete. The five values never change, but each layout
answers a different question cheaply and a different question expensively. Choosing the
structure #emph[is] choosing which operations will be fast.

#utpfig([The values occupy indexed positions. Reaching a known index is constant time, while inserting in the middle requires shifting later values.], label: <fig:same-data-array>)[
  #canvas({
    node((-0.15, 0.95), [ARRAY], font: font("normal", weight: "bold", fill: navy))
    for (i, vv) in (12, 25, 18, 30, 22).enumerate() {
      node((0.9 * i, 0), [#vv], name: "a" + str(i), font: font("small"), ..utpcell, min-width: 0.9, min-height: 0.75)
      node((0.9 * i, -0.62), [#i], font: font("small"), ..utplabel)
    }
    node((5.9, 0), [reach item 4 #cxg[$O(1)$] \
   insert in middle #cxr[$O(n)$]], font: font("small"), ..utplabel, align: left, anchor: "west")
  })
]

#utpfig([The values are connected by links rather than indices. Reaching item 4 requires traversal, but insertion is constant time once the location is known.], label: <fig:same-data-list>)[
  #canvas({
    node((-0.15, 0.95), [LINKED LIST], font: font("normal", weight: "bold", fill: navy))
    for (i, vv) in (12, 25, 18, 30, 22).enumerate() {
      node((1.06 * i, 0), [#vv], name: "l" + str(i), font: font("small"), ..utpcell, min-width: 0.72, min-height: 0.75)
    }
    for i in range(0, 4) {
      let j = int(i + 1)
      connect("l" + str(i), "l" + str(j), ..utpptr)
    }
    node((rel: (0.2, 0), to: "l4.east"), [#ptrnull], font: font("small"), ..utplabel, anchor: "west")
    node((5.9, 0), [reach item 4 #cxr[$O(n)$] \
   insert once located #cxg[$O(1)$]], font: font("small"), ..utplabel, align: left, anchor: "west")
  })
]

#utpfig([The same values form an ordered hierarchy. A balanced tree supports logarithmic search while an ordered traversal still visits every value.], label: <fig:same-data-tree>)[
  #canvas({
    node((-0.75, 1.3), [SEARCH TREE], font: font("normal", weight: "bold", fill: navy))
    node((1.1, 0.75), [18], name: "t18", font: font("small"), ..utpnode, min-size: 0.7)
    node((0, -0.25), [12], name: "t12", font: font("small"), ..utpnode, min-size: 0.7)
    node((2.2, -0.25), [25], name: "t25", font: font("small"), ..utpnode, min-size: 0.7)
    node((1.5, -1.3), [22], name: "t22", font: font("small"), ..utpnode, min-size: 0.7)
    node((2.9, -1.3), [30], name: "t30", font: font("small"), ..utpnode, min-size: 0.7)
    connect("t18", "t12", ..utpedge)
    connect("t18", "t25", ..utpedge)
    connect("t25", "t22", ..utpedge)
    connect("t25", "t30", ..utpedge)
    node((5.3, -0.25), [search by value #cxg[$O(log n)$] \
   ordered scan #cxg[$O(n)$], sorted], font: font("small"), ..utplabel, align: left, anchor: "west")
  })
]

== Common operations

For non-primitive structures, the Week I slides list the following common operations:

#utptable[
  #tabularx(
    columns: (19%, 1fr),
    styles: (navy-bold,),
    header: ([Operation], [Meaning in the course context]),
    [Traversal], [Visit elements systematically.],
    [Insertion], [Add a new element.],
    [Selection], [Access or choose a particular element.],
    [Searching], [Find an element that matches a condition or key.],
    [Sorting], [Rearrange elements into a specified order.],
    [Merging], [Combine structures or collections.],
    [Destroy/Delete], [Remove elements or release the structure.],
  )
]

These operation names recur throughout the course. The important change from chapter to chapter is not the operation itself, but how the structure makes the operation easier or harder.

== Primitive vs non-primitive structures

#utptable[
  #tabularx(
    columns: (18%, 31%, 1fr),
    styles: (navy-bold,),
    header: ([Feature], [Primitive], [Non-primitive]),
    [Meaning], [Basic built-in or basic-value type in the course classification], [Built using primitive types],
    [Examples], [`int`, `float`, `char`, pointer], [array, linked list, tree, graph],
    [Structure], [Simple], [Can store groups or relationships],
    [Memory use], [Usually fixed/simple], [Can be static or dynamic],
    [Use case], [Single value], [Grouped or connected data],
  )
]

== Correctness and cost

- *Correctness.* The structure implements the promised operations.
- *Time complexity.* How does work grow as the input gets larger?
- *Space complexity.* How does memory use grow?

#block(breakable: false)[
  === Big-O growth rates <sec:complexity-growth>

  Big-O describes an upper bound on the rate of growth. The curves compare shapes; the table connects each shape to familiar operations.

  #conceptfig([How fast does the work grow?], [Lower curves scale more slowly as input size rises.], label: <fig:growth-rates>)[#resizebox(96%)[#canvas({
      let curve-style = (line-width: 1.6438pt, end: arrow-tip("Stealth", length: 2.2mm, width: 1.6mm, line: 1.6438pt))
      let directlabel = (font: font("footnote", weight: "bold"), inner-sep: 0.797pt)
      let logarithmic = green
      let linear = mix(gold, 64%, other: navy)
      let cubic = mix(red, 60%, other: navy)
      let exponential = purple
      let factorial = mix(purple, 56%, other: navy)
      connect((0, 0), (12.1, 0), line-width: 1.0461pt, draw: mix(muted, 88%, other: black), end: arrow-tip("Stealth", length: 2.9mm, line: 1.0461pt))
      connect((0, 0), (0, 8.1), line-width: 1.0461pt, draw: mix(muted, 88%, other: black), end: arrow-tip("Stealth", length: 2.9mm, line: 1.0461pt))
      node((6.05, -0.43), [Input Size], font: font("small", weight: "bold", fill: navy), anchor: "north")
      node((-0.64, 4.05), [Computations], font: font("small", weight: "bold", fill: navy), rotate: (90) * 1deg, anchor: "south")
      coordinate("start", (0.38, 0.42))
      connect("start", (8.72, 0.42), ..curve-style, draw: blue)
      curve("start", (8.72, 1.64), (1.02, 1.25), (3.22, 1.48), ..curve-style, draw: logarithmic)
      connect("start", (8.72, 2.86), ..curve-style, draw: linear)
      curve("start", (8.28, 4.06), (3.4, 1.08), (6.65, 2.82), ..curve-style, draw: orange)
      curve("start", (7.88, 5.62), (3.95, 0.53), (7.02, 2.35), ..curve-style, draw: red)
      curve("start", (7.18, 7.2), (3.45, 0.44), (6.05, 1.48), ..curve-style, draw: cubic)
      curve("start", (5.12, 7.45), (2.22, 0.41), (4.47, 0.89), ..curve-style, draw: exponential)
      curve("start", (2.72, 7.47), (1.34, 0.4), (2.49, 0.69), ..curve-style, draw: factorial)
      node((2.3, 7.55), [Factorial -- $O(n!)$], ..directlabel, text: factorial, anchor: "south")
      node((5.12, 7.55), [Exponential -- $O(2^n)$], ..directlabel, text: exponential, anchor: "south")
      node((7.34, 7.2), [Cubic -- $O(n^3)$], ..directlabel, text: cubic, anchor: "west")
      node((8.1, 5.62), [Quadratic -- $O(n^2)$], ..directlabel, text: red, anchor: "west")
      node((8.5, 4.06), [Log-linear -- $O(n log n)$], ..directlabel, text: orange, anchor: "west")
      node((8.94, 2.86), [Linear -- $O(n)$], ..directlabel, text: linear, anchor: "west")
      node((8.94, 1.64), [Logarithmic -- $O(log n)$], ..directlabel, text: logarithmic, anchor: "west")
      node((8.94, 0.42), [Constant -- $O(1)$], ..directlabel, text: blue, anchor: "west")
    })]]
]

#utptable[
  #tabularx(
    columns: (11%, 20%, 18%, 1fr),
    styles: (navy-bold,),
    header: ([Class], [Figure label], [Growth function], [Typical examples]),
    [$O(1)$], [Constant], [$f(n)=1$], [Array access; hash computation.],
    [$O(log n)$], [Logarithmic], [$f(n)=log_2 n$], [Binary search; balanced-BST lookup.],
    [$O(n)$], [Linear], [$f(n)=n$], [Linear search; linked-list traversal.],
    [$O(n log n)$], [Log-linear], [$f(n)=n log_2 n$], [Merge sort; heap sort.],
    [$O(n^2)$], [Quadratic], [$f(n)=n^2$], [Bubble sort; selection sort.],
    [$O(n^3)$], [Cubic], [$f(n)=n^3$], [Triple-nested loops; Floyd--Warshall.],
    [$O(2^n)$], [Exponential], [$f(n)=2^n$], [Subset enumeration; exhaustive include/exclude search.],
    [$O(n!)$], [Factorial], [$f(n)=n!$], [Permutation enumeration; brute-force traveling salesperson search.],
  )
]

== C++ practical: structures (`struct`)

The slides introduce `struct` as a user-defined C/C++ data type that groups items of different types into a single record.

```cpp
    int id;
    string name;
    int age;
    string course;
};
```

Each variable of type `Student` contains all four fields.

#example[
  Suppose one student has ID 1001, name “Amina”, age 20, and course “Computer Science”. These values have different primitive or library types, but they belong to one logical record. A `struct` preserves that relationship.
]

```cpp
s.id = 1001;
s.name = "Amina";
s.age = 20;
s.course = "Computer Science";

cout << s.id << " " << s.name << " "
     << s.age << " " << s.course << '\n';
```

== Putting records into an array

The Week I lab asks for at least five student records, then display, search, and update operations. One direct representation is an array of `Student` records.

```cpp
Student students[N] = {
    {1001, "Amina", 20, "CS"},
    {1002, "Ben",   21, "IT"},
    {1003, "Chen",  20, "CS"},
    {1004, "Devi",  22, "IS"},
    {1005, "Ehsan", 21, "IT"}
};
```

Searching by ID can be performed by examining records one by one.

```cpp
for (int i = 0; i < N; ++i) {
    if (students[i].id == target) {
        cout << "Found: " << students[i].name << '\n';
        break;
    }
}
```
