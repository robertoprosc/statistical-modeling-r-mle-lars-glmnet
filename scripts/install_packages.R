required_packages <- c(
  "ggplot2",
  "knitr",
  "readr",
  "tidyr",
  "stats4",
  "bbmle",
  "glmnet",
  "lars"
)

for (pkg in required_packages) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    install.packages(pkg, repos = "https://cloud.r-project.org")
  }
}

cat("All required packages are installed.\n")

