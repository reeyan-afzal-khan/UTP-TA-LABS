#import "/.shared/typst/utp.typ": *
#import "../figures/git-figures.typ": *
#unit("chapters", "04-how-git-saves-work")

= How Git saves your work <ch:saving-work>

#chapterguide[#chapref(<ch:repo-submission>): a repository on your computer, linked to GitHub, with one commit pushed.][name the four places your work lives; read `git status` and `git diff` and act on them; stage part of a change; read history with `git log` and `git show`; write commit messages a reviewer can use; keep secrets, environments and stray files out with `.gitignore`; stop line endings from spoiling your diffs; and submit later updates with confidence.]

Most people learn Git as a list of commands to copy. That works until something unexpected appears on the screen, and then there is nothing to reason with. This chapter gives you the picture instead: where your work sits at each moment, and which command moves it. Every later chapter, including the advanced ones, uses the same picture.

#heading(depth: 3, numbering: none)[The running example]

The chapters in this part follow one small project. You and a teammate run a club, and its plans are lost in a group chat, so the two of you build a to-do page that everyone can read. It starts as a single file, `index.html`, and grows a style sheet, a login page and a dark theme. To follow along, make a folder called `todo-app`, save these two lines in it as `index.html`, and turn it into a repository:

```html
<h1>To-Do</h1>
<ul id="tasks"></ul>
```

```terminal
cd todo-app
git init -b main
git status
```

You can run every command in this part inside `todo-app` without touching your course repository. Delete the folder whenever you like and start again.

== The four places your work lives <sec:four-places>

#utpfig([The upper arrows publish a change. The lower arrows show the source Git reads when it restores or fetches a version.], label: <fig:four-places>)[
  #canvas({
    let positions = (0, 4.0, 8.0, 12.2)
    node((4.0, 1.66), [On your computer], ..gtitle)
    node((12.2, 1.66), [On GitHub], ..gtitle)
    connect((-1.5, 1.28), (9.5, 1.28), draw: mix(muted, 55%))
    connect((10.7, 1.28), (13.7, 1.28), draw: mix(teal, 70%))

    for (x, title, name) in (
      (0, [Working folder], "work"),
      (4.0, [Staging area], "stage"),
      (8.0, [Local history], "local"),
      (12.2, [Remote repo], "remote"),
    ) {
      node((x, 0), [#strong[#title]], name: name, ..(if name == "remote" { gremoteplace } else { gplace }))
    }

    for (left, right, forward, back) in (
      (positions.at(0), positions.at(1), "git add", "git restore"),
      (positions.at(1), positions.at(2), "git commit", "git restore --staged"),
      (positions.at(2), positions.at(3), "git push", "git fetch"),
    ) {
      let mid = (left + right) / 2
      connect((left + 1.48, 0.21), (right - 1.48, 0.21), ..gforward)
      connect((right - 1.48, -0.21), (left + 1.48, -0.21), ..gback)
      node((mid, 0.92), gcmd(forward), ..gcmdlabel)
      node((mid, -0.94), gcmd(back), ..gcmdlabel)
    }
    node((10.1, -1.28), [Updates `origin/main`], ..gnote)
  })
]

#describe-nextline(31mm)[
  / Working folder: The ordinary files you open and edit. Git calls it the #term[working tree].
  / Staging area: A tray on which you pack the changes for your next snapshot. Git also calls it the #term[index].
  / Local repository: Every snapshot you have saved, kept in the hidden `.git` folder inside your project. Each snapshot is a #term[commit].
  / Remote: A copy of the repository somewhere else, usually GitHub. Its short name is #term[origin].
]

#note[
  A file can be different in each place at the same time. You may have edited `index.html` (working folder), staged only part of that edit (staging area), while the last commit still holds the old version (local repository) and GitHub holds an even older one. `git status` and `git diff` exist to tell you which differences exist and where.
]

== The everyday loop: status, add, commit <sec:everyday-loop>

=== Read `git status` first

`git status` changes nothing; it only looks. Run it before and after every other command until reading it becomes a habit. Suppose you have started a task form in `index.html` and written a new `style.css`:

```terminal
$ git status
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   index.html

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        style.css

no changes added to commit (use "git add" and/or "git commit -a")
```

#utptable[
  #tabularx(
    columns: (27%, 1fr, 31%),
    styles: (navy-bold,),
    zebra: true, header-fill: pale-gray, rules: ("mid",),
    header: ([Status output], [Meaning], [Next step]),
    [Changes to be committed], [Changes ready for the next commit], [Review, then commit],
    [Changes not staged \ for commit], [Unstaged edits to tracked files], [Review with `git diff`, then stage],
    [Untracked files], [Files outside Git tracking], [Stage lab files or ignore local files],
    [nothing to commit, \ working tree clean], [Files match your local commit], [Push if your branch is ahead],
  )
]

The grey lines in brackets are Git's own hints. They are usually the right next command.

=== Why there is a staging area

The task form is half finished, but the style sheet is done. If you saved everything now, the snapshot would contain a broken form, and you could never come back to a version where the styles were finished and the page still worked. The staging area lets you choose:

