#import "/.shared/typst/utp.typ": *
#import "../figures/git-figures.typ": *
#unit("chapters", "07-undoing-changes")

= Undoing changes safely <ch:undo>

Think of a lab report in three states. You can edit a draft, replace a copy you saved for yourself, or send a correction to everyone who has the report. Git has a different undo command for each case.

== Choose the right undo <sec:undo-table>

Start with `git status`. Locate the mistake in your working folder, staging area, local commits or shared history (#figref(<fig:four-places>)).

#utptable[
  #tabularx(
    columns: (31%, 38%, 1fr),
    zebra: true, header-fill: pale-gray, rules: ("mid",),
    header: ([Task], [Command], [Result]),
    [Unstage a file], [`git restore --staged -- .env`], [Keeps your working copy],
    [Discard unstaged edits], [`git restore -- index.html`], [Restores the staged version],
    [Fix the latest private commit], [`git commit --amend`], [Replaces the commit],
    [Move a private branch back], [`git reset --soft HEAD~1`], [Keeps staging and edits],
    [Undo a shared commit], [`git revert 5e2d9a3`], [Adds a correction commit],
    [Find a lost commit], [`git reflog`], [Shows the previous tip],
  )
]

=== Restore a file or fix a commit <sec:restore>

`git restore -- index.html` copies the staged version into your working folder. To copy a particular saved version, use `git restore --source=9c1e2f4 -- index.html`. Replace the hash with one from `git log --oneline -- index.html`.

With `--amend`, Git replaces the latest commit. Use `git commit --amend -m "Add task form"` to change its message. To include a forgotten file, stage it, then run `git commit --amend --no-edit`.

#warning[
  Before discarding edits, check `git status` and `git diff`. If you might need those edits, save them with `git stash` (#chapref(<ch:power-tools>)). Use `git stash -u` to include untracked files.
]

#pagebreak(weak: true)

== Move a private branch back <sec:reset>

Each `git reset` mode below moves the current branch back one commit. The modes differ in what they do to the staging area and working files.

#utptable[
  #tabularx(
    columns: (41%, 28%, 1fr),
    zebra: true, header-fill: pale-gray, rules: ("mid",),
    header: ([Command], [Staging area], [Working files]),
    [`git reset --soft HEAD~1`], [Unchanged], [Unchanged],
    [`git reset --mixed HEAD~1`], [Matches the target commit], [Unchanged],
    [`git reset --hard HEAD~1`], [Matches the target commit], [Resets tracked files],
  )
]

Save unfinished edits before using `--hard`. It can discard working changes that the reflog cannot recover.

#utpfig([Reset moves `main` back from D to B. The reflog records the previous tip D.], label: <fig:reset>)[
  #canvas({
    node((1.95, 1.05), [Before reset], ..gtitle)
    node((8.75, 1.05), [After reset to B], ..gtitle)
    for (i, commit) in ("A", "B", "C", "D").enumerate() {
      node((i * 1.3, 0), commit, name: "before-" + commit, ..gcommit)
      let style = if i < 2 { gcommit } else { gdim }
      node((6.8 + i * 1.3, 0), commit, name: "after-" + commit, ..style)
    }
    for (first, second) in (("A", "B"), ("B", "C"), ("C", "D")) {
      connect("before-" + first, "before-" + second, ..gparent)
      connect("after-" + first, "after-" + second, ..(if first == "A" { gparent } else { gparentdim }))
    }
    glabel("before-D", [`main`], "before-tip", below: true)
    glabel("after-B", [`main`], "after-tip", below: true)
    glabel("after-D", [Reflog], "previous-tip", style: gremote, below: true)
  })
]

=== Recover a saved commit <sec:reflog>

Run `git reflog` and read from the newest entry. Find the hash before the reset, then run `git branch rescued 4c2a9e1` with that hash. This gives the lost commit a branch without moving `main`. The reflog lives on your computer and its entries expire.

=== Correct a shared commit <sec:revert>

Run `git revert 5e2d9a3` with the commit you want to reverse, then push the correction. If a revert conflicts, fix and stage the files before running `git revert --continue`. To cancel instead, run `git revert --abort`. To revert a merge, `git revert -m 1 HASH` uses its first parent as the mainline. Check the parent before choosing it.

=== Clean up untracked files <sec:clean>

Use `git clean -n` to preview and `git clean -f` to delete. For folders, preview with `git clean -nd` before `git clean -fd`. Files Git never saved cannot be recovered from history. The `-x` option includes ignored files such as `.env` or a virtual environment.
