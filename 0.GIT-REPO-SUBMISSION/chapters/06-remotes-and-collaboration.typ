#import "/.shared/typst/utp.typ": *
#import "../figures/git-figures.typ": *
#unit("chapters", "06-remotes-and-collaboration")

= Remotes, pull requests and teamwork <ch:collaboration>

GitHub is the team's shared copy. Work on your own branch and use a #term[pull request] to show the team what you want to merge.

== Remotes and remote-tracking branches <sec:remotes>

A #term[remote] is a named address of another copy of the repository. `git clone` and `git remote add origin ...` (#chapref(<ch:repo-submission>)) both create one called `origin`:

```terminal
$ git remote -v
origin  git@github.com:USERNAME/todo-app.git (fetch)
origin  git@github.com:USERNAME/todo-app.git (push)
```

Think of `origin/main` as a bookmark for the last position your computer recorded for GitHub's `main`. Run `git fetch` to refresh that bookmark before comparing it with your own branch.

`git branch -vv` shows each local branch, the remote branch it tracks, and how far apart they are:

```terminal
$ git branch -vv
* feature/login 4c2a9e1 [origin/feature/login: ahead 1] Add login form
  main          7d3b2f0 [origin/main: behind 2] Add README
```

#emph[Ahead 1] means one commit here that GitHub has not received; #emph[behind 2] means two commits on GitHub (as of the last fetch) that you have not brought in. `git branch -a` lists remote-tracking branches too, and `git remote show origin` prints a full report.

== Fetch, pull and push <sec:fetch-pull-push>

#utptable[
  #set par(justify: false)
  #tabularx(
    columns: (42%, 1fr),
    zebra: true, header-fill: pale-gray, rules: ("mid",),
    header: ([Command], [Result]),
    [`git fetch`], [Download commits and refresh remote-tracking branches. Your files stay as they are.],
    [`git pull`], [Fetch, then integrate the upstream branch into your current branch.],
    [`git pull --ff-only`], [Fast-forward or stop if the histories diverged.],
    [`git pull --rebase`], [Fetch, then replay your local commits onto the upstream branch. See #chapref(<ch:rebase>).],
    [`git push`], [Upload commits and update the remote branch.],
    [`git push -u origin feature/x`], [Publish the branch and set its upstream for later pushes.],
    [`git push origin --delete feature/x`], [Delete the branch on GitHub.],
  )
]

Read the transfer line that every push and pull prints. `7d3b2f0..4c2a9e1  main -> main` means the branch moved from the first commit to the second; the name on the left of the arrow is the sender's branch, the one on the right the receiver's.

Two settings save typing and confusion. The first makes `git push` on a new branch create its upstream automatically (Git 2.37 or later); the second removes `origin/...` notes for branches that were deleted on GitHub:

```terminal
git config --global push.autoSetupRemote true
git config --global fetch.prune true
```

=== When GitHub refuses your push

```terminal
$ git push
To github.com:USERNAME/todo-app.git
 ! [rejected]        main -> main (fetch first)
error: failed to push some refs to 'github.com:USERNAME/todo-app.git'
hint: Updates were rejected because the remote contains work that you do not
hint: have locally. This is usually caused by another repository pushing to
hint: the same ref. ...
```

Your teammate pushed first. GitHub will not let your push throw their commits away, so bring their work in, then push again: `git pull`, resolve any conflict as in #secref(<sec:conflicts>), then `git push`.

#warning[
  `git push --force` would make the push succeed by #emph[deleting your teammate's commits from GitHub]. Never force-push to `main` or any branch someone else uses. #secref(<sec:force-with-lease>) shows the one safe form, for your own branches.
]

=== When `git pull` stops at #emph[divergent branches]

If both you and GitHub have new commits on the same branch, the histories have #term[diverged]. Recent versions of Git refuse to choose how to combine them for you:

```terminal
hint: You have divergent branches and need to specify how to reconcile them.
hint: You can do so by running one of the following commands sometime before
hint: your next pull:
hint:
hint:   git config pull.rebase false  # merge
hint:   git config pull.rebase true   # rebase
hint:   git config pull.ff only       # fast-forward only
...
fatal: Need to specify how to reconcile divergent branches.
```

