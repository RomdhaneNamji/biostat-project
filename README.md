# Body mass index, age and gender

Biostatistics, 2026/27 · Romdhane MRAD NAMJI

This project compares mean BMI between gender groups, examines linear associations with HbA1C and systolic blood pressure and explores how BMI varies with age. The analysis treats one row as one participant. The age question was added after examining the data.

## Reproduce the analysis

1. Open Biostatistics.Rproj in RStudio. Keep the project root as the working directory.
2. Copy your original course CSV to data/participants.csv without changing its headers. The course data are excluded from both archives.
3. Run these commands in the R console. The installation is only needed once.

    install.packages(c("ggplot2", "knitr", "rmarkdown"))
    source("run.R")

From a terminal, use `Rscript run.R`. The runner executes biostat_analysis.Rmd in order. It requires ggplot2 and knitr. For an optional HTML notebook use Knit in RStudio with rmarkdown installed. Run the runner before compiling the report. Tested with R 4.5.0, ggplot2 3.5.1 and knitr 1.50.

## Check the outputs

- figures/ contains the 13 original plots as PDF and PNG pairs. The file names follow the chunk labels. The jitter seed is fixed.
- results/ contains CSV tables, a local session record and a rendered Markdown notebook with individual observations. Keep that folder private.
- Expect 100 complete analysis rows, 93 participants with two valid arms, a BMI difference of 4.714 and an adjusted slope of 1.666 BMI units per decade.
- RQ1 through RQ4 cover five two-sided primary tests. The report uses a Bonferroni threshold of 0.01 and shows raw p-values with individual 95% confidence intervals. The age analysis is exploratory.

## Typeset the report

Run the following from the project root once the figures exist.

    cd report
    pdflatex -halt-on-error biostat_report.tex

For Overleaf import the LaTeX archive or upload report/ and figures/ together. Choose report/biostat_report.tex as the main document and pdfLaTeX as compiler. The report has a five-page layout. Its numerical tables and prose are a snapshot of the verified run. After changing code or input, compare the text against the CSV results before submission.

## Push to GitHub

Create a private empty repository at https://github.com/new named biostatistics-bmi. Leave the README, license and gitignore options unchecked. Use the RStudio Terminal tab at the project root. If this directory already has Git history, check git status and git remote -v before changing its configuration.

    git init -b main
    git add .gitignore README.md Biostatistics.Rproj biostat_analysis.Rmd run.R data/README.md report/biostat_report.tex
    git diff --cached --name-only

Only the seven named source files should appear. Then replace YOUR-USERNAME with your account name.

    git commit -m "Add BMI analysis and LaTeX report"
    git remote add origin https://github.com/YOUR-USERNAME/biostatistics-bmi.git
    git push -u origin main

Sign in with GitHub when prompted. If Git asks for your author identity, set your Git name and email before retrying the commit. For later changes use git status, git add on the edited sources, git commit and git push.

The .gitignore excludes raw records, plots, rendered reports, results and RStudio history. The LaTeX file includes your name and aggregate findings. Anyone reproducing the plots will need authorized access to the original course data. Give the lecturer the PDF and code directly via Moodle unless repository access is arranged separately.
