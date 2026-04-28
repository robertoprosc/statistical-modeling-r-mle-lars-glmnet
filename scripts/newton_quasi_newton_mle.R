#!/usr/bin/env Rscript

suppressPackageStartupMessages({
  library(stats)
  library(ggplot2)
  library(knitr)
  library(readr)
  library(bbmle)
})

# Negative log-likelihood for Gaussian distribution
nll_gaussian <- function(par, x) {
  m <- par[1]
  s <- par[2]
  n <- length(x)
  ll <- -(n / 2) * log(2 * pi * s^2) + (-1 / (2 * s^2)) * sum((x - m)^2)
  -ll
}

run_synthetic_example <- function() {
  cat("\n--- Synthetic Example ---\n")
  x <- rnorm(1000)
  x <- x / sd(x) * 6
  x <- x - mean(x) + 8

  print(summary(x))
  cat("Real parameters:\n")
  print(c(mean = mean(x), sd = sd(x)))

  optim_fit <- optim(par = c(0.5, 0.5), fn = nll_gaussian, x = x)
  cat("\noptim() results:\n")
  print(optim_fit$par)
  print(kable(cbind(
    real = c(mean = mean(x), sd = sd(x)),
    optimized = optim_fit$par
  ), digits = 3))

  nll_mle2 <- function(m, s) {
    -sum(dnorm(x, m, s, log = TRUE))
  }
  mle2_fit <- mle2(nll_mle2, start = list(m = 0.5, s = 0.5), method = "L-BFGS-B")
  cat("\nmle2() summary:\n")
  print(summary(mle2_fit))
}

run_train_tickets_example <- function(train_tickets_path = "data/raw/train_tickets.csv") {
  cat("\n--- Train Tickets Example ---\n")
  if (!file.exists(train_tickets_path)) {
    stop(sprintf("Dataset not found at '%s'", train_tickets_path))
  }

  ticket <- read_csv(train_tickets_path, show_col_types = FALSE)
  if (!"Count" %in% names(ticket)) {
    stop("Column 'Count' not found in train tickets dataset.")
  }

  z <- ticket$Count
  print(summary(z))

  fit <- optim(c(120, 135), nll_gaussian, x = z, method = "BFGS", hessian = TRUE)
  cat("\noptim() fitted parameters:\n")
  print(fit$par)

  standard_error <- sqrt(diag(solve(fit$hessian)))
  cat("\nAsymptotic standard error:\n")
  print(standard_error)

  print(kable(cbind(
    real = c(mean = mean(z), sd = sd(z)),
    optimized = fit$par
  ), digits = 3))

  xpts <- seq(min(z, na.rm = TRUE), max(z, na.rm = TRUE), length.out = 2000)
  dens <- data.frame(xpts = xpts, ypts = dnorm(xpts, fit$par[1], fit$par[2]))
  p <- ggplot(data.frame(z = z), aes(x = z)) +
    geom_density(col = "red") +
    geom_line(aes(x = xpts, y = ypts), data = dens, col = "steelblue", linetype = 2) +
    labs(title = "Observed Density vs Gaussian MLE Fit")
  print(p)
}

main <- function() {
  run_synthetic_example()
  run_train_tickets_example()
}

main()

