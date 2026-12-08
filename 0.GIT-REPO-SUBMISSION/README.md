# Submit your assignment on GitHub

Git saves versions on your computer. GitHub shows the versions you push.

**Before you start:** Run `git --version` and check the assignment brief for the repository, branch, required files, reviewer access, and where to hand in the link. [Install Git](https://git-scm.com/downloads)

## 1. Get the assignment repository

| Starting point | What to do |
| --- | --- |
| GitHub Classroom invitation | Accept with your course account. Open the assigned repo. |
| Repository link | Open the repo and confirm access. |
| Create your own repo | Follow the brief’s name and visibility rules. Add a README for a fresh project. |

For a project with Git history, see **Publish a project you already have** in the [PDF book](../.all-pdfs/0-git-repo-submission/GIT-Book.pdf).

## 2. Clone it to your computer

![Git clone copies the GitHub repository to your computer and remembers its address as origin.](figures/01-clone.svg)

On GitHub, select **Code** and copy the **HTTPS** URL. Open a terminal in the folder that should hold your project. Use the copied URL and the folder name Git creates. [GitHub cloning instructions](https://docs.github.com/en/repositories/creating-and-managing-repositories/cloning-a-repository)

```sh
git clone https://github.com/USERNAME/ASSIGNMENT.git
cd ASSIGNMENT
git remote -v
git status
```

Check that `origin` is the assignment repository and that you're on the required branch. Run `git switch BRANCH` for a different existing branch. If the repository is empty and you need a different branch name, use `git switch -c BRANCH` before your first commit.

Sign in with your course account if Git opens a browser. If you use SSH, copy the **SSH** URL. [GitHub authentication setup](https://docs.github.com/en/get-started/git-basics/caching-your-github-credentials-in-git)

## 3. Stage, commit, and push your work

![Git add selects the file, git commit saves a snapshot locally, and git push sends the commit to GitHub.](figures/02-stage-commit-push.svg)

Save the lab files inside the clone. Replace `lab01/README.md` with your required path. Run `git add` for each file and review what is staged before running `git commit`.

```sh
git status
git add -- lab01/README.md
git diff --cached
git commit -m "Add lab 01 work"
git push
```

Press `q` to exit the diff viewer. Keep passwords, tokens, `.env` files, and private keys out of the staged changes. If the required branch has no upstream, run `git push -u origin main` with your branch name in place of `main`.

## 4. Verify and submit the link

![Match the commit ID on your computer to GitHub, open the required file, and submit the link requested in the assignment.](figures/03-verify-submit.svg)

1. Run `git log -1 --oneline`. Compare the short ID with the latest commit on the required GitHub branch. Open the submitted files.
2. Confirm your reviewer can open the repository, especially if it is private. [Inviting a collaborator](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/repository-access-and-collaboration/inviting-collaborators-to-a-personal-repository)
3. Hand in the link the brief asks for. Copy the repository home page for a **repository link**, or open the specific commit and copy its page address for a **commit link**.

## 5. Push a correction

![A second commit updates the repository while a link to the first commit still opens the earlier version.](figures/04-push-a-fix.svg)

Save your changes, then stage, review, commit, and push again. Refresh GitHub to check the new commit. If your original hand-in used a commit link, follow the brief's instructions for updating it.

## If you get stuck

| What you see | What to do |
| --- | --- |
| `not a git repository` | Open the cloned folder in your terminal. |
| `Repository not found` or `403` | Check `git remote -v`, your invitation, and your GitHub account. |
| `Author identity unknown` | Set your Git name and email below, then retry. |
| Unwanted file staged | Unstage it with `git restore --staged -- PATH`. |
| GitHub shows the old version | [Verify the branch and commit](#4-verify-and-submit-the-link). Push if `git status` says **ahead**. |
| Push rejected or branch protected | Check for new remote commits or a required pull request. |

Set your Git author details inside the clone, using your own name and email.

```sh
git config user.name "Your Name"
git config user.email "YOUR_EMAIL"
```

Before the repository's first commit, use `git rm --cached -- PATH` to unstage a file and keep your local copy. For a rejected push, see **Remotes, pull requests and teamwork** in the [PDF book](../.all-pdfs/0-git-repo-submission/GIT-Book.pdf).

## Keep reading

The [Git and GitHub PDF book](../.all-pdfs/0-git-repo-submission/GIT-Book.pdf) uses commit diagrams to explain branches, merges, and remote history in Stage 2. Stage 3 shows how to undo changes, rebase, find a regression, and manage unfinished work and large files.
