#import "/.shared/typst/utp.typ": *
#unit("labs", "02-file-and-directory-utilities")

#labsection(2, label: <sec:lab02>)[Files, metadata, and reliable CLI utilities]

#labproject[Read file metadata, copy bytes safely, and report search status][
  #strong[Read first.] Chapter~#ref(<ch:files-cli>): contents vs. metadata, file descriptors, exit status.

  #strong[Goal.] Run three small utilities and verify them with standard Linux commands. Explain what each utility promises to the user and how it reports failure.

  #include "visuals/02-flow.typ"

  #labstep(outline: true)[Source code]

  #labsourcecard[`file_info.c`][Read metadata with `stat()`.][The program does not read the file’s contents; it reads information #emph[about] the file.]

  #strong[Start the file.] `file_info.c`, lines 1--32.

  #include "visuals/02-trace.typ"

  #strong[Trace the code.] Follow the early returns before reading the printed metadata. With no argument, the program shows usage; with a nonexistent path, stat fails; with a valid path, the populated struct is inspected. Inode numbers are machine-specific and should be compared within your own run. Test all three branches and record the exit status immediately after each command.

  #include "visuals/02-worked-case.typ"

  #numbered[#lstinput("/OPERATING SYSTEMS/all_experiments/Lab02/file_info.c", first: 1, last: 32, lang: "c")]

  #labsourcecard[`file_copy.c`][Copy bytes using POSIX file descriptors.][The outer loop reads chunks; the inner loop handles a write that may complete only part of a chunk.]

  #strong[Start the file.] `file_copy.c`, lines 1--31.

  #numbered[#lstinput("/OPERATING SYSTEMS/all_experiments/Lab02/file_copy.c", first: 1, last: 31, lang: "c")]

  #strong[Continue the same file.] `file_copy.c`, lines 32--63.

  #numbered[#lstinput("/OPERATING SYSTEMS/all_experiments/Lab02/file_copy.c", first: 32, last: 63, lang: "c")]

  #labsourcecard[`mini_grep.c`][Search a text file and return a useful exit status.][`0`=match, `1`=no match, `2`=usage/file error.]

  #strong[Start the file.] `mini_grep.c`, lines 1--30.

  #numbered[#lstinput("/OPERATING SYSTEMS/all_experiments/Lab02/mini_grep.c", first: 1, last: 30, lang: "c")]

  #strong[Continue the same file.] `mini_grep.c`, lines 31--39.

  #numbered[#lstinput("/OPERATING SYSTEMS/all_experiments/Lab02/mini_grep.c", first: 31, last: 39, lang: "c")]

  #labstep(outline: true)[Task 1 --- Build and inspect metadata]

  ```bash
  cd all_experiments/Lab02
  gcc -Wall -Wextra -std=c11 file_info.c -o file_info
  gcc -Wall -Wextra -std=c11 file_copy.c -o file_copy
  gcc -Wall -Wextra -std=c11 mini_grep.c -o mini_grep
  ./file_info sample.txt
  stat sample.txt
  ```

  Match at least three fields between the program and `stat`: size, inode, link count, or permissions.

  #labstep(outline: true)[Task 2 --- Verify the copy, not just the message]

  ```bash
  ./file_copy sample.txt copy.txt
  cmp sample.txt copy.txt
  echo $?
  ls -l sample.txt copy.txt
  ```

  #labnext[`cmp` returns status 0 for the original and copy, confirming identical bytes.]

  #labstep(outline: true)[Task 3 --- Treat exit status as part of the interface]

  ```bash
  ./mini_grep kernel sample.txt; echo "status=$?"
  ./mini_grep pineapple sample.txt; echo "status=$?"
  ./mini_grep kernel missing.txt; echo "status=$?"
  ```

  Create a three-row table with the command, visible output, exit status, and meaning. Verify that `mini_grep` returns 0 for a match, 1 for no match, and 2 for a missing file.

  #labstep(outline: true)[Task 4 --- Controlled edit in Vim]

  Open `mini_grep.c`. Change the match output from `FILE:LINE: text` to begin with #raw("MATCH "). Save, recompile, and confirm that the exit status rules did not change.

  #note[
    A professional CLI tool has two audiences: a person reads its output; another program can read its exit status.
  ]

  #include "visuals/02-file-and-directory-utilities-chapter.typ"

  #labstep[Explain and extend your result]

  Use a small scratch input with repeated and blank lines. Predict each pipeline stage, run it and compare the final counts with a manual tally.

]
