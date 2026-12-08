#import "/.shared/typst/utp.typ": *
#import "../figures/git-figures.typ": *
#unit("chapters", "09-investigating-history")

= Searching and debugging history <ch:investigate>

Think of Git history as a shelf of saved drafts. `git log` helps you locate a draft, and `git show` opens it. When you know the change you are looking for, start by narrowing the search.

== Name commits and compare branches <sec:ranges>

#utptable[
  #tabularx(
    columns: (43%, 1fr),
    zebra: true, header-fill: pale-gray, rules: ("mid",),
    header: ([Reference or command], [Result]),
    [`4c2a9e1`, `main`, `v1.0.0`], [One commit, named by hash, branch or tag.],
    [`HEAD~2`], [Two first-parent steps back from the current commit.],
    [`HEAD^2`], [The second parent of a merge commit at `HEAD`.],
    [`git log main..feature`], [Commits in `feature` absent from `main`.],
    [`git log main...feature`], [Commits unique to either branch.],
    [`git diff main...feature`], [File changes from the merge base to `feature`.],
  )
]

=== Search by file, text or author <sec:filter-log>

#utptable[
  #tabularx(
    columns: (56%, 1fr),
    zebra: true, header-fill: pale-gray, rules: ("mid",),
    header: ([Command], [Search by]),
    [`git log --oneline -- index.html`], [Commits that changed a file.],
    [`git log --author="Aisha" --since="2 weeks ago"`], [Author and date.],
    [`git log -S"load_data" --oneline`], [A change in the number of exact matches.],
    [`git log -G"^def load_" --oneline`], [Added or removed lines matching a pattern.],
    [`git grep -n "load_data" v1.0.0`], [Text in a named version, with line numbers.],
  )
]

Use `git blame -w -L 12,20 -- index.html` to see which commits last touched lines 12 to 20, ignoring whitespace changes. Open a result with `git show HASH` to read the change and the commit message.

#pagebreak(weak: true)

== Find the first broken version <sec:bisect>

`git bisect` works like guessing a number by asking whether it is higher or lower. You give Git one version that works and one that fails. Each test of a midpoint narrows down the range.

#utpfig([The lines mark the remaining candidate commits after each test. F is the first failing commit.], label: <fig:bisect>)[
  #canvas({
    let names = ("A", "B", "C", "D", "E", "F", "G", "H", "I")
    for (i, l) in names.enumerate() {
      let style = if l == "A" { ggood } else if l in ("F", "I") { gbad } else { gcommit }
      node((i * 1.35, 0), l, name: l, ..style)
      if i > 0 { connect(names.at(i - 1), l, ..gparent) }
    }
    node(above-of("A", 0.28), [Known good], ..gnote)
    node(above-of("I", 0.28), [Known bad], ..gnote)
    for (index, label, start, end) in (
      (0, [E passes], 5, 8),
      (1, [G fails], 5, 6),
      (2, [F fails], 5, 5),
    ) {
      let y = -0.76 - index * 0.54
      node((0.8, y), label, anchor: "west", ..gtitle)
      let tone = if index == 2 { orange } else { blue }
      connect((start * 1.35 - 0.23, y), (end * 1.35 + 0.23, y), draw: tone, line-width: 2pt)
      if index == 2 { node((7.28, y), [First bad commit], anchor: "west", ..gnote) }
    }
  })
]

Start on a known bad commit. Replace `v1.0.0` with a tag or hash where the same check passes.

```terminal
git bisect start HEAD v1.0.0
```

For manual testing, check the version Git opens and run `git bisect good` or `git bisect bad`. Repeat until Git reports the first bad commit. Use `git bisect skip` when you cannot test a version. Finish with `git bisect reset`.

=== Run a repeatable test

To automate the search, use the same test script at every version. Keep it outside the repository and have it return `0` for good, `1` for bad and `125` when a version cannot be tested.

```terminal
git bisect start HEAD v1.0.0
git bisect run python ../check_counter.py
git bisect reset
```

#note[
  Save or stash your work before starting. Bisect checks out older commits in detached `HEAD` (#secref(<sec:detached-head>)). `git bisect reset` returns you to the starting branch or commit.
]
