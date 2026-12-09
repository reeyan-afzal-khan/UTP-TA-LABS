#import "/.shared/typst/utp.typ": *
#unit("chapters", "09-directory-structures")

= Directories and the File-System Namespace <ch:directories>

#chapterguide[File metadata, inode numbers, and permissions.][Resolve paths, compare hard and symbolic links, and trace a directory walk.]

== Why directories exist

Storage blocks do not naturally come with human-friendly names such as `report.txt`. A file system therefore provides a #term[namespace]: a structured way to associate names with file-system objects.

A directory is part of that namespace. In a Unix-like file system, directory entries associate names with underlying objects identified by metadata such as inode numbers.

== From flat names to a hierarchy

Textbooks often describe several directory organizations:

- #strong[single-level:] every file shares one directory;
- #strong[two-level:] each user receives a separate directory;
- #strong[tree-structured:] directories contain files and subdirectories;
- #strong[graph-like structures:] links allow an object to be reachable through more than one path.

Modern general-purpose systems use hierarchical trees with linking mechanisms.

#conceptfig([Read a path from the root down.], [The tree shows `/home/notes.txt` and other paths under `/`.], label: <fig:directory-tree>)[
  #canvas({
    let dir = (draw: blue, fill: pale-blue, rounded: 2mm, min-width: 2.6, min-height: 0.75, font: font("small", weight: "bold", fill: navy))
    let file = (draw: teal, fill: pale-teal, rounded: 1mm, min-width: 1.9, min-height: 0.65, font: font("script", fill: navy))
    node((0, 0), [root], name: "tree-1", ..dir)
    node((rel: (-4.2, -1.55), to: "tree-1"), [home], name: "tree-2", ..dir)
    connect("tree-1", "tree-2", draw: muted, line-width: widths.thick, end: arrow-tip("Stealth", length: 1.8mm, line: widths.thick))
    node((rel: (-1.175, -1.55), to: "tree-2"), [notes.txt], name: "tree-3", ..file)
    connect("tree-2", "tree-3", draw: muted, line-width: widths.thick, end: arrow-tip("Stealth", length: 1.8mm, line: widths.thick))
    node((rel: (1.175, -1.55), to: "tree-2"), [code.c], name: "tree-4", ..file)
    connect("tree-2", "tree-4", draw: muted, line-width: widths.thick, end: arrow-tip("Stealth", length: 1.8mm, line: widths.thick))
    node((rel: (0, -1.55), to: "tree-1"), [etc], name: "tree-5", ..dir)
    connect("tree-1", "tree-5", draw: muted, line-width: widths.thick, end: arrow-tip("Stealth", length: 1.8mm, line: widths.thick))
    node((rel: (0, -1.55), to: "tree-5"), [config], name: "tree-6", ..file)
    connect("tree-5", "tree-6", draw: muted, line-width: widths.thick, end: arrow-tip("Stealth", length: 1.8mm, line: widths.thick))
    node((rel: (4.2, -1.55), to: "tree-1"), [tmp], name: "tree-7", ..dir)
    connect("tree-1", "tree-7", draw: muted, line-width: widths.thick, end: arrow-tip("Stealth", length: 1.8mm, line: widths.thick))
  })
]

== Absolute and relative paths

An #term[absolute path] begins at the root directory, for example `/home/student/notes.txt`. A #term[relative path] begins at the process’s current working directory.

Two special names appear frequently:

- `.` means the current directory;
- `..` means the parent directory.

The shell maintains a current working directory for itself, and a child process normally inherits that starting directory.

== Pathname resolution is repeated lookup

To resolve `/home/notes.txt`, start at `/`, look up `home`, then look up `notes.txt` inside it. The process needs permission to traverse each directory along the way.

== From a file name to its bytes

#conceptfig([Names, metadata, and data occupy different layers.], [The two directory entries are hard links to the same file.], label: <fig:directory-inode>)[
  #canvas({
    let card = (..utpbox, min-width: 2.6, min-height: 0.86)
    node((0, 0.68), [`notes.txt`], name: "original", ..card)
    node((0, -0.68), [`copy.txt`], name: "hardlink", ..card)
    node((4.08, 0), [Inode 42 \
  link count = 2], name: "inode", ..card, fill: pale-orange, draw: orange)
    node((8.18, 0), [File bytes], name: "blocks", ..card)
    connect("original.east", "inode.west", ..utparrow)
    connect("hardlink.east", "inode.west", ..utparrow)
    connect("inode.east", "blocks.west", ..utparrow)
    node((0, -1.42), [Directory entries], ..utplabel)
    node((4.08, -1.42), [Metadata], ..utplabel)
    node((8.18, -1.42), [Data blocks], ..utplabel)
  })
]

A directory entry maps a name to an inode. The inode stores metadata such as object type, owner, permissions, timestamps, size, link count, and the mapping to data blocks.

== Hard and symbolic links

Hard-link names are peers. Removing one entry lowers the inode’s link count, and the other name still reaches the file. A symbolic link has its own inode and stores a pathname. Following it starts another lookup.

#utptable[
  #tabularx(
    columns: (28%, 1fr, 1fr),
    styles: (navy-bold,),
    header: ([Feature], [Hard link], [Symbolic link]),
    [Underlying inode], [same inode as target], [separate inode],
    [Stores a pathname], [no], [yes],
    [Can become dangling], [not in the same way], [yes, if target path disappears],
    [Recursive traversal concern], [ordinary name to same object], [can create path-following cycles],
  )
]

== Recursive traversal

A directory walker opens a directory, reads each entry, and recursively repeats the operation for child directories. Two practical rules matter:

+ do not recurse into `.` and `..`;
+ decide deliberately whether symbolic links will be followed.

Blindly following links can revisit the same locations indefinitely if links form a cycle.

== Directory operations and consistency

Common namespace operations include create, list, rename, link, unlink, and traverse. A real file system must update its metadata consistently even if two processes act at once or a crash interrupts an update.

The lab stays at an observable introductory level: you create a small tree, inspect inode identity and links, and compare the shell’s view with a recursive C walker.
