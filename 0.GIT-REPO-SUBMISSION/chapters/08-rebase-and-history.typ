#import "/.shared/typst/utp.typ": *
#import "../figures/git-figures.typ": *
#unit("chapters", "08-rebase-and-history")

= Rebasing and rewriting history <ch:rebase>

#chapterguide[A feature branch and its base branch.][Replay or reorder commits and verify the new history.]

== Replay a branch onto a new base <sec:what-rebase-does>

#conceptfig([Replay your changes on a new base.], [Git replays C and D on E as C′ and D′. `main` still points to E.], label: <fig:rebase>)[
  #canvas({
    node((2.1, 2.15), [Before rebase], ..gtitle)
    node((0, 0), [A], name: "a1", ..gcommit)
    node((1.4, 0), [B], name: "b1", ..gcommit)
    node((2.8, -0.6), [E], name: "e1", ..gcommit)
    node((2.8, 0.6), [C], name: "c1", ..gcommit)
    node((4.2, 0.6), [D], name: "d1", ..gcommit)
    connect("a1", "b1", ..gparent)
    connect("b1", "e1", ..gparent)
    connect("b1", "c1", ..gparent)
    connect("c1", "d1", ..gparent)
    glabel("d1", [`feature`], "f1")
    glabel("e1", [`main`], "m1", below: true)

    node((9.3, 2.15), [After `git rebase main`], ..gtitle)
    node((6.5, 0), [A], name: "a2", ..gcommit)
    node((7.9, 0), [B], name: "b2", ..gcommit)
    node((9.3, 0), [E], name: "e2", ..gcommit)
    node((10.7, 0), [C′], name: "c2", ..gnew)
    node((12.1, 0), [D′], name: "d2", ..gnew)
    node((9.3, 1.05), [C], name: "c0", ..gdim)
    node((10.7, 1.05), [D], name: "d0", ..gdim)
    connect("a2", "b2", ..gparent)
    connect("b2", "e2", ..gparent)
    connect("e2", "c2", ..gparent)
    connect("c2", "d2", ..gparent)
    connect("b2", "c0", ..gparentdim)
    connect("c0", "d0", ..gparentdim)
    glabel("e2", [`main`], "m2", below: true)
    glabel("d2", [`feature`], "f2", below: true)
    node((11.55, 1.05), [Old commits], anchor: "west", ..gnote)
  })
]

Think of your commits as a stack of edit instructions. If the base document changes, you can apply the instructions to its new version in the same order. That is what `git rebase` does. Each replayed commit has a new parent and gets a new commit ID.

From your feature branch, `git rebase main` uses the local `main` as the base. Update `main` first if you need its latest shared commits.

#utptable[
  #tabularx(
    columns: (38%, 1fr),
    zebra: true, header-fill: pale-gray, rules: ("mid",),
    header: ([Command], [Result]),
    [`git merge main`], [Keeps commit IDs. Joins diverged histories with a merge commit.],
    [`git rebase main`], [Replays your feature commits onto local `main`.],
    [`git pull --rebase`], [Fetches changes, then replays local commits onto the updated upstream branch.],
  )
]

#warning[
  Rebase commits that only you use. When teammates already have your commits, use a merge to keep their commit IDs valid. For your own published feature branch, see #secref(<sec:force-with-lease>) before updating the remote.
]

=== Resolve a conflict <sec:rebase-conflicts>

Edit the conflicted file, stage the resolution with `git add -- style.css` and run `git rebase --continue`. Use `git rebase --abort` to return to the starting point. Use `git rebase --skip` only when you want to omit the current commit.

#pagebreak(weak: true)

== Tidy private history <sec:interactive-rebase>

Use `git rebase -i main` on your feature branch to edit its commits before review. The editor lists the oldest commit first. In this example, Git keeps the first commit and folds the typo fix into it.

```text
pick 1a2b3c4 Add task form
fixup 5d6e7f8 Fix typo in task form
pick 0f1e2d3 Add delete button
```

#utptable[
  #tabularx(
    columns: (28%, 1fr),
    zebra: true, header-fill: pale-gray, rules: ("mid",),
    header: ([To-do action], [Effect]),
    [`pick`], [Apply the commit. Reorder lines to change replay order.],
    [`reword`], [Change the commit message.],
    [`squash`], [Combine with the preceding commit and edit the message.],
    [`fixup`], [Combine with the preceding commit and keep its message.],
    [`edit`], [Pause so you can amend this commit, then continue the rebase.],
    [`drop`], [Omit this commit.],
  )
]

To queue a correction for a private commit, stage the correction and run `git commit --fixup=1a2b3c4`. Then `git rebase -i --autosquash main` moves the fixup next to its target in the to-do list.

=== Copy a single change <sec:cherry-pick>

Run `git cherry-pick -x 6b1f0e3` from the branch that needs the change. Git applies that commit's change as a new commit and records where it came from for a clean application.

=== Recover after a rebase <sec:undo-rebase>

If the rebase is still running, use `git rebase --abort`. After it finishes, find the earlier tip with `git reflog` and create a recovery branch. See #chapref(<ch:undo>) for the steps.