#utpfig([After `git fetch`, `origin/main` points to GitHub's commit E. Your local `main` points to D. Both branches descend from C.], label: <fig:diverged>)[
  #canvas({
    node((1.95, 2.4), [GitHub], ..gtitle)
    for (i, l) in ("A", "B", "C").enumerate() { node((i * 1.3, 0), l, name: "g" + l, ..gcommit) }
    node((3.9, 0), [E], name: "gE", ..gnew)
    connect("gA", "gB", ..gparent)
    connect("gB", "gC", ..gparent)
    connect("gC", "gE", ..gparent)
    glabel("gE", [main], "gmain")

    connect((5.15, -1.28), (5.15, 2.57), draw: mix(navy, 17%), line-width: 0.5pt)
    node((9.32, 2.4), [Your computer after `git fetch`], ..gtitle)
    for (i, l) in ("A", "B", "C").enumerate() { node((6.3 + i * 1.3, 0), l, name: "l" + l, ..gcommit) }
    node((10.34, 0.65), [E], name: "lE", ..gnew)
    node((10.34, -0.65), [D], name: "lD", ..gnew)
    connect("lA", "lB", ..gparent)
    connect("lB", "lC", ..gparent)
    connect("lC", "lE", ..gparent)
    connect("lC", "lD", ..gparent)
    glabel("lE", [origin/main], "lom", style: gremote, d: 0.46)
    node(right-of("lD", 0.31), [main], name: "lmain", ..gbranch)
    connect("lmain", "lD", ..gptr)
    node(right-of("lmain", 0.34), [HEAD], name: "lhead", ..ghead)
    connect("lhead", "lmain", ..gptrhead)
  })
]

Set the behaviour once. While you are learning, merging is the easiest to understand, because nothing you committed changes; after #chapref(<ch:rebase>) you may prefer rebasing, which keeps the history in one straight line.

```terminal
git config --global pull.rebase false     # pull merges (recommended to start)
```

If a text editor opens asking for a merge message, save and close it to accept the default.

== Clone a repository and add a collaborator <sec:clone>

Your teammate gets their own complete copy, with every commit, using `git clone`:

```terminal
git clone git@github.com:USERNAME/todo-app.git
cd todo-app
```

Clone creates the folder, sets up `origin`, and checks out `main` already tracking `origin/main`, so their first push is just `git push`. To let them push at all, add them on GitHub: open the repository, choose #strong[Settings] #sym.arrow.r #strong[Collaborators], select #strong[Add people], and enter their username. They must accept the e-mailed invitation.

== The feature-branch workflow <sec:feature-workflow>

Teams that use GitHub almost always work like this. Nobody commits directly to `main`; each piece of work gets a branch and arrives through a pull request.

#tip[
  #listopts(leftmargin: 1.7em, itemsep: 0.35em, topsep: 0.3em)[
    + Start from an up-to-date `main`: `git switch main`, then `git pull`.
    + Create a branch for one piece of work: `git switch -c feature/dark-theme`.
    + Commit as you go, in small steps, with clear messages.
    + Push the branch: `git push -u origin feature/dark-theme`.
    + Open a pull request on GitHub from your branch into `main`.
    + Answer the review by committing on the same branch and pushing again; the pull request updates itself.
    + Once it is approved, merge it on GitHub and delete the branch there.
    + Back on your computer: `git switch main`, `git pull`, `git branch -d feature/dark-theme`.
  ]
]

== Pull requests <sec:pull-requests>

A pull request asks for one branch to be reviewed and then merged into another. Despite the name, it does not download anything to your computer; it is a page on GitHub where the change is discussed.

=== Open one

After your first push of a branch, Git prints a link (`remote: Create a pull request for 'feature/dark-theme' on GitHub by visiting: ...`), and the repository page shows a #strong[Compare & pull request] button. Either one opens the form:

- #strong[base] is the branch the work goes into (usually `main`); #strong[compare] is your branch.
- The #strong[title] says what the change does, like a commit subject.
- The #strong[description] says why, how you tested it, and what the reviewer should look at. Writing `Closes #12` links issue 12 and closes it when the pull request merges.
- Choose #strong[Create draft pull request] if the work is not ready for review yet but you want early comments.

=== Review one

Open the pull request's #strong[Files changed] tab. Removed lines are red and added lines green, as in `git diff`. Click the #strong[+] beside any line to comment on it; to propose an exact fix, use the #strong[suggestion] button, which the author can accept with one click. When you are done, choose #strong[Review changes] and one of #strong[Comment], #strong[Approve] or #strong[Request changes].

#note[
  Review what the change #emph[does], not only what it says. In the to-do app, a dark theme that changed only the background passed every check, yet the teal heading it never touched became unreadable on the dark page. A second pair of eyes catches what the author stopped seeing.
]

=== Merge one

GitHub offers three ways to merge, and a repository's owner can allow any of them:

