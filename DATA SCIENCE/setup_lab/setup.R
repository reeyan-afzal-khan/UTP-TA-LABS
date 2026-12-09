chapter_packages <- c("ggplot2", "dplyr", "tidyr", "readr", "broom")

missing_packages <- function() {
  chapter_packages[!vapply(chapter_packages, requireNamespace, logical(1), quietly = TRUE)]
}

install_chapter_packages <- function(packages) {
  # Use the standard per-user R library so RStudio can also find the packages.
  libraries <- strsplit(Sys.getenv("R_LIBS_USER"), .Platform$path.sep, fixed = TRUE)[[1]]
  if (!length(libraries) || !nzchar(libraries[1])) {
    stop("Configure a writable R_LIBS_USER and retry.", call. = FALSE)
  }
  library_path <- path.expand(libraries[1])
  if (!dir.exists(library_path) && !dir.create(library_path, recursive = TRUE)) {
    stop("Could not create the R user library: ", library_path, call. = FALSE)
  }
  .libPaths(c(library_path, .libPaths()))
  install.packages(packages, lib = library_path, repos = "https://cloud.r-project.org")
}

run_lab <- function(script, plot_file = NULL) {
  grDevices::pdf(plot_file)
  on.exit(grDevices::dev.off())
  lab <- new.env()
  source(file.path("all_experiments", script), local = lab)
  invisible(lab)
}

main <- function(args) {
  cat(R.version.string, "\n")
  if (length(args) && args[1] == "--run") {
    if (length(args) != 2L || !grepl("^lab[0-9]{2}_[a-z_]+[.]R$", args[2]) ||
        !file.exists(file.path("all_experiments", args[2]))) {
      stop("Pass a lab script name from all_experiments/ to --run.", call. = FALSE)
    }
    output <- ".lab-output"
    if (!dir.exists(output) && !dir.create(output)) {
      stop("Could not create ", output, call. = FALSE)
    }
    plot_file <- file.path(output, paste0(tools::file_path_sans_ext(args[2]), ".pdf"))
    run_lab(args[2], plot_file)
    if (file.exists(plot_file)) cat("Plot output:", plot_file, "\n")
    return(invisible(NULL))
  }

  if (any(!args %in% c("--check", "--labs-only"))) {
    stop("Unknown argument. Run the setup launcher with --help.", call. = FALSE)
  }

  lab <- run_lab("lab01_workflow.R")
  if (nrow(lab$bike) != 731L || any(lab$bike$cnt != lab$bike$casual + lab$bike$registered)) {
    stop("Lab 1 data failed its row-count or count-total check.", call. = FALSE)
  }
  cat("Lab 1 check passed (731 daily records).\n")

  if (!("--labs-only" %in% args)) {
    missing <- missing_packages()
    if (length(missing) && !("--check" %in% args)) {
      install_chapter_packages(missing)
      missing <- missing_packages()
    }
    if (length(missing)) {
      stop("Chapter packages missing or unable to load: ", paste(missing, collapse = ", "),
           ". Rerun setup without --check to install them, or use --labs-only for the practicals.",
           call. = FALSE)
    }
    cat("All five chapter packages load successfully.\n")
  }
}

main(commandArgs(trailingOnly = TRUE))
