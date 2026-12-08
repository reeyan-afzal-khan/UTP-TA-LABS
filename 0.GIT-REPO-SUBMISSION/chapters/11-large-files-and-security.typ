#import "/.shared/typst/utp.typ": *
#import "../figures/git-figures.typ": gplace, gremoteplace, gforward, gnote
#unit("chapters", "11-large-files-and-security")

= Large files, notebooks and secrets <ch:repo-hygiene>

Pack your repository so a reviewer can open and reproduce your work. Include the instructions and the files the brief requires. Keep credentials and bulky, replaceable files outside the repository.

== Decide what belongs in the submission <sec:what-belongs>

#utptable[
  #tabularx(
    columns: (50%, 1fr),
    zebra: true, header-fill: pale-gray, rules: ("mid",),
    header: ([Commit], [Keep outside Git]),
    [Code, README and dependency lists], [Installed packages, virtual environments and caches],
    [Required reports, results and executed notebooks], [Regenerable outputs the brief does not require],
    [Small sample data you may share], [Private data and large files hosted elsewhere],
    [`.gitignore` and configuration templates], [Passwords, tokens, API keys and local `.env` files],
  )
]

Open your staged files before committing. For private data or material you cannot redistribute, follow your course's approved submission route.

== Store required large files with Git LFS <sec:lfs>

A Git LFS pointer works like a library catalogue card. The commit has the card, and separate LFS storage has the actual file. GitHub rejects files over 100 MiB in ordinary Git history. Use LFS only if your course accepts it and the repository has enough storage. #link("https://docs.github.com/en/repositories/working-with-files/managing-large-files/about-large-files-on-github")[GitHub file limits]

#utpfig([When you check out the commit, Git LFS downloads the file identified by its pointer.], label: <fig:lfs-pointer>)[
  #canvas({
    node((0, 0), [#strong[Git commit] \ Small pointer], name: "commit", ..gplace, min-width: 3.35)
    node((8.4, 0), [#strong[LFS storage] \ Full `model.pt` file], name: "storage", ..gremoteplace, min-width: 3.35)
    connect("commit", "storage", ..gforward)
    node((4.2, 0.38), [Identifies the exact file], ..gnote)
  })
]

#utptable[
  #tabularx(
    columns: (49%, 1fr),
    zebra: true, header-fill: pale-gray, rules: ("mid",),
    header: ([Command], [Purpose]),
    [`git lfs install`], [Enable the installed LFS extension.],
    [`git lfs track "models/*.pt"`], [Record which files LFS should track.],
    [`git add .gitattributes models/model.pt`], [Stage both the rule and the model.],
    [`git lfs ls-files`], [Check that LFS tracks the model.],
  )
]

Set the tracking rule before adding a large file, then commit and push as usual. If a push fails because an earlier commit contains a large file, a later deletion leaves that copy in history. Correct your unpublished history or ask the repository owner for help if the branch is shared. #secref(<sec:reset>)

== Keep notebooks reviewable <sec:notebooks>

A notebook is a lab record. It can hold code, results, plots and values displayed during a run. Before committing, read the outputs as a reviewer would and check for personal data or credentials. Keep the outputs if the brief asks for an executed notebook. For a project that asks for source only, clear outputs in your notebook editor and save.

== When a credential gets into Git <sec:leaked-secrets>

Treat an exposed credential like a copied door key. Replacing the lock comes first. Deleting the file from the latest version leaves any earlier copies in history.

#utpfig([Revoke the exposed credential before changing files or cleaning history.], label: <fig:credential-response>)[
  #canvas({
    node((0, 0), [#strong[Revoke access] \ At the issuing service], name: "revoke", ..gplace,
      min-width: 3.2, draw: red, fill: pale-red)
    node((4.65, 0), [#strong[Protect replacement] \ Keep it outside Git], name: "fix", ..gplace, min-width: 3.2)
    node((9.3, 0), [#strong[Review history] \ With the repository owner], name: "cleanup", ..gremoteplace, min-width: 3.2)
    connect("revoke", "fix", ..gforward)
    connect("fix", "cleanup", ..gforward)
  })
]

+ #strong[Revoke or rotate it now.] Invalidate a leaked token at the service that issued it. Change an exposed password.
+ #strong[Keep the replacement outside Git.] Read it from the environment and ignore your local `.env`. A committed `.env.example` can list variable names with dummy values.
+ #strong[Review the history with the owner.] A revoked credential generally does not require a shared-history rewrite. For sensitive material that still needs removal, follow GitHub's cleanup steps with the repository owner. Old clones, forks or pull requests can retain copies. #link("https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/removing-sensitive-data-from-a-repository")[GitHub cleanup guide]

== Sign a commit when the project asks <sec:signing>

A signature is a tamper-evident seal on a commit. GitHub can verify the seal using your public signing key. If your project requires signing, configure the key in Git and register the public key as a #strong[Signing Key] on GitHub. Then make a signed commit with `git commit -S -m "Add lab notes"`, push, and look for #strong[Verified]. #link("https://docs.github.com/en/authentication/managing-commit-signature-verification/telling-git-about-your-signing-key")[Signing setup]