```terminal
git add style.css
git commit -m "Add styles"
git status
```

`style.css` is now in a commit; `index.html` is still listed as modified, untouched and waiting. When the form is finished, `git add .` stages every change in the current folder, and one more commit saves it.

#warning[
  `git add .` stages #emph[everything] Git can see, including files you forgot were there. Run `git status` first, and if anything unexpected appears (a `.env` file, a `.venv/` folder, a 200 MB dataset), stop and add it to `.gitignore` before staging.
]

=== Stage part of a file with `git add -p`

Sometimes one file holds two unrelated changes: a typo fix you want to commit now, and a feature that is not ready. `git add -p` (for #emph[patch]) walks through each changed block of lines, called a #term[hunk], and asks what to do with it:

```terminal
$ git add -p index.html
@@ -1,2 +1,2 @@
-<h1>To-Do</h1>
+<h1>Club To-Do</h1>
 <ul id="tasks"></ul>
(1/2) Stage this hunk [y,n,q,a,d,s,e,?]? y
```

Answer `y` to stage the hunk, `n` to skip it, `s` to split it into smaller hunks, `q` to stop, and `?` for the full list. Afterwards `git diff --staged` shows exactly what will be committed, and `git diff` shows what was left behind.

=== Commit, with or without `-m`

`git commit -m "message"` saves the tray as a commit with a one-line message. Without `-m`, Git opens a text editor for a longer message. If the default editor is unfamiliar, make it VS Code:

```terminal
git config --global core.editor "code --wait"
```

`git commit -am "message"` stages every #emph[tracked] file that changed and commits in one step. It skips untracked files, so a new file you created is silently left out. Use it only when `git status` shows no untracked files you care about.

== See exactly what changed: `git diff` <sec:diff>

`git status` names the files that differ; `git diff` shows the lines. Which two places it compares depends on how you call it.

#utptable[
  #tabularx(
    columns: (32%, 1fr),
    zebra: true, header-fill: pale-gray, rules: ("mid",),
    header: ([Command], [Shows]),
    [`git diff`], [Unstaged edits to tracked files],
    [`git diff --staged`], [Exactly what the next commit will save],
    [`git diff HEAD`], [Staged and unstaged changes since the current commit],
    [`git diff --stat`], [Unstaged changes by file and line count],
    [`git diff main feature/login`], [Differences between branch tips (#chapref(<ch:branches>))],
  )
]

`git diff --cached` is another spelling of `git diff --staged`. Stage a new file to see its contents in the diff.

Here is what you would see after adding the form, before staging it:

```terminal
$ git diff
diff --git a/index.html b/index.html
index 3b18e51..a8c2f04 100644
--- a/index.html
+++ b/index.html
@@ -1,2 +1,6 @@
 <h1>To-Do</h1>
 <ul id="tasks"></ul>
+<form id="new-task">
+  <input name="task" placeholder="New task">
+  <button>Add</button>
+</form>
```

Lines starting with `+` were added and lines starting with `-` were removed; lines starting with a space are unchanged context. The `@@ -1,2 +1,6 @@` header says the hunk covers two lines starting at line 1 in the old version and six lines starting at line 1 in the new one. Press `q` to leave a long diff.

== Read history: `git log` and `git show` <sec:log>

Every commit has an ID, a 40-character #term[hash] such as `9c1e2f4a7b...`, computed from its contents. Git usually prints the first seven characters, and any unique prefix works in a command. Your hashes will never match the ones in this book.

```terminal
$ git log --oneline
9c1e2f4 (HEAD -> main, origin/main) Add task form
5b7d0a1 Add styles
3741b16 Add task list
```

The newest commit is at the top. `(HEAD -> main, origin/main)` lists the labels that point at that commit; #chapref(<ch:branches>) explains each one. Useful variations:

#utptable[
  #tabularx(
    columns: (38%, 1fr),
    zebra: true, header-fill: pale-gray, rules: ("mid",),
    header: ([Command], [Shows]),
    [`git log -3`], [Three most recent commits],
    [`git log --stat`], [Changed files and line counts per commit],
    [`git log -p -- index.html`], [Commits and diffs for one file],
    [`git log --oneline --graph --all`], [Commit graph across all branches],
    [`git show`], [Current commit details and diff],
    [`git show 5b7d0a1`], [Details and diff for a specific commit],
    [`git show HEAD~1:index.html`], [File contents from the previous commit],
  )
]

`HEAD` means #emph[the commit you are on]. `HEAD~1` is its parent, the commit before it; `HEAD~2` is the one before that. You can use these names anywhere Git expects a commit.

== Write commit messages a reviewer can use <sec:messages>

Your lecturer, your teammate and you in three months will read `git log --oneline` to understand what happened. A message that says #emph[what changed and why] makes that possible; `update` and `stuff` do not.

#utptable[
  #tabularx(
    columns: (34%, 34%, 1fr),
    zebra: true, header-fill: pale-gray, rules: ("mid",),
    header: ([Instead of], [Write], [Why]),
    [`stuff`], [`Add task form`], [Names the feature],
    [`fixed bug`], [`Fix empty-list crash`], [Names the failure],
    [`final version 2`], [`Tune lab 3 learning rate`], [Names the setting and lab],
    [`changes`], [`Extract load_data()`], [Names the code change],
  )
]

