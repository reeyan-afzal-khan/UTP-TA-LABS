# Add a course

1. Create a top-level course folder with `chapters/`, `labs/`, `setup_lab/`, and a README. Follow the existing course guide headings for setup, the first lab, the remaining labs, troubleshooting, and further reading. Link to source files and the full book so the guide works from a fresh checkout.
2. Copy `.shared/templates/course/main.typ` to its `main.typ`; set the title, summary and lab count.
3. Create the chapter and lab files, importing `/.shared/typst/utp.typ`. Add `#unit("chapters", "file-stem")` or `#unit("labs", "file-stem")` before the opening heading/banner.
4. Add the includes to `main.typ` in teaching order. Include the toolkit under the first `part` and use `lab-start` for the opening stage. Keep lab code and data in the course folder. Put reusable setup code in `.shared/setup_lab/` and keep course-specific prerequisites in `<COURSE>/setup_lab/`.
5. Register the course code and publication slug in `.typst-setup/config/courses.json`, and add it to the VS Code task selector.
6. If a lab covers non-adjacent chapters, list their labels in `.typst-setup/config/lab-coverage.json` using `COURSE/lab-file-stem` as the key.
7. Build with step 03, review the preview and PDF, then publish with step 05. Add links to the root README.

The repository root must be the compilation root. All courses share the same `cover.typ`, palette, fonts and reusable components.

Set the cover title and summary in the `#show: book.with(...)` options in `main.typ`. The shared layout is exported by `/.shared/typst/utp.typ`.

For lab setup, provide `setup_lab/setup.bat` for Windows and `setup_lab/setup.sh` for macOS/Linux. Include `--check` to verify the environment without installing software, and `--help` for usage. The setup guide should name any classroom image, guest OS or third-party prerequisite and tell students how to confirm the first lab is ready.
