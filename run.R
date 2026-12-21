# Run from the RStudio project root. Knit every chunk, including all figures.
if (!file.exists("data/participants.csv")) stop("Copy the course CSV to data/participants.csv.")
dir.create("results", showWarnings = FALSE)
knitr::knit("biostat_analysis.Rmd", output = "results/analysis.md",
            envir = new.env(parent = globalenv()), quiet = TRUE)
message("See figures/ for the plots and results/ for the exported tables.")
# The rendered Markdown is one directory below the figure folder.
md <- readLines("results/analysis.md", warn = FALSE, encoding = "UTF-8")
md <- gsub('src="figures/', 'src="../figures/', md, fixed = TRUE)
writeLines(md, "results/analysis.md", useBytes = TRUE)