The convention most projects follow is a short subject line (about 50 characters, written as an instruction: #emph[Add], #emph[Fix], #emph[Remove]), then a blank line, then a body explaining #emph[why], wrapped at about 72 characters. The subject should complete the sentence #emph[If applied, this commit will ...].

```text
Fix crash when task list is empty

The page called tasks[0] before checking the list length, so a new
user with no tasks saw a blank screen. Check the length first and
show "No tasks yet" instead.
```

Make each commit one logical change. Small commits are easier to review, to undo (#chapref(<ch:undo>)) and to search (#chapref(<ch:investigate>)).

== Keep files out: `.gitignore` in depth <sec:gitignore>

`.gitignore` is a text file in the project root listing files Git should not offer to track. Each line is a pattern:

#utptable[
  #tabularx(
    columns: (28%, 1fr),
    zebra: true, header-fill: pale-gray, rules: ("mid",),
    header: ([Pattern], [Effect]),
    [`.env`], [Ignore files or folders named `.env`],
    [`*.log`], [Ignore `.log` files at any depth],
    [`.venv/`], [Ignore `.venv` folders and their contents],
    [`/notes.txt`], [Ignore `notes.txt` at the root only],
    [`data/raw/`], [Ignore the `data/raw` folder],
    [`**/checkpoints/`], [Ignore `checkpoints` folders at any depth],
    [`!data/raw/README.md`], [Re-include this file as an exception],
    [`# comment`], [Add a note to the ignore file],
  )
]

Use `data/raw/*` before the exception above. It ignores the folder's contents while allowing Git to check each file against the exception.

A reasonable starting point for a Python or Jupyter course repository:

```text
# secrets and local settings
.env
*.key

# Python environments and caches
.venv/
venv/
__pycache__/
*.py[cod]

# Jupyter and editors
.ipynb_checkpoints/
.vscode/
.DS_Store
Thumbs.db

# large or generated files: keep them out unless your instructor asks for them
*.zip
*.pt
*.pth
*.h5
results/tmp/
```

GitHub keeps maintained templates for most languages at #link("https://github.com/github/gitignore")[github.com/github/gitignore]. Start from one and add your course's own folders.

=== When a file is ignored, or not

Two commands answer #emph[why is this file (not) showing up?]

```terminal
git check-ignore -v .venv/lib/site.py    # which .gitignore line ignores it
git status --ignored                     # list ignored files too
```

#warning[
  `.gitignore` only affects files Git is #emph[not already tracking]. If you committed `.env` before ignoring it, Git keeps tracking it. Stop tracking it while keeping your local copy with `git rm --cached .env`, then commit. The old commits still contain the file, so if it held a password or key, treat that secret as leaked: #chapref(<ch:repo-hygiene>) shows what to do.
]

Patterns that belong to #emph[you] rather than the project, such as your editor's files, can go in a global ignore file that applies to every repository on your computer:

```terminal
# macOS/Linux Terminal or Git Bash
git config --global core.excludesFile ~/.gitignore_global

# Windows PowerShell
git config --global core.excludesFile "$env:USERPROFILE\.gitignore_global"
```

== Line endings across Windows, macOS and Linux <sec:line-endings>

Windows ends each line of a text file with two invisible characters, carriage return and line feed (#term[CRLF]); macOS and Linux use only the line feed (#term[LF]). When a team mixes systems, a file can appear to change on every line although nobody edited it, and a shell script saved with CRLF fails on Linux with errors such as `$'\r': command not found`. You may also see this warning, which is harmless on its own:

```terminal
warning: in the working copy of 'index.html', LF will be replaced by CRLF the next time Git touches it
```

The fix that works for everyone, whatever their own settings, is a `.gitattributes` file in the project root, committed like any other file:

```text
# let Git normalise text files to LF inside the repository
* text=auto

# files that must keep one style on every system
*.sh   text eol=lf
*.bat  text eol=crlf

# never touch binary files
*.png  binary
*.jpg  binary
*.pdf  binary
```

If the repository already has files with mixed endings, normalise them once after adding `.gitattributes`:

```terminal
git add --renormalize .
git commit -m "Normalise line endings"
```

#note[
  Git for Windows asks about line endings during installation and by default sets `core.autocrlf` to `true`: files are checked out with CRLF and committed with LF. That setting is personal; `.gitattributes` travels with the repository and wins for everyone, which is why teams prefer it.
]

== Submit updates to your course repository <sec:submit-updates>

Save your correction, then stage, review, commit and push as in #chapref(<ch:repo-submission>).

#image("../figures/04-push-a-fix.svg", width: 100%, alt: "A new commit updates the repository link. A link to the first commit still opens the first snapshot.")

If `git status` says your branch is ahead of `origin/main`, you still have local commits to push. After pushing, check the required branch on GitHub and follow the brief's rules for updating a submitted link.