#utptable[
  #set par(justify: false)
  #tabularx(
    columns: (24%, 1fr, 28%),
    zebra: true, header-fill: pale-gray, rules: ("mid",),
    styles: (navy-bold,),
    header: ([Button], [What lands on `main`], [Choose it when]),
    [Create a merge commit], [Original commits plus a merge commit.], [Preserve the branch join.],
    [Squash and merge], [One new commit with the combined changes.], [Bundle a feature.],
    [Rebase and merge], [The branch's commits replayed with new IDs.], [Keep a linear history.],
  )
]

#warning[
  After #emph[Squash and merge] or #emph[Rebase and merge], your local branch's commits are not ancestors of `main`, so `git branch -d feature/dark-theme` refuses with #emph[not fully merged]. Check on GitHub that the pull request shows #emph[Merged], then delete the local branch with `git branch -D feature/dark-theme`.
]

=== Keep a long-lived pull request up to date

If `main` moves while your pull request is open, GitHub may report conflicts or that the branch is out of date. Bring `main` into your branch and push:

```terminal
git switch feature/dark-theme
git fetch
git merge origin/main        # resolve any conflicts, then commit
git push
```

The #strong[Update branch] button on the pull request does the same merge on GitHub. #chapref(<ch:rebase>) shows the alternative, rebasing the branch onto `main`.

#note[
  #strong[The GitHub CLI.] The `gh` command does the same work from the terminal: `gh pr create --fill` opens a pull request using your commit messages, `gh pr checkout 7` downloads pull request 7 to review it locally, `gh pr view --web` opens it in the browser, and `gh pr merge` merges it. Install it from #link("https://cli.github.com")[cli.github.com] and sign in once with `gh auth login`.
]

== Contribute through a fork <sec:forks>

To contribute to a repository you cannot push to (an open-source project, or a lecturer's template), you #term[fork] it: GitHub makes a copy under your own account. You push to your fork and open a pull request from it to the original, which by convention is called `upstream`.

#utpfig([After making a fork, push your changes to `origin` and open a pull request to the original repository. Fetch new commits from `upstream`.], label: <fig:fork>)[
  #canvas({
    node((0, 1.65), [#strong[Original repository] \ #fsize("script")[remote `upstream`]], name: "up", ..gremoteplace)
    node((8.6, 1.65), [#strong[Your fork] \ #fsize("script")[remote `origin`]], name: "fork", ..gremoteplace)
    node((4.3, -1.0), [#strong[Your computer] \ #fsize("script")[local clone]], name: "pc", ..gplace)
    connect((1.53, 1.91), (7.07, 1.91), ..gforward)
    node((4.3, 2.26), [Fork once on GitHub], ..gnote)
    connect((7.07, 1.39), (1.53, 1.39), ..gback)
    node((4.3, 1.04), [Open a pull request], ..gnote)
    connect("up", "pc", ..gback, shorten-start: 2pt, shorten-end: 2pt)
    node((0.72, -0.27), gcmd[git fetch upstream], ..gcmdlabel)
    connect("pc", "fork", ..gforward, shorten-start: 2pt, shorten-end: 2pt)
    node((7.88, -0.27), gcmd[git push origin], ..gcmdlabel)
  })
]

```terminal
# once: clone your fork and name the original
git clone git@github.com:USERNAME/project.git
cd project
git remote add upstream git@github.com:ORIGINAL-OWNER/project.git

# whenever the original moves on
git fetch upstream
git switch main
git merge upstream/main
git push origin main
```

GitHub's #strong[Sync fork] button on your fork's page does the last four steps for `main`. Do your own work on branches, never on your fork's `main`, so that syncing is always a fast-forward.

== Protect `main` <sec:protect-main>

On a team repository, the owner can make the workflow a rule rather than a habit. Under the repository's #strong[Settings], #strong[Branches] (or #strong[Rules] #sym.arrow.r #strong[Rulesets]) add a rule for `main` that requires a pull request before merging, requires one or more approvals, and blocks force pushes. Direct pushes to `main` are then rejected, even from the owner, and every change is reviewed.

== Force-push safely <sec:force-with-lease>

Some commands in the next two chapters rewrite commits you have already pushed to #emph[your own] branch, for example tidying a pull request's commits before review. GitHub then rejects a normal push, because your branch and the remote one have diverged. Use:

```terminal
git push --force-with-lease
```

Plain `--force` overwrites the remote branch whatever it contains. `--force-with-lease` overwrites it only if it still points where your `origin/...` note says it does; if someone else pushed in the meantime, the push fails instead of deleting their work. Never force-push a branch other people build on, and never force-push `main`.
