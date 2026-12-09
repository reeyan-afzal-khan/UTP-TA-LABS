#import "/.shared/typst/utp.typ": *

#utpcompactlabfigure[At a matching node: return the subtree that replaces it][
  #labgraphic[
    #canvas(compact: true, {
      let outcome = (..utpbox, draw: teal, fill: pale-teal, min-height: 2.32,
        text-width: 5.05, align: left, font: font("footnote", fill: navy))
      node((0, 0), [*Matching value* \ `value == root->data`], name: "match", ..utpbox,
        draw: orange, fill: pale-orange, min-width: 4.0, min-height: 1.12)
      node((-3.3, -2.7), [*Zero or one child* \
        Choose the existing child or null. \
        Delete the root and return that child.], name: "single", ..outcome)
      node((3.3, -2.7), [*Two children* \
        Find the leftmost node of the right subtree. \
        Copy its data, delete that node, and return the original root.], name: "two", ..outcome)
      coordinate("split", (0, -0.98))
      connect("match.south", "split", ..utpedge)
      connect("split", "-|", "single.north", ..utparrow, shorten-end: 0.8pt)
      connect("split", "-|", "two.north", ..utparrow, shorten-end: 0.8pt)
      node((0, -4.26), [The caller assigns the returned pointer to its child link or to the tree root.],
        font: font("footnote", fill: muted), text-width: 12.15, align: center)
    })
  ]
]
