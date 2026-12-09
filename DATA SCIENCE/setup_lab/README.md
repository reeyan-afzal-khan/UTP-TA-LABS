# Set up the Data Science labs

The ten lab scripts need base R. The chapter examples also use `ggplot2`, `dplyr`, `tidyr`, `readr`, and `broom`.

## 1. Install R

| System | Where to install R |
| --- | --- |
| Windows | Run the [CRAN Windows installer](https://cran.r-project.org/bin/windows/base/). |
| macOS | Use the [CRAN macOS installer](https://cran.r-project.org/bin/macosx/) for your Mac's chip. |
| Linux | Follow the [CRAN Linux instructions](https://cran.r-project.org/bin/linux/) for your distribution. On Debian or Ubuntu, the distribution package is `r-base`. |

If you plan to work in an editor, install [RStudio Desktop](https://posit.co/download/rstudio-desktop/) after installing R.

## 2. Check the labs and install the chapter packages

Open a terminal in the `DATA SCIENCE` folder and run the launcher for your system.

```powershell
.\setup_lab\setup.bat
```

```sh
sh setup_lab/setup.sh
```

The launcher verifies the bundled Lab 1 script with base R and installs any missing chapter packages into your R user library using CRAN. Run it again to check the environment after changing R versions. The first package installation requires internet access.

| Option | What it does |
| --- | --- |
| `--check` | Runs Lab 1 in memory and checks that the five chapter packages load. |
| `--labs-only` | Checks Lab 1 using base R and skips the chapter packages. It can be combined with `--check`. |
| `--run lab01_workflow.R` | Runs a bundled lab script and saves its plots under `.lab-output/`. Use the filename from `all_experiments/`. |
| `--help` | Lists the launcher options. |

## 3. Verify Lab 1

Look for `Lab 1 check passed (731 daily records)` in the setup output. To review the lab's plot, rerun the launcher with `--run lab01_workflow.R` and open `.lab-output/lab01_workflow.pdf`. The [course guide](../README.md) lists the remaining scripts and lab sheets.

## If you get stuck

| What you see | What to do |
| --- | --- |
| `Rscript was not found` | Reopen the terminal after installing R. Windows also checks the R installation registered by the CRAN installer. Set `RSCRIPT` to the full executable path if your installation is elsewhere or you need to select a particular version. |
| A package fails to install on Linux | Check the error for missing system development libraries or build tools. Your institution may provide R and these packages through a managed environment. Run `--labs-only` to start the base-R labs in the meantime. |
| RStudio uses a different version of R | Run `R.home()` in RStudio to see which R installation it uses. Select the same installation when running the setup script. |

To select R explicitly in PowerShell:

```powershell
$env:RSCRIPT = 'C:\path\to\R\bin\Rscript.exe'
.\setup_lab\setup.bat --check --labs-only
```

To select R explicitly in a macOS or Linux shell:

```sh
RSCRIPT="/path/to/R/bin/Rscript" sh setup_lab/setup.sh --check --labs-only
```
