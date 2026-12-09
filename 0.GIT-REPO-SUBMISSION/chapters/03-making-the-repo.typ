#import "/.shared/typst/utp.typ": *
#unit("chapters", "03-making-the-repo")

= Create and submit the course repository <ch:repo-submission>

#chapterguide[Your assignment brief and repository URL.][Push your lab and verify the link your reviewer will open.]

== Clone your assignment repository

#utpfigure[
  #image("../figures/01-clone.svg", width: 100%, alt: "Clone copies the assignment repository to your computer and sets origin to its GitHub address.")
]

On GitHub, select #strong[Code] and copy your HTTPS or SSH URL. If the brief requires a new repository, use its specified name and visibility and add a README.

```terminal
git clone https://github.com/USERNAME/ASSIGNMENT.git
cd ASSIGNMENT
git remote -v
git status
```

Use your own URL and folder name. Check that `origin` is your assignment repository and that `git status` shows the required branch.

== Stage, commit and push <sec:stage-and-push>

Save the lab files inside the clone. Stage the required paths and review the diff before committing. Press `q` to exit the diff viewer if needed.

```terminal
git status
git add -- lab01/README.md
git diff --cached
git commit -m "Add lab 01 work"
git push
```

Keep credentials and `.env` files out of the staged changes. If a new branch has no upstream, use `git push -u origin main` with your branch name.

#pagebreak(weak: true)

== Verify and submit the link

#utpfigure[
  #image("../figures/03-verify-submit.svg", width: 100%, alt: "On the required branch, compare your local commit ID with GitHub and open the submitted file before copying the requested link.")
]

Match the ID from `git log -1 --oneline` with GitHub. Check reviewer access and submit the link specified in the brief. For corrections, edit, stage, commit, and push again.

== Publish a project you already have

If the brief allows this route, create an empty GitHub repository without a starter README, `.gitignore` or license. Use #secref(<sec:gitignore>) to keep local environments and secrets out of Git.

=== A folder without Git history

```terminal
git init -b main
git add -- .gitignore lab01/README.md
git diff --cached
git commit -m "Add lab 01 work"
git remote add origin https://github.com/USERNAME/ASSIGNMENT.git
git push -u origin main
```

=== A repository with Git history

Keep the existing history. Use `git status` and `git remote -v` to check your branch and remote. Switch to the required branch, or create it with `git switch -c main` using your branch name. Stage and commit any new changes as in #secref(<sec:stage-and-push>).

Push to the assignment remote. If your existing `origin` points elsewhere, keep it and add a separate remote such as `submission`.

```terminal
git remote add submission https://github.com/USERNAME/ASSIGNMENT.git
git push -u submission main
```

Use an existing remote's name if it already points to the assignment repository. The `-u` option saves the push destination. Omit it if the branch should keep tracking its current remote.
