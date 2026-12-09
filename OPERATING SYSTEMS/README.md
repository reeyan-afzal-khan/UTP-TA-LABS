# Operating Systems

Use C and Bash to observe Linux processes, compare scheduling policies, work with concurrency and memory, and explore file systems. Each practical is paired with a teaching chapter.

**Before you start.** Use a full course checkout and a Linux environment. Windows students use Ubuntu on WSL 2. macOS students can run the prepared Ubuntu container in Docker Desktop or use an Ubuntu virtual machine.

## 1. Set up the lab

| Platform | Run from the course directory |
| --- | --- |
| Windows PowerShell with Ubuntu on WSL 2 | `.\setup_lab\setup.bat` |
| macOS with Docker Desktop running | `sh setup_lab/setup.sh`, then `sh setup_lab/setup.sh --shell` |
| Linux, a Linux VM, or a WSL Ubuntu terminal | `sh setup_lab/setup.sh` |

The setup checks GCC, Bash, the Linux command-line tools, and representative process and thread programs. Add `--check` to verify an existing environment. See [platform prerequisites and options](setup_lab/README.md).

## 2. Run the first lab

Use the Ubuntu or Linux shell. From the course directory, build and run the first process example.

```sh
cd all_experiments/Lab01
gcc -Wall -Wextra -std=c11 fork_demo.c -o fork_demo
./fork_demo
```

Look for output from both the parent and child, followed by the parent's confirmation that the child exited with status `0`. Continue with the [Lab 1 walkthrough](labs/01-linux-processes-and-directories.typ). Each lab sheet gives its own compile and run commands. The threaded program in Lab 6 adds `-pthread`.

## 3. Find the remaining labs

Each lab sheet lists its prerequisites, links the runnable source to operation traces, and gives compile and run checks. Bash scripts and their input files are also in the matching source folders.

| Lab | Lab sheet | Read first | Source files |
| --- | --- | --- | --- |
| 1 | [Processes and the Linux namespace](labs/01-linux-processes-and-directories.typ) | Toolkit, What an OS does, Ch. 1 | [Lab01](all_experiments/Lab01) · `fork_demo.c`, `directory_list.c` |
| 2 | [Files, metadata, and reliable CLI utilities](labs/02-file-and-directory-utilities.typ) | Ch. 2 | [Lab02](all_experiments/Lab02) · `file_info.c`, `file_copy.c`, `mini_grep.c` |
| 3 | [Shell scripting for OS observation and automation](labs/03-shell-scripting.typ) | Ch. 3 | [Lab03](all_experiments/Lab03) · `system_report.sh`, `process_summary.sh`, `log_summary.sh` |
| 4 | [CPU scheduling: compare policies on one workload](labs/04-cpu-scheduling.typ) | Ch. 4 | [Lab04](all_experiments/Lab04) · `fcfs.c`, `sjf.c`, `priority.c`, `round_robin.c` |
| 5 | [Interprocess communication and synchronization](labs/05-synchronization-and-shared-memory.typ) | Ch. 5 | [Lab05](all_experiments/Lab05) · `pipe_demo.c`, `shm_writer.c`, `shm_reader.c`, `producer_consumer_sim.c` |
| 6 | [Threads, mutexes, and resource safety](labs/06-threads-and-deadlocks.typ) | Ch. 6 | [Lab06](all_experiments/Lab06) · `threads_demo.c`, `banker.c` |
| 7 | [Contiguous memory allocation and fragmentation](labs/07-memory-allocation.typ) | Ch. 7 | [Lab07](all_experiments/Lab07) · `first_fit.c`, `best_fit.c`, `worst_fit.c` |
| 8 | [Virtual memory and page replacement](labs/08-virtual-memory-and-page-replacement.typ) | Ch. 8 | [Lab08](all_experiments/Lab08) · `fifo.c`, `lru.c`, `lfu.c` |
| 9 | [File-system namespace, paths, and links](labs/09-directory-visualization.typ) | Ch. 9 | [Lab09](all_experiments/Lab09) · `make_demo_tree.sh`, `directory_walk.c` |
| 10 | [File records and indexed block allocation](labs/10-file-records-and-indexed-allocation.typ) | Ch. 10 | [Lab10](all_experiments/Lab10) · `text_records.c`, `binary_records.c`, `indexed_allocation.c` |

Finish with the [capstone and review](chapters/11-exam-map-and-capstone.typ).

### Course stages

| Stage | Chapters | Labs |
| --- | --- | --- |
| 1 Orientation and Tools | Linux toolkit, What an OS does |  |
| 2 Processes and the Command Line | 1–3 | 1, 2, 3 |
| 3 CPU, Concurrency, and Resource Management | 4–6 | 4, 5, 6 |
| 4 Memory Management | 7–8 | 7, 8 |
| 5 File Systems and Storage | 9–10 | 9, 10 |
| Revision map and capstone practice |  |  |

## If you get stuck

| What you see | What to do |
| --- | --- |
| PowerShell cannot find `gcc` | Open the Ubuntu terminal and run Linux lab commands there. |
| Native macOS `ps` rejects the lab's options | Enter the Ubuntu container with `sh setup_lab/setup.sh --shell` or use the Ubuntu VM. |
| The compiler cannot create the output file | Check that your course folder is writable. In WSL, use a working copy in your Linux home directory. |

The [setup guide](setup_lab/README.md#if-you-get-stuck) covers WSL and Docker errors.

## Keep reading

Read the [complete book](../.all-pdfs/operating-systems/OS-Book.pdf), the [course map](chapters/course-map.typ), and the [Vim quick reference](all_experiments/VIM-QUICK-REFERENCE.md). For GitHub hand-in, follow the [submission guide](../0.GIT-REPO-SUBMISSION/README.md).

### Course files

```text
OPERATING SYSTEMS/
  main.typ            book entry point
  chapters/           teaching chapters and course map
  labs/               lab sheets and figures
  all_experiments/    runnable lab files and sample inputs
  setup_lab/          platform setup and verification
```

### Build and preview the book

From the repository root, run the build command to write the local book to `.build/`. Run the publish command to generate the book, individual lab PDFs, and page manifest under `.all-pdfs/operating-systems/`. For VS Code preview and compiler setup, see the [Typst setup guide](../.typst-setup/README.md).

```sh
python .typst-setup/scripts/build.py OS
python .typst-setup/scripts/publish.py OS
```

[All courses](../README.md) · [Typst source](main.typ)
