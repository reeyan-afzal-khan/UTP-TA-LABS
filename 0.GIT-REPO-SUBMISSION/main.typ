// 0.Git-Repo-Submission: book settings and stages in reading order.
#import "/.shared/typst/utp.typ": *
#show: book.with(
  title: [Git and GitHub Setup],
  running-head: [Git and GitHub Setup],
  outline: [Set up Git, submit your lab on GitHub, and use diagrams to read and change Git history.],
)

#cover()
#contents()
#include "chapters/course-map.typ"
#show: mainmatter

// Keep command names within diagrams and captions in the book's text face.
#show figure.where(kind: "utpfig"): figure => {
  show raw.where(block: false): code => text(font: "Source Sans 3", code.text)
  figure
}

#part([Set Up and Submit], body: [
  Git keeps snapshots of your work on your computer. GitHub is where your instructor can see the snapshots you push.

  #utpfigure[
    #image("figures/02-stage-commit-push.svg", width: 100%, alt: "Git add selects work from your folder, git commit records it locally, and git push sends the commit to GitHub.")
  ]

  #listopts(leftmargin: 1.65em, itemsep: 0.4em, topsep: 0.35em)[
    + Run `git --version`. If Git is missing, start with #chapref(<ch:git-ssh-setup>).
    + Check your assignment brief for the repository, branch, files, and reviewer access it requires.
    + Follow #chapref(<ch:repo-submission>) to get the repository, push your lab and hand in the requested link.
  ]
])
#include "chapters/02-installing-git-and-ssh.typ"
#include "chapters/03-making-the-repo.typ"

#part[How Git Works]
#include "chapters/04-how-git-saves-work.typ"
#include "chapters/05-branches-and-merging.typ"
#include "chapters/06-remotes-and-collaboration.typ"

#part[Advanced Git]
#include "chapters/07-undoing-changes.typ"
#include "chapters/08-rebase-and-history.typ"
#include "chapters/09-investigating-history.typ"
#include "chapters/10-power-tools.typ"
#include "chapters/11-large-files-and-security.typ"
