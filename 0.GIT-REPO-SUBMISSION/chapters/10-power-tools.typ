#import "/.shared/typst/utp.typ": *
#import "../figures/git-figures.typ": gplace, gremoteplace, gforward, gback, gnote, gcmd, gcommit, gnew, gparent, glabel
#unit("chapters", "10-power-tools")

= Stashes, tags and other power tools <ch:power-tools>

== Put unfinished work in a drawer <sec:stash>

You are halfway through a login form when a teammate asks for a quick fix on `main`. A stash is a local drawer for edits. Put the form away, switch branches, then bring the edits back when you return.

#utpfig([A stash keeps unfinished edits on your computer while you work on another branch.], label: <fig:stash-drawer>)[
  #canvas({
    node((0, 0), [#strong[Working folder] \ Unfinished edits], name: "folder", ..gplace, min-width: 3.35)
    node((8.8, 0), [#strong[Stash] \ Saved locally], name: "drawer", ..gremoteplace, min-width: 3.35)
    connect((1.9, 0.26), (6.9, 0.26), ..gforward)
    connect((6.9, -0.26), (1.9, -0.26), ..gback)
    node((4.4, 0.62), gcmd[git stash push], ..gnote)
    node((4.4, -0.62), gcmd[git stash pop], ..gnote)
  })
]

#utptable[
  #tabularx(
    columns: (52%, 1fr),
    zebra: true, header-fill: pale-gray, rules: ("mid",),
    header: ([Command], [Result]),
    [`git stash push -u -m "Pause login form"`], [Save edits, including untracked files.],
    [`git stash list`], [List saved stashes.],
    [`git stash pop`], [Restore the newest stash and remove it on success.],
    [`git stash apply`], [Restore the edits and keep the stash.],
  )
]

The `-u` option includes new, untracked files. Switch back to the original branch before restoring your work. If Git reports a conflict, resolve it and check your files before dropping the stash. Use a commit if you need to share the work.

== Keep two branches open with a worktree <sec:worktree>

Think of two desks that share one filing cabinet. A worktree gives a branch its own folder while sharing the repository's history.

```terminal
git worktree add -b fix/login ../login-fix main
git worktree list
git worktree remove ../login-fix
```

Work inside `../login-fix`. Save any changes before removing the folder. Git normally checks out a branch in only one worktree at a time.

#pagebreak(weak: true)

== Bookmark a version with a tag <sec:tags>

A tag is a label stuck to a commit. A branch moves to the next commit as you save work, while a shared tag should keep pointing to the same version. Use an annotated tag for a release or a submission if the brief asks for one.

#utpfig([The branch has moved on to C. The submission tag still points to B.], label: <fig:tag-bookmark>)[
  #canvas({
    node((0, 0), [A], name: "a", ..gcommit)
    node((3.3, 0), [B], name: "b", ..gnew)
    node((6.6, 0), [C], name: "c", ..gcommit)
    connect("a", "b", ..gparent)
    connect("b", "c", ..gparent)
    glabel("b", [Tag `lab03-submitted`], "tag", below: true)
    glabel("c", [Branch `main`], "main")
  })
]

#utptable[
  #tabularx(
    columns: (54%, 1fr),
    zebra: true, header-fill: pale-gray, rules: ("mid",),
    header: ([Command], [Result]),
    [`git tag -a lab03-submitted -m "Lab 3"`], [Label the current commit.],
    [`git push origin lab03-submitted`], [Publish the tag to GitHub.],
    [`git show lab03-submitted`], [Inspect the tag and its commit.],
  )
]

A GitHub release adds notes and optional downloads to a tag. Leave a published tag in place and make a new one for a new version.

== Other tools to recognise

#utptable[
  #tabularx(
    columns: (48%, 1fr),
    zebra: true, header-fill: pale-gray, rules: ("mid",),
    header: ([Tool or command], [Purpose]),
    [`git config --global alias.st "status -sb"`], [Create a `git st` shortcut for short status.],
    [`git config --list --show-origin`], [Find which file supplied each setting.],
    [Pre-commit hook], [Run local checks before creating a commit.],
    [`git clone --recurse-submodules REPO_URL`], [Clone pinned dependencies too.],
    [`git clone --depth 1 REPO_URL`], [Clone the default branch with only its latest commit.],
    [`git clone --filter=blob:none REPO_URL`], [Clone commit history and fetch file contents as needed.],
  )
]
