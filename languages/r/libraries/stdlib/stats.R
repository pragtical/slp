#' Statistical models, probability distributions and summary statistics. Use `stats::lm` to name the package explicitly.
`stats` <- new.env()

  #' Fit a linear model. For example, `lm(y ~ x, data = measurements)` relates a response to one predictor.
  #' @returns lm
  lm <- function(formula, data, subset, weights, ...) NULL

  #' Compute a summary statistic. Set `na.rm = TRUE` to ignore missing observations.
  #' @returns numeric
  median <- function(x, na.rm = FALSE, ...) NULL

  #' Compute a summary statistic. Set `na.rm = TRUE` to ignore missing observations.
  #' @returns numeric
  sd <- function(x, na.rm = FALSE) NULL

  #' Draw normally distributed samples. Set a seed before sampling for repeatable results.
  #' @returns numeric
  rnorm <- function(n, mean = 0, sd = 1) NULL
