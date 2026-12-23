#' R standard package `stats4`. Qualify exported names with `stats4::`.
`stats4` <- new.env()

  #' Estimate parameters by the method of maximum likelihood.
  mle <- function(minuslogl, start, optim = stats::optim, method = if(!useLim) "BFGS" else "L-BFGS-B", fixed = list(), nobs, lower, upper, ...) NULL
