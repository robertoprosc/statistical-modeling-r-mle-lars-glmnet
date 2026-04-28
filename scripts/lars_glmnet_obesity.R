#!/usr/bin/env Rscript

suppressPackageStartupMessages({
  library(glmnet)
  library(lars)
  library(readr)
})

load_obesity_dataset <- function(path = "data/raw/ObesityDataSet_raw_and_data_sinthetic.csv") {
  if (!file.exists(path)) {
    stop(
      paste0(
        "Dataset not found at '", path, "'.\n",
        "Download it from UCI and place it in data/raw/."
      )
    )
  }
  na.omit(read_csv(path, show_col_types = FALSE))
}

run_lars_examples <- function(df) {
  if (!"Weight" %in% names(df)) {
    stop("Column 'Weight' not found in obesity dataset.")
  }

  x <- model.matrix(Weight ~ ., df)[, -1]
  y <- model.frame(Weight ~ ., df)[, 1]

  cat("\n--- LARS / LASSO / Forward Stagewise ---\n")
  lar_fit <- lars(x, y, type = "lar", trace = TRUE)
  lasso_fit <- lars(x, y, type = "lasso", trace = TRUE)
  fs_fit <- lars(x, y, type = "forward.stagewise", trace = TRUE)

  cat("\nSummary LAR:\n")
  print(summary.lars(lar_fit))
  cat("\nSummary LASSO:\n")
  print(summary.lars(lasso_fit))
  cat("\nSummary Forward Stagewise:\n")
  print(summary.lars(fs_fit))

  # Plots
  plot.lars(lar_fit)
  plot.lars(lasso_fit)
  plot.lars(fs_fit)

  cv.lars(
    x, y,
    K = 10,
    trace = FALSE,
    plot.it = TRUE,
    se = TRUE,
    type = c("lasso", "lar", "forward.stagewise", "stepwise"),
    mode = c("fraction", "step")
  )
}

run_glmnet_examples <- function(df) {
  x <- model.matrix(Weight ~ ., df)[, -1]
  y <- model.frame(Weight ~ ., df)[, 1]

  cat("\n--- GLMNET ---\n")
  fit <- glmnet(x = x, y = y)
  print(coef(fit, s = 0.1))
  plot(fit)

  set.seed(29)
  cvfit <- cv.glmnet(x = x, y = y)
  cat("\nBest lambda (lambda.min):\n")
  print(cvfit$lambda.min)
  print(coef(cvfit, s = "lambda.min"))
  plot(cvfit)
}

main <- function() {
  df <- load_obesity_dataset()
  run_lars_examples(df)
  run_glmnet_examples(df)
}

main()

