# Algorithms & Data Structures

Implement and compare data structures in C++17, from arrays and linked lists through trees, graphs, sorting, and hashing. The final project compares algorithms using tests and reproducible benchmarks.

**Before you start.** Open the full course checkout and use a terminal in the `ALGORITHMS & DATA STRUCTURES` directory. The examples build with GCC or Clang in C++17 mode.

## 1. Set up the lab

| Platform | Run from the course directory |
| --- | --- |
| Windows PowerShell | `.\setup_lab\setup.bat` |
| macOS or Linux | `sh setup_lab/setup.sh` |

The setup checks your compiler, prepares a `UTP-ADS` project with folders for Labs 1–11, and configures VS Code when available. Use `--check` to compile and run the test program without installing software or creating a workspace. See [platform requirements and options](setup_lab/README.md).

## 2. Run the first lab

From the course directory, compile the first lab's structured-record example. If setup just added the compiler to your Windows path, reopen your terminal first.

```sh
cd all_experiments/Lab01
g++ -std=c++17 -Wall -Wextra -pedantic student_records.cpp -o student_records
./student_records
```

Use `clang++` in place of `g++` on macOS. In Windows PowerShell run `.\student_records.exe` after compiling. The output shows the student records and their calculated statistics. Follow the [Lab 1 walkthrough](labs/01-foundations.typ) for the rest of the exercise.

To build inside the configured VS Code project, copy the program into the matching lab folder and open the project as a folder. With the C++ file active, press **Ctrl+Shift+B** or **Cmd+Shift+B** on macOS. To debug, set a breakpoint and press **F5**.

## 3. Find the remaining labs

Each lab reinforces the matching chapter. Its sheet includes complete, consecutive source listings, an execution route, captured results, and a practice task. The C++ files compile as separate programs. [Captured outputs](labs/outputs) and [program-page source](labs/programs) are available in the course.

| Lab | Lab sheet | Read first | Source files |
| --- | --- | --- | --- |
| 1 | [Programming foundations and structured records](labs/01-foundations.typ) | Ch. 1 | [Lab01](all_experiments/Lab01) · `student_records`, `union_review` |
| 2 | [Arrays, multidimensional storage, and matrices](labs/02-arrays.typ) | Ch. 2 | [Lab02](all_experiments/Lab02) · `matrix_multiply`, `matrix_operations` |
| 3 | [Singly and doubly linked lists](labs/03-linked-lists.typ) | Ch. 3 | [Lab03](all_experiments/Lab03) · `singly_linked_list`, `doubly_linked_list` |
| 4 | [Circular linked-list operations](labs/04-circular-list.typ) | Ch. 4 | [Lab04](all_experiments/Lab04) · `circular_linked_list`, `list_comparison` |
| 5 | [Stack ADT and expression processing](labs/05-stacks.typ) | Ch. 5 | [Lab05](all_experiments/Lab05) · `array_stack`, `linked_stack`, `infix_to_postfix` |
| 6 | [Linear, linked, circular, and priority queues](labs/06-queues.typ) | Ch. 6 | [Lab06](all_experiments/Lab06) · `linear_queue`, `linked_queue`, `circular_queue`, `priority_queue` |
| 7 | [Tree representation and traversal](labs/07-trees-i.typ) | Ch. 7 | [Lab07](all_experiments/Lab07) · `binary_tree` |
| 8 | [BSTs, heaps, and balancing structures](labs/08-trees-ii.typ) | Ch. 8 | [Lab08](all_experiments/Lab08) · `bst`, `heap` |
| 9 | [Graph representation, traversal, and spanning trees](labs/09-graphs.typ) | Ch. 9 | [Lab09](all_experiments/Lab09) · `graph_traversal`, `minimum_spanning_tree` |
| 10 | [Searching and sorting experiments](labs/10-searching-sorting.typ) | Ch. 10 | [Lab10](all_experiments/Lab10) · `quick_sort_descending`, `binary_search`, `merge_three_arrays`, `heap_sort` |
| 11 | [Hashing and collision resolution](labs/11-hashing.typ) | Ch. 11 | [Lab11](all_experiments/Lab11) · `hashing_collisions` |

Finish with the [capstone and review](chapters/12-final-project.typ).

The program comments explain the conventions used for the priority queue, simple paths and Kruskal's algorithm, and the quicksort pivot. Follow the instructor's order and minimum-degree rules for the Lab 8 B-tree exercises. On a different platform, the structure, union, and list examples may report different byte sizes.

### Course stages

| Stage | Chapters | Labs |
| --- | --- | --- |
| 1 Foundations | 1–2 | 1, 2 |
| 2 Linear Dynamic Structures | 3–6 | 3, 4, 5, 6 |
| 3 Trees and Hierarchies | 7–8 | 7, 8 |
| 4 Graphs and Traversal | 9 | 9 |
| 5 Core Algorithms and Fast Access | 10–11 | 10, 11 |
| 6 Course Project and Synthesis | 12 |  |

## If you get stuck

| What you see | What to do |
| --- | --- |
| The terminal cannot find `g++` | Reopen it after Windows setup. On macOS use `clang++` after installing the Command Line Tools. |
| VS Code has no build task | Open the configured `UTP-ADS` folder and activate a `.cpp` file, then press the build shortcut. |
| C++17 features fail to compile | Include `-std=c++17` and run the setup with `--check`. |

For package installation, path, and debugger fixes, see the [setup guide](setup_lab/README.md#if-you-get-stuck).

## Keep reading

Work through the [course map](chapters/course-map.typ) or read the [complete book](../.all-pdfs/algorithms-data-structures/ADS-Book.pdf). When the assignment asks for a GitHub submission, use the [Git and GitHub submission guide](../0.GIT-REPO-SUBMISSION/README.md).

### Course files

```text
ALGORITHMS & DATA STRUCTURES/
  main.typ            book entry point
  chapters/           teaching chapters and course map
  labs/               lab sheets and figures
  all_experiments/    runnable lab files and sample inputs
  setup_lab/          platform setup and verification
  labs/outputs/       captured C++ examples
  labs/programs/      sources for the program walkthroughs
```

### Build and preview the book

From the repository root, run the build command to write the local book to `.build/`. Run the publish command to generate the book, individual lab PDFs, and page manifest under `.all-pdfs/algorithms-data-structures/`. For VS Code preview and compiler setup, see the [Typst setup guide](../.typst-setup/README.md).

```sh
python .typst-setup/scripts/build.py ADS
python .typst-setup/scripts/publish.py ADS
```

[All courses](../README.md) · [Typst source](main.typ)
