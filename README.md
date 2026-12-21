# Body mass index, age and gender

Romdhane MRAD NAMJI · Biostatistics 2026/27

This repository reproduces the tables and figures in the submitted report. The analysis compares BMI by recorded gender and examines its association with HbA1C, systolic blood pressure and age.

## 1. Prepare the input

1. Download the repository using **Code → Download ZIP** and extract it, or clone it. Open `Biostatistics.Rproj` in RStudio.
2. In the course archive `project_samples_2026.zip`, locate the CSV corresponding to the student code on the Moodle submission. Use the same assigned sample to obtain the reported estimates.
3. Save a copy as `data/participants.csv` in the project directory. Keep the original headers, comma delimiter and row order. The labels on the scatterplots refer to the original row numbers.

The repository excludes participant data. The correct input has 100 rows and 15 columns, including separate left and right arm readings. The analysis handles missing values and prepares the blood pressure variable automatically.

## 2. Run the analysis

The analysis was tested with R 4.5.0, ggplot2 3.5.1 and knitr 1.50. Run this once in the RStudio **Console** to install any missing packages.

```r
needed <- c("ggplot2", "knitr")
missing_packages <- setdiff(needed, rownames(installed.packages()))
if (length(missing_packages)) install.packages(missing_packages)
```

From the project directory, run the following in a fresh R session.

```r
stopifnot(file.exists("data/participants.csv", "biostat_analysis.Rmd", "run.R"))
source("run.R")
```

Alternatively, run `Rscript --vanilla run.R` in a terminal from the directory containing `run.R`. Both routes execute the notebook in order. No manual data entry or LaTeX installation is needed for the statistical analysis.

## 3. Check the results

Open `results/analysis.md` for the step-by-step output. The original measurements appear in this local notebook, so keep it private. Exact software versions are recorded in `results/session.txt`.

| Report section | Output under `results/` | Expected result |
|---|---|---|
| Sample and Table 1 | `descriptive.csv`, `table1.csv` | 100 participants, median BMI 31.63 |
| Gender comparison | `gender_gap.csv` | Female minus male mean BMI 4.714, 95% CI 1.800 to 7.629 |
| Table 2 | `correlations.csv` | BMI with HbA1C, r = −0.0913. BMI with SBP, r = −0.0243 |
| Table 3 | `bmi_slopes.csv` | Adjusted BMI slopes −0.0236 for HbA1C and 0.0640 for SBP |
| Five primary tests | `primary_tests.csv` | Welch test raw p = 0.001804, Bonferroni p = 0.009019 |
| Exploratory age model | `age_models.csv` | Adjusted difference 1.666 BMI units per decade |

The report compares raw p-values with 0.01. Equivalently, compare the Bonferroni column with 0.05. The age analysis is separate.

The following optional R checks verify the main estimates and figure count. They finish silently if the results match.

```r
gap <- read.csv("results/gender_gap.csv")
age <- read.csv("results/age_models.csv")
stopifnot(
  gap$N[1] == 100,
  round(gap$Mean_difference[1], 3) == 4.714,
  round(age$slope[age$model == "Adjusted"], 3) == 1.666,
  length(list.files("figures", pattern = "[.]pdf$")) == 13,
  length(list.files("figures", pattern = "[.]png$")) == 13
)
```

## 4. Compile the five-page report (optional)

After the analysis finishes, the `figures/` directory contains vector PDFs for LaTeX and PNG copies for viewing. With pdfLaTeX installed, run these commands in the **Terminal** from the project directory.

```sh
cd report
pdflatex -halt-on-error biostat_report.tex
```

Open `report/biostat_report.pdf`. The LaTeX source contains the submitted text and numerical tables. Recompilation loads the regenerated figures. To verify the numerical entries, compare them with the CSV files listed above.

If the input check fails, run `getwd()` in R and confirm that the folder contains `run.R`. Check that the input is named `participants.csv` with a single extension. If LaTeX reports a missing graphic, run the analysis from the project root first.
