#' R standard package `stats`. Qualify exported names with `stats::`.
`stats` <- new.env()

  #' These are the basic computing engines called by lm used to fit linear models. These should usually not be used directly unless by experienced users. .lm.fit() is a bare-bones wrapper to the innermost QR-based C code, on which glm.fit and lsfit are also based, for even more experienced users.
  .lm.fit <- function(x, y, tol = 1e-7) NULL

  #' Fits a cubic smoothing spline to the supplied data.
  .nknots.smspl <- function(n) NULL

  #' Notably for calendar related time series objects, format and print methods showing years, months and or quarters respectively.
  .preformat.ts <- function(x, calendar, ...) NULL

  #' Returns the variance-covariance matrix of the main parameters of a fitted model object. The “main” parameters of model correspond to those returned by coef, and typically do not contain a nuisance scale parameter (sigma).
  .vcov.aliased <- function(aliased, vc, complete = TRUE) NULL

  #' The function acf computes (and by default plots) estimates of the autocovariance or autocorrelation function. Function pacf is the function used for the partial autocorrelations. Function ccf computes the cross-correlation or cross-covariance of two univariate series.
  acf <- function(x, lag.max = NULL, type = c("correlation", "covariance", "partial"), plot = TRUE, na.action = na.fail, demean = TRUE, ...) NULL

  #' Compute an AR process exactly fitting an autocorrelation function.
  acf2AR <- function(acf) NULL

  #' add.scope and drop.scope compute those terms that can be individually added to or dropped from a model while respecting the hierarchy of terms.
  add.scope <- function(terms1, terms2) NULL

  #' Compute all the single terms in the scope argument that can be added to or dropped from the model, fit those models and compute a table of the changes in fit.
  add1 <- function(object, scope, ...) NULL

  #' Compute all the single terms in the scope argument that can be added to or dropped from the model, fit those models and compute a table of the changes in fit.
  add1 <- function(object, scope, scale = 0, test = c("none", "Chisq"), k = 2, trace = FALSE, ...) NULL

  #' Compute all the single terms in the scope argument that can be added to or dropped from the model, fit those models and compute a table of the changes in fit.
  add1 <- function(object, scope, scale = 0, test = c("none", "Chisq", "F"), x = NULL, k = 2, ...) NULL

  #' Compute all the single terms in the scope argument that can be added to or dropped from the model, fit those models and compute a table of the changes in fit.
  add1 <- function(object, scope, scale = 0, test = c("none", "Rao", "LRT", "Chisq", "F"), x = NULL, k = 2, ...) NULL

  #' For a given table one can specify which of the classifying factors to expand by one or more levels to hold margins to be calculated. One may for example form sums and means over the first dimension and medians over the second. The resulting table will then have two extra levels for the first dimension and one extra level for the second. The default is to sum over all margins in the table. Other possibilities may give results that depend on the order in which the margins are computed. This is flagged in the printed output from the function.
  addmargins <- function(A, margin = seq_along(dim(A)), FUN = sum, quiet = FALSE) NULL

  #' Splits the data into subsets, computes summary statistics for each, and returns the result in a convenient form.
  aggregate <- function(x, ...) NULL

  #' Splits the data into subsets, computes summary statistics for each, and returns the result in a convenient form.
  aggregate <- function(x, by, FUN, ..., simplify = TRUE, drop = TRUE) NULL

  #' Splits the data into subsets, computes summary statistics for each, and returns the result in a convenient form.
  aggregate <- function(x, data, FUN, ..., subset, na.action = na.omit) NULL

  #' Splits the data into subsets, computes summary statistics for each, and returns the result in a convenient form.
  aggregate <- function(x, nfrequency = 1, FUN = sum, ndeltat = 1, ts.eps = getOption("ts.eps"), ...) NULL

  #' Generic function calculating Akaike's ‘An Information Criterion’ for one or several fitted model objects for which a log-likelihood value can be obtained, according to the formula -2 \mbox{log-likelihood} + k n_{par}, where n_{par} represents the number of parameters in the fitted model, and k = 2 for the usual AIC, or k = \log(n) (n being the number of observations) for the so-called BIC or SBC (Schwarz's Bayesian criterion).
  AIC <- function(object, ..., k = 2) NULL

  #' Find aliases (linearly dependent terms) in a linear model specified by a formula.
  alias <- function(object, ...) NULL

  #' Find aliases (linearly dependent terms) in a linear model specified by a formula.
  alias <- function(object, data, ...) NULL

  #' Find aliases (linearly dependent terms) in a linear model specified by a formula.
  alias <- function(object, complete = TRUE, partial = FALSE, partial.pattern = FALSE, ...) NULL

  #' Compute analysis of variance (or deviance) tables for one or more fitted model objects.
  anova <- function(object, ...) NULL

  #' Performs the Ansari-Bradley two-sample test for a difference in scale parameters.
  ansari.test <- function(x, ...) NULL

  #' Performs the Ansari-Bradley two-sample test for a difference in scale parameters.
  ansari.test <- function(x, y, alternative = c("two.sided", "less", "greater"), exact = NULL, conf.int = FALSE, conf.level = 0.95, ...) NULL

  #' Performs the Ansari-Bradley two-sample test for a difference in scale parameters.
  ansari.test <- function(formula, data, subset, na.action, ...) NULL

  #' Fit an analysis of variance model by a call to lm (for each stratum if an Error(.) is used).
  aov <- function(formula, data = NULL, projections = FALSE, qr = TRUE, contrasts = NULL, ...) NULL

  #' Return a list of points which linearly interpolate given data points, or a function performing the linear (or constant) interpolation.
  approxfun <- function(x, y = NULL, method = "linear", yleft, yright, rule = 1, f = 0, ties = mean, na.rm = TRUE) NULL

  #' Fit an autoregressive time series model to the data, by default selecting the complexity by AIC.
  ar <- function(x, aic = TRUE, order.max = NULL, method = c("yule-walker", "burg", "ols", "mle", "yw"), na.action, series, ...) NULL

  #' Fit an autoregressive time series model to the data, by default selecting the complexity by AIC.
  ar.burg <- function(x, ...) NULL

  #' Fit an autoregressive time series model to the data, by default selecting the complexity by AIC.
  ar.burg <- function(x, aic = TRUE, order.max = NULL, na.action = na.fail, demean = TRUE, series, var.method = 1, ...) NULL

  #' Fit an autoregressive time series model to the data, by default selecting the complexity by AIC.
  ar.mle <- function(x, aic = TRUE, order.max = NULL, na.action = na.fail, demean = TRUE, series, ...) NULL

  #' Fit an autoregressive time series model to the data by ordinary least squares, by default selecting the complexity by AIC.
  ar.ols <- function(x, aic = TRUE, order.max = NULL, na.action = na.fail, demean = TRUE, intercept = demean, series, ...) NULL

  #' Fit an autoregressive time series model to the data, by default selecting the complexity by AIC.
  ar.yw <- function(x, ...) NULL

  #' Fit an autoregressive time series model to the data, by default selecting the complexity by AIC.
  ar.yw <- function(x, aic = TRUE, order.max = NULL, na.action = na.fail, demean = TRUE, series, ...) NULL

  #' Fit an autoregressive time series model to the data, by default selecting the complexity by AIC.
  ar.yw <- function(x, aic = TRUE, order.max = NULL, na.action = na.fail, demean = TRUE, series, var.method = 1, ...) NULL

  #' Fit an ARIMA model to a univariate time series.
  arima <- function(x, order = c(0L, 0L, 0L), seasonal = list(order = c(0L, 0L, 0L), period = NA), xreg = NULL, include.mean = TRUE, transform.pars = TRUE, fixed = NULL, init = NULL, method = c("CSS-ML", "ML", "CSS"), n.cond, SSinit = c("Gardner1980", "Rossignol2011"), optim.method = "BFGS", optim.control = list(), kappa = 1e6) NULL

  #' Simulate from an ARIMA model.
  arima.sim <- function(model, n, rand.gen = rnorm, innov = rand.gen(n, ...), n.start = NA, start.innov = rand.gen(n.start, ...), ...) NULL

  #' Fit an ARIMA model to a univariate time series, and forecast from the fitted model.
  arima0 <- function(x, order = c(0, 0, 0), seasonal = list(order = c(0, 0, 0), period = NA), xreg = NULL, include.mean = TRUE, delta = 0.01, transform.pars = TRUE, fixed = NULL, init = NULL, method = c("ML", "CSS"), n.cond, optim.control = list()) NULL

  #' Compute the theoretical autocorrelation function or partial autocorrelation function for an ARMA process.
  ARMAacf <- function(ar = numeric(), ma = numeric(), lag.max = r, pacf = FALSE) NULL

  #' Convert ARMA process to infinite MA process.
  ARMAtoMA <- function(ar = numeric(), ma = numeric(), lag.max) NULL

  #' Class "dendrogram" provides general functions for handling tree-like structures. It is intended as a replacement for similar functions in hierarchical clustering and classification/regression trees, such that all of these can use the same engine for plotting or cutting trees.
  as.dendrogram <- function(object, ...) NULL

  #' Class "dendrogram" provides general functions for handling tree-like structures. It is intended as a replacement for similar functions in hierarchical clustering and classification/regression trees, such that all of these can use the same engine for plotting or cutting trees.
  as.dendrogram <- function(object, hang = -1, check = TRUE, ...) NULL

  #' This function computes and returns the distance matrix computed by using the specified distance measure to compute the distances between the rows of a data matrix.
  as.dist <- function(m, diag = FALSE, upper = FALSE) NULL

  #' The generic function formula and its specific methods provide a way of extracting formulae which have been included in other objects.
  as.formula <- function(object, env = parent.frame()) NULL

  #' Converts objects from other hierarchical clustering functions to class "hclust".
  as.hclust <- function(x, ...) NULL

  #' Given the vectors (x_1, \ldots, x_n) and (y_0,y_1,\ldots, y_n) (one value more!), stepfun(x, y, ...) returns an interpolating ‘step’ function, say fn. I.e., fn(t) = c_i (constant) for t \in (x_i, x_{i+1}) and at the abscissa values, if (by default) right = FALSE, fn(x_i) = y_i and for right = TRUE, fn(x_i) = y_{i-1}, for i=1,\ldots,n.
  as.stepfun <- function(x, ...) NULL

  #' The function ts is used to create time-series objects.
  as.ts <- function(x, ...) NULL

  #' Names, calls, expressions (first element), numeric values, and character strings are converted to one-sided formulae associated with the global environment. If the input is a formula, it must be one-sided, in which case it is returned unaltered.
  asOneSidedFormula <- function(object) NULL

  #' Subsets of x[] are averaged, where each subset consist of those observations with the same factor levels.
  ave <- function(x, ..., FUN = mean) NULL

  #' The "tskernel" class is designed to represent discrete symmetric normalized smoothing kernels. These kernels can be used to smooth vectors, matrices, or time series objects.
  bandwidth.kernel <- function(k) NULL

  #' Performs Bartlett's test of the null that the variances in each of the groups (samples) are the same.
  bartlett.test <- function(x, ...) NULL

  #' Performs Bartlett's test of the null that the variances in each of the groups (samples) are the same.
  bartlett.test <- function(x, g, ...) NULL

  #' Performs Bartlett's test of the null that the variances in each of the groups (samples) are the same.
  bartlett.test <- function(formula, data, subset, na.action, ...) NULL

  #' Performs an exact test of a simple null hypothesis about the probability of success in a Bernoulli experiment.
  binom.test <- function(x, n, p = 0.5, alternative = c("two.sided", "less", "greater"), conf.level = 0.95) NULL

  #' Family objects provide a convenient way to specify the details of the models used by functions such as glm. See the documentation for glm for the details on how such model fitting takes place.
  binomial <- function(link = "logit") NULL

  #' Plot a biplot on the current graphics device.
  biplot <- function(x, ...) NULL

  #' Plot a biplot on the current graphics device.
  biplot <- function(x, y, var.axes = TRUE, col, cex = rep(par("cex"), 2), xlabs = NULL, ylabs = NULL, expand = 1, xlim = NULL, ylim = NULL, arrow.len = 0.1, main = NULL, sub = NULL, xlab = NULL, ylab = NULL, ...) NULL

  #' Compute the Box–Pierce or Ljung–Box test statistic for examining the null hypothesis of independence in a given time series. These are sometimes known as ‘portmanteau’ tests.
  Box.test <- function(x, lag = 1, type = c("Box-Pierce", "Ljung-Box"), fitdf = 0) NULL

  #' Bandwidth selectors for Gaussian kernels in density.
  bw.bcv <- function(x, nb = 1000, lower = 0.1 * hmax, upper = hmax, tol = 0.1 * lower) NULL

  #' Bandwidth selectors for Gaussian kernels in density.
  bw.nrd <- function(x) NULL

  #' Bandwidth selectors for Gaussian kernels in density.
  bw.nrd0 <- function(x) NULL

  #' Bandwidth selectors for Gaussian kernels in density.
  bw.SJ <- function(x, nb = 1000, lower = 0.1 * hmax, upper = hmax, method = c("ste", "dpi"), tol = 0.1 * lower) NULL

  #' Bandwidth selectors for Gaussian kernels in density.
  bw.ucv <- function(x, nb = 1000, lower = 0.1 * hmax, upper = hmax, tol = 0.1 * lower) NULL

  #' Compute the canonical correlations between two data matrices.
  cancor <- function(x, y, xcenter = TRUE, ycenter = TRUE) NULL

  #' Simple utilities returning (non-missing) case names, and (non-eliminated) variable names.
  case.names <- function(object, ...) NULL

  #' Simple utilities returning (non-missing) case names, and (non-eliminated) variable names.
  case.names <- function(object, full = FALSE, ...) NULL

  #' The function acf computes (and by default plots) estimates of the autocovariance or autocorrelation function. Function pacf is the function used for the partial autocorrelations. Function ccf computes the cross-correlation or cross-covariance of two univariate series.
  ccf <- function(x, y, lag.max = NULL, type = c("correlation", "covariance"), plot = TRUE, na.action = na.fail, ...) NULL

  #' chisq.test performs chi-squared contingency table tests and goodness-of-fit tests.
  chisq.test <- function(x, y = NULL, correct = TRUE, p = rep(1/length(x), length(x)), rescale.p = FALSE, simulate.p.value = FALSE, B = 2000) NULL

  #' Classical multidimensional scaling (MDS) of a data matrix. Also known as principal coordinates analysis (Gower, 1966).
  cmdscale <- function(d, k = 2, eig = FALSE, add = FALSE, x.ret = FALSE, list. = eig || add || x.ret) NULL

  #' coef is a generic function which extracts model coefficients from objects returned by modeling functions. coefficients is an alias for it.
  coef <- function(object, ...) NULL

  #' coef is a generic function which extracts model coefficients from objects returned by modeling functions. coefficients is an alias for it.
  coef <- function(object, complete = TRUE, ...) NULL

  #' coef is a generic function which extracts model coefficients from objects returned by modeling functions. coefficients is an alias for it.
  coef <- function(object, complete = FALSE, ...) NULL

  #' coef is a generic function which extracts model coefficients from objects returned by modeling functions. coefficients is an alias for it.
  coefficients <- function(object, ...) NULL

  #' Return a logical vector indicating which cases are complete, i.e., have no missing values.
  complete.cases <- function(...) NULL

  #' Computes confidence intervals for one or more parameters in a fitted model. There is a default and a method for objects inheriting from class "lm".
  confint <- function(object, parm, level = 0.95, ...) NULL

  #' Computes confidence intervals for one or more parameters in a fitted model. There is a default and a method for objects inheriting from class "lm".
  confint <- function(object, parm, level = 0.95, trace = FALSE, test=c("LRT", "Rao"), ...) NULL

  #' Minimise a function subject to linear inequality constraints using an adaptive barrier algorithm.
  constrOptim <- function(theta, f, grad, ui, ci, mu = 1e-04, control = list(), method = if(is.null(grad)) "Nelder-Mead" else "BFGS", outer.iterations = 100, outer.eps = 1e-05, ..., hessian = FALSE) NULL

  #' Return a matrix of contrasts.
  contr.helmert <- function(n, contrasts = TRUE, sparse = FALSE) NULL

  #' Return a matrix of contrasts.
  contr.poly <- function(n, scores = 1:n, contrasts = TRUE, sparse = FALSE) NULL

  #' Return a matrix of contrasts.
  contr.SAS <- function(n, contrasts = TRUE, sparse = FALSE) NULL

  #' Return a matrix of contrasts.
  contr.sum <- function(n, contrasts = TRUE, sparse = FALSE) NULL

  #' Return a matrix of contrasts.
  contr.treatment <- function(n, base = 1, contrasts = TRUE, sparse = FALSE) NULL

  #' Set and view the contrasts associated with a factor.
  contrasts <- function(x, contrasts = TRUE, sparse = FALSE) NULL

  #' Set and view the contrasts associated with a factor.
  contrasts <- function(x, how.many = NULL) NULL

  #' Use the Fast Fourier Transform to compute the several kinds of convolutions of two sequences.
  convolve <- function(x, y, conj = TRUE, type = c("circular", "open", "filter")) NULL

  #' This suite of functions can be used to compute some of the regression (leave-one-out deletion) diagnostics for linear and generalized linear models discussed in Belsley, Kuh and Welsch (1980), Cook and Weisberg (1982), etc.
  cooks.distance <- function(model, ...) NULL

  #' This suite of functions can be used to compute some of the regression (leave-one-out deletion) diagnostics for linear and generalized linear models discussed in Belsley, Kuh and Welsch (1980), Cook and Weisberg (1982), etc.
  cooks.distance <- function(model, infl = lm.influence(model, do.coef = FALSE), res = weighted.residuals(model), sd = sqrt(deviance(model)/df.residual(model)), hat = infl$hat, ...) NULL

  #' This suite of functions can be used to compute some of the regression (leave-one-out deletion) diagnostics for linear and generalized linear models discussed in Belsley, Kuh and Welsch (1980), Cook and Weisberg (1982), etc.
  cooks.distance <- function(model, infl = influence(model, do.coef = FALSE), res = infl$pear.res, dispersion = summary(model)$dispersion, hat = infl$hat, ...) NULL

  #' Computes the cophenetic distances for a hierarchical clustering.
  cophenetic <- function(x) NULL

  #' var, cov and cor compute the variance of x and the covariance or correlation of x and y if these are vectors. If x and y are matrices then the covariances (or correlations) between the columns of x and the columns of y are computed.
  cor <- function(x, y = NULL, use = "everything", method = c("pearson", "kendall", "spearman")) NULL

  #' Test for association between paired samples, using one of Pearson's product moment correlation coefficient, Kendall's \tau or Spearman's \rho.
  cor.test <- function(x, ...) NULL

  #' Test for association between paired samples, using one of Pearson's product moment correlation coefficient, Kendall's \tau or Spearman's \rho.
  cor.test <- function(x, y, alternative = c("two.sided", "less", "greater"), method = c("pearson", "kendall", "spearman"), exact = NULL, conf.level = 0.95, continuity = FALSE, ...) NULL

  #' Test for association between paired samples, using one of Pearson's product moment correlation coefficient, Kendall's \tau or Spearman's \rho.
  cor.test <- function(formula, data, subset, na.action, ...) NULL

  #' var, cov and cor compute the variance of x and the covariance or correlation of x and y if these are vectors. If x and y are matrices then the covariances (or correlations) between the columns of x and the columns of y are computed.
  cov <- function(x, y = NULL, use = "everything", method = c("pearson", "kendall", "spearman")) NULL

  #' Returns a list containing estimates of the weighted covariance matrix and the mean of the data, and optionally of the (weighted) correlation matrix.
  cov.wt <- function(x, wt = rep(1/nrow(x), nrow(x)), cor = FALSE, center = TRUE, method = c("unbiased", "ML")) NULL

  #' var, cov and cor compute the variance of x and the covariance or correlation of x and y if these are vectors. If x and y are matrices then the covariances (or correlations) between the columns of x and the columns of y are computed.
  cov2cor <- function(V) NULL

  #' This suite of functions can be used to compute some of the regression (leave-one-out deletion) diagnostics for linear and generalized linear models discussed in Belsley, Kuh and Welsch (1980), Cook and Weisberg (1982), etc.
  covratio <- function(model, infl = lm.influence(model, do.coef = FALSE), res = weighted.residuals(model)) NULL

  #' Plots a cumulative periodogram.
  cpgram <- function(ts, taper = 0.1, main = paste("Series: ", deparse1(substitute(ts))), ci.col = "blue") NULL

  #' Cuts a tree, e.g., as resulting from hclust, into several groups either by specifying the desired number(s) of groups or the cut height(s).
  cutree <- function(tree, k = NULL, h = NULL) NULL

  #' time creates the vector of times at which a time series was sampled.
  cycle <- function(x, ...) NULL

  #' Decompose a time series into seasonal, trend and irregular components using moving averages. Deals with additive or multiplicative seasonal component.
  decompose <- function(x, type = c("additive", "multiplicative"), filter = NULL) NULL

  #' delete.response returns a terms object for the same model but with no response variable.
  delete.response <- function(termobj) NULL

  #' time creates the vector of times at which a time series was sampled.
  deltat <- function(x, ...) NULL

  #' Apply function FUN to each node of a dendrogram recursively. When y <- dendrapply(x, fn), then y is a dendrogram of the same graph structure as x and for each node, y.node[j] <- FUN( x.node[j], ...) (where y.node[j] is an (invalid!) notation for the j-th node of y).
  dendrapply <- function(X, FUN, ...) NULL

  #' The (S3) generic function density computes kernel density estimates. Its default method does so with the given kernel and bandwidth for univariate observations.
  density <- function(x, ...) NULL

  #' The (S3) generic function density computes kernel density estimates. Its default method does so with the given kernel and bandwidth for univariate observations.
  density <- function(x, bw = "nrd0", adjust = 1, kernel = c("gaussian", "epanechnikov", "rectangular", "triangular", "biweight", "cosine", "optcosine"), weights = NULL, window = kernel, width, give.Rkern = FALSE, subdensity = FALSE, warnWbw = var(weights) > 0, n = 512, from, to, cut = 3, ext = 4, old.coords = FALSE, na.rm = FALSE, ...) NULL

  #' Compute derivatives of simple expressions, symbolically and algorithmically.
  deriv <- function(expr, ...) NULL

  #' Compute derivatives of simple expressions, symbolically and algorithmically.
  deriv <- function(expr, namevec, function.arg = NULL, tag = ".expr", hessian = FALSE, ...) NULL

  #' Compute derivatives of simple expressions, symbolically and algorithmically.
  deriv3 <- function(expr, ...) NULL

  #' Compute derivatives of simple expressions, symbolically and algorithmically.
  deriv3 <- function(expr, namevec, function.arg = NULL, tag = ".expr", hessian = TRUE, ...) NULL

  #' Returns the deviance of a fitted model object.
  deviance <- function(object, ...) NULL

  #' The "tskernel" class is designed to represent discrete symmetric normalized smoothing kernels. These kernels can be used to smooth vectors, matrices, or time series objects.
  df.kernel <- function(k) NULL

  #' Returns the residual degrees-of-freedom extracted from a fitted model object.
  df.residual <- function(object, ...) NULL

  #' The generic function formula and its specific methods provide a way of extracting formulae which have been included in other objects.
  DF2formula <- function(x, env = parent.frame()) NULL

  #' This suite of functions can be used to compute some of the regression (leave-one-out deletion) diagnostics for linear and generalized linear models discussed in Belsley, Kuh and Welsch (1980), Cook and Weisberg (1982), etc.
  dfbeta <- function(model, ...) NULL

  #' This suite of functions can be used to compute some of the regression (leave-one-out deletion) diagnostics for linear and generalized linear models discussed in Belsley, Kuh and Welsch (1980), Cook and Weisberg (1982), etc.
  dfbeta <- function(model, infl = lm.influence(model, do.coef = TRUE), ...) NULL

  #' This suite of functions can be used to compute some of the regression (leave-one-out deletion) diagnostics for linear and generalized linear models discussed in Belsley, Kuh and Welsch (1980), Cook and Weisberg (1982), etc.
  dfbetas <- function(model, ...) NULL

  #' This suite of functions can be used to compute some of the regression (leave-one-out deletion) diagnostics for linear and generalized linear models discussed in Belsley, Kuh and Welsch (1980), Cook and Weisberg (1982), etc.
  dfbetas <- function(model, infl = lm.influence(model, do.coef = TRUE), ...) NULL

  #' This suite of functions can be used to compute some of the regression (leave-one-out deletion) diagnostics for linear and generalized linear models discussed in Belsley, Kuh and Welsch (1980), Cook and Weisberg (1982), etc.
  dffits <- function(model, infl = , res = ) NULL

  #' Computes the inverse function of the lagged differences function diff.
  diffinv <- function(x, ...) NULL

  #' Computes the inverse function of the lagged differences function diff.
  diffinv <- function(x, lag = 1, differences = 1, xi, ...) NULL

  #' This function computes and returns the distance matrix computed by using the specified distance measure to compute the distances between the rows of a data matrix.
  dist <- function(x, method = "euclidean", diag = FALSE, upper = FALSE, p = 2) NULL

  #' add.scope and drop.scope compute those terms that can be individually added to or dropped from a model while respecting the hierarchy of terms.
  drop.scope <- function(terms1, terms2) NULL

  #' delete.response returns a terms object for the same model but with no response variable.
  drop.terms <- function(termobj, dropx = NULL, keep.response = FALSE) NULL

  #' Compute all the single terms in the scope argument that can be added to or dropped from the model, fit those models and compute a table of the changes in fit.
  drop1 <- function(object, scope, ...) NULL

  #' Compute all the single terms in the scope argument that can be added to or dropped from the model, fit those models and compute a table of the changes in fit.
  drop1 <- function(object, scope, scale = 0, test = c("none", "Chisq"), k = 2, trace = FALSE, ...) NULL

  #' Compute all the single terms in the scope argument that can be added to or dropped from the model, fit those models and compute a table of the changes in fit.
  drop1 <- function(object, scope, scale = 0, all.cols = TRUE, test = c("none", "Chisq", "F"), k = 2, ...) NULL

  #' Compute all the single terms in the scope argument that can be added to or dropped from the model, fit those models and compute a table of the changes in fit.
  drop1 <- function(object, scope, scale = 0, test = c("none", "Rao", "LRT", "Chisq", "F"), k = 2, ...) NULL

  #' This extracts coefficients in terms of the original levels of the coefficients rather than the coded variables.
  dummy.coef <- function(object, ...) NULL

  #' This extracts coefficients in terms of the original levels of the coefficients rather than the coded variables.
  dummy.coef <- function(object, use.na = FALSE, ...) NULL

  #' Compute an empirical cumulative distribution function, with several methods for plotting, printing and computing with such an “ecdf” object.
  ecdf <- function(x) NULL

  #' Computes the efficiencies of fixed-effect terms in an analysis of variance model with multiple strata.
  eff.aovlist <- function(aovlist) NULL

  #' Returns (orthogonal) effects from a fitted model, usually a linear model. This is a generic function, but currently only has a methods for objects inheriting from classes "lm" and "glm".
  effects <- function(object, ...) NULL

  #' Returns (orthogonal) effects from a fitted model, usually a linear model. This is a generic function, but currently only has a methods for objects inheriting from classes "lm" and "glm".
  effects <- function(object, set.sign = FALSE, ...) NULL

  #' Extract and encode the times the first and last observations were taken. Provided only for compatibility with S version 2.
  end <- function(x, ...) NULL

  #' Evaluates new variables as if they had been part of the formula of the specified model. This ensures that the same na.action and subset arguments are applied and allows, for example, x to be recovered for a model using sin(x) as a predictor.
  expand.model.frame <- function(model, extras, envir = environment(formula(model)), na.expand = FALSE) NULL

  #' Computes the (generalized) Akaike An Information Criterion for a fitted parametric model.
  extractAIC <- function(fit, scale, k = 2, ...) NULL

  #' Perform maximum-likelihood factor analysis on a covariance matrix or data matrix.
  factanal <- function(x, factors, data = NULL, covmat = NULL, n.obs = NA, subset, na.action, start = NULL, scores = c("none", "regression", "Bartlett"), rotation = "varimax", control = NULL, ...) NULL

  #' add.scope and drop.scope compute those terms that can be individually added to or dropped from a model while respecting the hierarchy of terms.
  factor.scope <- function(factor, scope) NULL

  #' Family objects provide a convenient way to specify the details of the models used by functions such as glm. See the documentation for glm for the details on how such model fitting takes place.
  family <- function(object, ...) NULL

  #' Computes the Discrete Fourier Transform (DFT) of an array with a fast algorithm, the “Fast Fourier Transform” (FFT).
  fft <- function(z, inverse = FALSE) NULL

  #' Applies linear filtering to a univariate time series or to each series separately of a multivariate time series.
  filter <- function(x, filter, method = c("convolution", "recursive"), sides = 2, circular = FALSE, init) NULL

  #' Performs Fisher's exact test for testing the null of independence of rows and columns in a contingency table with fixed marginals.
  fisher.test <- function(x, y = NULL, workspace = 200000, hybrid = FALSE, hybridPars = c(expect = 5, percent = 80, Emin = 1), control = list(), or = 1, alternative = "two.sided", conf.int = TRUE, conf.level = 0.95, simulate.p.value = FALSE, B = 2000) NULL

  #' fitted is a generic function which extracts fitted values from objects returned by modeling functions. fitted.values is an alias for it.
  fitted.values <- function(object, ...) NULL

  #' Returns Tukey's five number summary (minimum, lower-hinge, median, upper-hinge, maximum) for the input data.
  fivenum <- function(x, na.rm = TRUE) NULL

  #' Performs a Fligner-Killeen (median) test of the null that the variances in each of the groups (samples) are the same.
  fligner.test <- function(x, ...) NULL

  #' Performs a Fligner-Killeen (median) test of the null that the variances in each of the groups (samples) are the same.
  fligner.test <- function(x, g, ...) NULL

  #' Performs a Fligner-Killeen (median) test of the null that the variances in each of the groups (samples) are the same.
  fligner.test <- function(formula, data, subset, na.action, ...) NULL

  #' The generic function formula and its specific methods provide a way of extracting formulae which have been included in other objects.
  formula <- function(x, ...) NULL

  #' time creates the vector of times at which a time series was sampled.
  frequency <- function(x, ...) NULL

  #' Performs a Friedman rank sum test with unreplicated blocked data.
  friedman.test <- function(y, ...) NULL

  #' Performs a Friedman rank sum test with unreplicated blocked data.
  friedman.test <- function(y, groups, blocks, ...) NULL

  #' Performs a Friedman rank sum test with unreplicated blocked data.
  friedman.test <- function(formula, data, subset, na.action, ...) NULL

  #' Create ‘flat’ contingency tables.
  ftable <- function(x, ...) NULL

  #' Create ‘flat’ contingency tables.
  ftable <- function(..., exclude = c(NA, NaN), row.vars = NULL, col.vars = NULL) NULL

  #' Family objects provide a convenient way to specify the details of the models used by functions such as glm. See the documentation for glm for the details on how such model fitting takes place.
  Gamma <- function(link = "inverse") NULL

  #' Family objects provide a convenient way to specify the details of the models used by functions such as glm. See the documentation for glm for the details on how such model fitting takes place.
  gaussian <- function(link = "identity") NULL

  #' model.frame (a generic function) and its methods return a data.frame with the variables needed to use formula and any ... arguments.
  get_all_vars <- function(formula, data, ...) NULL

  #' update will update and (by default) re-fit a model. It does this by extracting the call stored in the object, updating the call and (by default) evaluating that call. Sometimes it is useful to call update with only one argument, for example if the data frame has been corrected.
  getCall <- function(x, ...) NULL

  #' This function evaluates initial parameter estimates for a nonlinear regression model. If data is a parameterized data frame or pframe object, its parameters attribute is returned. Otherwise the object is examined to see if it contains a call to a selfStart object whose initial attribute can be evaluated.
  getInitial <- function(object, data, ...) NULL

  #' glm is used to fit generalized linear models, specified by giving a symbolic description of the linear predictor and a description of the error distribution.
  glm <- function(formula, family = gaussian, data, weights, subset, na.action, start = NULL, etastart, mustart, offset, control = list(...), model = TRUE, method = "glm.fit", x = FALSE, y = TRUE, singular.ok = TRUE, contrasts = NULL, ...) NULL

  #' Auxiliary function for glm fitting. Typically only used internally by glm.fit, but may be used to construct a control argument to either function.
  glm.control <- function(epsilon = 1e-8, maxit = 25, trace = FALSE) NULL

  #' tsp returns the tsp attribute (or NULL). It is included for compatibility with S version 2. tsp<- sets the tsp attribute. hasTsp ensures x has a tsp attribute, by adding one if needed.
  hasTsp <- function(x) NULL

  #' This suite of functions can be used to compute some of the regression (leave-one-out deletion) diagnostics for linear and generalized linear models discussed in Belsley, Kuh and Welsch (1980), Cook and Weisberg (1982), etc.
  hat <- function(x, intercept = TRUE) NULL

  #' This suite of functions can be used to compute some of the regression (leave-one-out deletion) diagnostics for linear and generalized linear models discussed in Belsley, Kuh and Welsch (1980), Cook and Weisberg (1982), etc.
  hatvalues <- function(model, ...) NULL

  #' This suite of functions can be used to compute some of the regression (leave-one-out deletion) diagnostics for linear and generalized linear models discussed in Belsley, Kuh and Welsch (1980), Cook and Weisberg (1982), etc.
  hatvalues <- function(model, infl = lm.influence(model, do.coef = FALSE), ...) NULL

  #' Hierarchical cluster analysis on a set of dissimilarities and methods for analyzing it.
  hclust <- function(d, method = "complete", members = NULL) NULL

  #' A heat map is a false color image (basically image(t(x))) with a dendrogram added to the left side and to the top. Typically, reordering of the rows and columns according to some set of values (row or column means) within the restrictions imposed by the dendrogram is carried out.
  heatmap <- function(x, Rowv = NULL, Colv = if(symm)"Rowv" else NULL, distfun = dist, hclustfun = hclust, reorderfun = function(d, w) reorder(d, w), add.expr, symm = FALSE, revC = identical(Colv, "Rowv"), scale = c("row", "column", "none"), na.rm = TRUE, margins = c(5, 5), ColSideColors, RowSideColors, cexRow = 0.2 + 1/log10(nr), cexCol = 0.2 + 1/log10(nc), labRow = NULL, labCol = NULL, main = NULL, xlab = NULL, ylab = NULL, keep.dendro = FALSE, verbose = getOption("verbose"), ...) NULL

  #' Computes Holt-Winters Filtering of a given time series. Unknown parameters are determined by minimizing the squared prediction error.
  HoltWinters <- function(x, alpha = NULL, beta = NULL, gamma = NULL, seasonal = c("additive", "multiplicative"), start.periods = 2, l.start = NULL, b.start = NULL, s.start = NULL, optim.start = c(alpha = 0.3, beta = 0.1, gamma = 0.1), optim.control = list()) NULL

  #' This function provides the basic quantities which are used in forming a wide variety of diagnostics for checking the quality of regression fits.
  influence <- function(model, ...) NULL

  #' This function provides the basic quantities which are used in forming a wide variety of diagnostics for checking the quality of regression fits.
  influence <- function(model, do.coef = TRUE, ...) NULL

  #' This suite of functions can be used to compute some of the regression (leave-one-out deletion) diagnostics for linear and generalized linear models discussed in Belsley, Kuh and Welsch (1980), Cook and Weisberg (1982), etc.
  influence.measures <- function(model, infl = influence(model)) NULL

  #' Adaptive quadrature of functions of one variable over a finite or infinite interval.
  integrate <- function(f, lower, upper, ..., subdivisions = 100L, rel.tol = .Machine$double.eps^0.25, abs.tol = rel.tol, stop.on.error = TRUE, keep.xy = FALSE, aux = NULL) NULL

  #' Plots the mean (or other summary) of the response for two-way combinations of factors, thereby illustrating possible interactions.
  interaction.plot <- function(x.factor, trace.factor, response, fun = mean, type = c("l", "p", "b", "o", "c"), legend = TRUE, trace.label = deparse1(substitute(trace.factor)), fixed = FALSE, xlab = deparse1(substitute(x.factor)), ylab = ylabel, ylim = range(cells, na.rm = TRUE), lty = nc:1, col = 1, pch = c(1:9, 0, letters), xpd = NULL, leg.bg = par("bg"), leg.bty = "n", xtick = FALSE, xaxt = par("xaxt"), axes = TRUE, ...) NULL

  #' Family objects provide a convenient way to specify the details of the models used by functions such as glm. See the documentation for glm for the details on how such model fitting takes place.
  inverse.gaussian <- function(link = "1/mu^2") NULL

  #' computes interquartile range of the x values.
  IQR <- function(x, na.rm = FALSE, type = 7) NULL

  #' R's formula notation allows models with no intercept and no predictors. These require special handling internally. is.empty.model() checks whether an object describes an empty model.
  is.empty.model <- function(x) NULL

  #' Class "dendrogram" provides general functions for handling tree-like structures. It is intended as a replacement for similar functions in hierarchical clustering and classification/regression trees, such that all of these can use the same engine for plotting or cutting trees.
  is.leaf <- function(object) NULL

  #' The function ts is used to create time-series objects.
  is.mts <- function(x) NULL

  #' Given the vectors (x_1, \ldots, x_n) and (y_0,y_1,\ldots, y_n) (one value more!), stepfun(x, y, ...) returns an interpolating ‘step’ function, say fn. I.e., fn(t) = c_i (constant) for t \in (x_i, x_{i+1}) and at the abscissa values, if (by default) right = FALSE, fn(x_i) = y_i and for right = TRUE, fn(x_i) = y_{i-1}, for i=1,\ldots,n.
  is.stepfun <- function(x) NULL

  #' The function ts is used to create time-series objects.
  is.ts <- function(x) NULL

  #' The "tskernel" class is designed to represent discrete symmetric normalized smoothing kernels. These kernels can be used to smooth vectors, matrices, or time series objects.
  is.tskernel <- function(k) NULL

  #' Compute the isotonic (monotonically increasing nonparametric) least squares regression which is piecewise constant.
  isoreg <- function(x, y = NULL) NULL

  #' Use Kalman Filtering to find the (Gaussian) log-likelihood, or for forecasting or smoothing.
  KalmanLike <- function(y, mod, nit = 0L, update = FALSE) NULL

  #' kernapply computes the convolution between an input sequence and a specific kernel.
  kernapply <- function(x, ...) NULL

  #' kernapply computes the convolution between an input sequence and a specific kernel.
  kernapply <- function(x, k, circular = FALSE, ...) NULL

  #' kernapply computes the convolution between an input sequence and a specific kernel.
  kernapply <- function(x, k, ...) NULL

  #' The "tskernel" class is designed to represent discrete symmetric normalized smoothing kernels. These kernels can be used to smooth vectors, matrices, or time series objects.
  kernel <- function(coef, m = 2, r, name) NULL

  #' Perform k-means clustering on a data matrix.
  kmeans <- function(x, centers, iter.max = 10, nstart = 1, algorithm = c("Hartigan-Wong", "Lloyd", "Forgy", "MacQueen"), trace = FALSE) NULL

  #' Given the vectors (x_1, \ldots, x_n) and (y_0,y_1,\ldots, y_n) (one value more!), stepfun(x, y, ...) returns an interpolating ‘step’ function, say fn. I.e., fn(t) = c_i (constant) for t \in (x_i, x_{i+1}) and at the abscissa values, if (by default) right = FALSE, fn(x_i) = y_i and for right = TRUE, fn(x_i) = y_{i-1}, for i=1,\ldots,n.
  knots <- function(Fn, ...) NULL

  #' Performs a Kruskal-Wallis rank sum test.
  kruskal.test <- function(x, ...) NULL

  #' Performs a Kruskal-Wallis rank sum test.
  kruskal.test <- function(x, g, ...) NULL

  #' Performs a Kruskal-Wallis rank sum test.
  kruskal.test <- function(formula, data, subset, na.action, ...) NULL

  #' Perform a one- or two-sample Kolmogorov-Smirnov test.
  ks.test <- function(x, ...) NULL

  #' Perform a one- or two-sample Kolmogorov-Smirnov test.
  ks.test <- function(x, y, ..., alternative = c("two.sided", "less", "greater"), exact = NULL, simulate.p.value = FALSE, B = 2000) NULL

  #' Perform a one- or two-sample Kolmogorov-Smirnov test.
  ks.test <- function(formula, data, subset, na.action, ...) NULL

  #' The Nadaraya–Watson kernel regression estimate.
  ksmooth <- function(x, y, kernel = c("box", "normal"), bandwidth = 0.5, range.x = range(x), n.points = max(100L, length(x)), x.points) NULL

  #' Compute a lagged version of a time series, shifting the time base back by a given number of observations.
  lag <- function(x, ...) NULL

  #' Compute a lagged version of a time series, shifting the time base back by a given number of observations.
  lag <- function(x, k = 1, ...) NULL

  #' Plot time series against lagged versions of themselves. Helps visualizing ‘auto-dependence’ even when auto-correlations vanish.
  lag.plot <- function(x, lags = 1, layout = NULL, set.lags = 1:lags, main = NULL, asp = 1, diag = TRUE, diag.col = "gray", type = "p", oma = NULL, ask = NULL, do.lines = (n <= 150), labels = do.lines, ...) NULL

  #' Fit a line robustly as recommended in Exploratory Data Analysis.
  line <- function(x, y, iter = 1) NULL

  #' lm is used to fit linear models, including multivariate ones. It can be used to carry out regression, single stratum analysis of variance and analysis of covariance (although aov may provide a more convenient interface for these).
  lm <- function(formula, data, subset, weights, na.action, method = "qr", model = TRUE, x = FALSE, y = FALSE, qr = TRUE, singular.ok = TRUE, contrasts = NULL, offset, ...) NULL

  #' This function provides the basic quantities which are used in forming a wide variety of diagnostics for checking the quality of regression fits.
  lm.influence <- function(model, do.coef = TRUE) NULL

  #' These are the basic computing engines called by lm used to fit linear models. These should usually not be used directly unless by experienced users. .lm.fit() is a bare-bones wrapper to the innermost QR-based C code, on which glm.fit and lsfit are also based, for even more experienced users.
  lm.wfit <- function(x, y, w, offset = NULL, method = "qr", tol = 1e-7, singular.ok = TRUE, ...) NULL

  #' Extract or print loadings in factor analysis (or principal components analysis).
  loadings <- function(x, ...) NULL

  #' Fit a locally polynomial surface determined by one or more numerical predictors, using local fitting.
  loess <- function(formula, data, weights, subset, na.action, model = FALSE, span = 0.75, enp.target, degree = 2, parametric = FALSE, drop.square = FALSE, normalize = TRUE, family = c("gaussian", "symmetric"), method = c("loess", "model.frame"), control = loess.control(...), ...) NULL

  #' Set control parameters for loess fits.
  loess.control <- function(surface = c("interpolate", "direct"), statistics = c("approximate", "exact", "none"), trace.hat = c("exact", "approximate"), cell = 0.2, iterations = 4, iterTrace = FALSE, ...) NULL

  #' Plot and add a smooth curve computed by loess to a scatter plot.
  loess.smooth <- function(x, y, span = 2/3, degree = 1, family = c("symmetric", "gaussian"), evaluation = 50, ...) NULL

  #' This function is generic; method functions can be written to handle specific classes of objects. Classes which have methods for this function include: "glm", "lm", "nls" and "Arima". Packages contain methods for other classes, such as "fitdistr", "negbin" and "polr" in package MASS, "multinom" in package nnet and "gls", "gnls" "lme" and others in package nlme.
  logLik <- function(object, ...) NULL

  #' This function is generic; method functions can be written to handle specific classes of objects. Classes which have methods for this function include: "glm", "lm", "nls" and "Arima". Packages contain methods for other classes, such as "fitdistr", "negbin" and "polr" in package MASS, "multinom" in package nnet and "gls", "gnls" "lme" and others in package nlme.
  logLik <- function(object, REML = FALSE, ...) NULL

  #' loglin is used to fit log-linear models to multidimensional contingency tables by Iterative Proportional Fitting.
  loglin <- function(table, margin, start = rep(1, length(table)), fit = FALSE, eps = 0.1, iter = 20, param = FALSE, print = TRUE) NULL

  #' This function performs the computations for the LOWESS smoother which uses locally-weighted polynomial regression (see the references).
  lowess <- function(x, y = NULL, f = 2/3, iter = 3, delta = 0.01 * diff(range(x))) NULL

  #' Computes basic statistics, including standard errors, t- and p-values for the regression coefficients.
  ls.diag <- function(ls.out) NULL

  #' Computes basic statistics, including standard errors, t- and p-values for the regression coefficients and prints them if print.it is TRUE.
  ls.print <- function(ls.out, digits = 4, print.it = TRUE) NULL

  #' The least squares estimate of \beta in the model
  lsfit <- function(x, y, wt = NULL, intercept = TRUE, tolerance = 1e-07, yname = NULL) NULL

  #' Compute the median absolute deviation, i.e., the (lo-/hi-) median of the absolute deviations from the median, and (by default) adjust by a factor for asymptotically normal consistency.
  mad <- function(x, center = median(x), constant = 1.4826, na.rm = FALSE, low = FALSE, high = FALSE) NULL

  #' Returns the squared Mahalanobis distance of all rows in x and the vector \mu = center with respect to \Sigma = cov. This is (for vector x) defined as
  mahalanobis <- function(x, center, cov, inverted = FALSE, ...) NULL

  #' This function is used with the family functions in glm(). Given the name of a link, it returns a link function, an inverse link function, the derivative d\mu / d\eta and a function for domain checking.
  make.link <- function(link) NULL

  #' A utility to help model.frame.default create the right matrices when predicting from models with terms like (univariate) poly or ns.
  makepredictcall <- function(var, call) NULL

  #' A class for the multivariate analysis of variance.
  manova <- function(...) NULL

  #' Performs a Cochran-Mantel-Haenszel chi-squared test of the null that two nominal variables are conditionally independent in each stratum, assuming that there is no three-way interaction.
  mantelhaen.test <- function(x, y = NULL, z = NULL, alternative = c("two.sided", "less", "greater"), correct = TRUE, exact = FALSE, conf.level = 0.95) NULL

  #' Tests whether a Wishart-distributed covariance matrix (or transformation thereof) is proportional to a given matrix.
  mauchly.test <- function(object, ...) NULL

  #' Tests whether a Wishart-distributed covariance matrix (or transformation thereof) is proportional to a given matrix.
  mauchly.test <- function(object, Sigma = diag(nrow = p), T = Thin.row(Proj(M) - Proj(X)), M = diag(nrow = p), X = ~0, idata = data.frame(index = seq_len(p)), ...) NULL

  #' Performs McNemar's chi-squared test for symmetry of rows and columns in a two-dimensional contingency table.
  mcnemar.test <- function(x, y = NULL, correct = TRUE) NULL

  #' Compute the sample median.
  median <- function(x, na.rm = FALSE, ...) NULL

  #' Fits an additive model (two-way decomposition) using Tukey's median polish procedure.
  medpolish <- function(x, eps = 0.01, maxiter = 10, trace.iter = TRUE, na.rm = FALSE) NULL

  #' Returns the response, offset, subset, weights or other special components of a model frame passed as optional arguments to model.frame.
  model.extract <- function(frame, component) NULL

  #' model.frame (a generic function) and its methods return a data.frame with the variables needed to use formula and any ... arguments.
  model.frame <- function(formula, ...) NULL

  #' model.frame (a generic function) and its methods return a data.frame with the variables needed to use formula and any ... arguments.
  model.frame <- function(formula, data = NULL, subset = NULL, na.action, drop.unused.levels = FALSE, xlev = NULL, ...) NULL

  #' model.frame (a generic function) and its methods return a data.frame with the variables needed to use formula and any ... arguments.
  model.frame <- function(formula, data = NULL, ...) NULL

  #' model.matrix creates a design (or model) matrix, e.g., by expanding factors to a set of dummy variables (depending on the contrasts) and expanding interactions similarly.
  model.matrix <- function(object, ...) NULL

  #' model.matrix creates a design (or model) matrix, e.g., by expanding factors to a set of dummy variables (depending on the contrasts) and expanding interactions similarly.
  model.matrix <- function(object, data = environment(object), contrasts.arg = NULL, xlev = NULL, ...) NULL

  #' Returns the response, offset, subset, weights or other special components of a model frame passed as optional arguments to model.frame.
  model.offset <- function(x) NULL

  #' Returns the response, offset, subset, weights or other special components of a model frame passed as optional arguments to model.frame.
  model.response <- function(data, type = "any") NULL

  #' Computes summary tables for model fits, especially complex aov fits.
  model.tables <- function(x, ...) NULL

  #' Computes summary tables for model fits, especially complex aov fits.
  model.tables <- function(x, type = "effects", se = FALSE, cterms, ...) NULL

  #' Computes summary tables for model fits, especially complex aov fits.
  model.tables <- function(x, type = "effects", se = FALSE, ...) NULL

  #' Returns the response, offset, subset, weights or other special components of a model frame passed as optional arguments to model.frame.
  model.weights <- function(x) NULL

  #' These functions plot seasonal (or other) subseries of a time series. For each season (or other category), a time series is plotted.
  monthplot <- function(x, ...) NULL

  #' These functions plot seasonal (or other) subseries of a time series. For each season (or other category), a time series is plotted.
  monthplot <- function(x, labels = NULL, ylab = choice, choice = "seasonal", ...) NULL

  #' These functions plot seasonal (or other) subseries of a time series. For each season (or other category), a time series is plotted.
  monthplot <- function(x, labels = NULL, ylab = choice, choice = "sea", ...) NULL

  #' These functions plot seasonal (or other) subseries of a time series. For each season (or other category), a time series is plotted.
  monthplot <- function(x, labels = NULL, times = time(x), phase = cycle(x), ylab = deparse1(substitute(x)), ...) NULL

  #' These functions plot seasonal (or other) subseries of a time series. For each season (or other category), a time series is plotted.
  monthplot <- function(x, labels = 1L:12L, ylab = deparse1(substitute(x)), times = seq_along(x), phase = (times - 1L)%%length(labels) + 1L, base = mean, axes = TRUE, type = c("l", "h"), box = TRUE, add = FALSE, col = par("col"), lty = par("lty"), lwd = par("lwd"), col.base = col, lty.base = lty, lwd.base = lwd, ...) NULL

  #' Performs Mood's two-sample test for a difference in scale parameters.
  mood.test <- function(x, ...) NULL

  #' Performs Mood's two-sample test for a difference in scale parameters.
  mood.test <- function(x, y, alternative = c("two.sided", "less", "greater"), ...) NULL

  #' Performs Mood's two-sample test for a difference in scale parameters.
  mood.test <- function(formula, data, subset, na.action, ...) NULL

  #' Computes the Discrete Fourier Transform (DFT) of an array with a fast algorithm, the “Fast Fourier Transform” (FFT).
  mvfft <- function(z, inverse = FALSE) NULL

  #' Extract information on the NA action used to create an object.
  na.action <- function(object, ...) NULL

  #' Find the longest consecutive stretch of non-missing values in a time series object. (In the event of a tie, the first such stretch.)
  na.contiguous <- function(object, ...) NULL

  #' These generic functions are useful for dealing with NAs in e.g., data frames. na.fail returns the object if it does not contain any missing values, and signals an error otherwise. na.omit returns the object with incomplete cases removed. na.pass returns the object unchanged.
  na.exclude <- function(object, ...) NULL

  #' These generic functions are useful for dealing with NAs in e.g., data frames. na.fail returns the object if it does not contain any missing values, and signals an error otherwise. na.omit returns the object with incomplete cases removed. na.pass returns the object unchanged.
  na.fail <- function(object, ...) NULL

  #' These generic functions are useful for dealing with NAs in e.g., data frames. na.fail returns the object if it does not contain any missing values, and signals an error otherwise. na.omit returns the object with incomplete cases removed. na.pass returns the object unchanged.
  na.omit <- function(object, ...) NULL

  #' These generic functions are useful for dealing with NAs in e.g., data frames. na.fail returns the object if it does not contain any missing values, and signals an error otherwise. na.omit returns the object with incomplete cases removed. na.pass returns the object unchanged.
  na.pass <- function(object, ...) NULL

  #' Use missing value information to adjust residuals and predictions.
  napredict <- function(omit, x, ...) NULL

  #' Use missing value information to report the effects of an na.action.
  naprint <- function(x, ...) NULL

  #' Use missing value information to adjust residuals and predictions.
  naresid <- function(omit, x, ...) NULL

  #' nextn returns the smallest integer, greater than or equal to n, which can be obtained as a product of powers of the values contained in factors.
  nextn <- function(n, factors = c(2,3,5)) NULL

  #' This function carries out a minimization of the function f using a Newton-type algorithm. See the references for details.
  nlm <- function(f, p, ..., hessian = FALSE, typsize = rep(1, length(p)), fscale = 1, print.level = 0, ndigit = 12, gradtol = 1e-6, stepmax = max(1000 * sqrt(sum((p/typsize)^2)), 1000), steptol = 1e-6, iterlim = 100, check.analyticals = TRUE) NULL

  #' Unconstrained and box-constrained optimization using PORT routines.
  nlminb <- function(start, objective, gradient = NULL, hessian = NULL, ..., scale = 1, control = list(), lower = -Inf, upper = Inf) NULL

  #' Determine the nonlinear (weighted) least-squares estimates of the parameters of a nonlinear model.
  nls <- function(formula, data, start, control, algorithm, trace, subset, weights, na.action, model, lower, upper, ...) NULL

  #' Allow the user to set some characteristics of the nls nonlinear least squares algorithm.
  nls.control <- function(maxiter = 50, tol = 1e-05, minFactor = 1/1024, printEval = FALSE, warnOnly = FALSE, scaleOffset = 0, nDcentral = FALSE) NULL

  #' Fits the asymptotic regression model, in the form b0 + b1*(1-exp(-exp(lrc) * x)) to the xy data. This can be used as a building block in determining starting estimates for more complicated models.
  NLSstAsymptotic <- function(xy) NULL

  #' Use inverse linear interpolation to approximate the x value at which the function represented by xy is equal to yval.
  NLSstClosestX <- function(xy, yval) NULL

  #' Provide an initial guess at the horizontal asymptote on the left side (i.e., small values of x) of the graph of y versus x from the xy object. Primarily used within initial functions for self-starting nonlinear regression models.
  NLSstLfAsymptote <- function(xy) NULL

  #' Provide an initial guess at the horizontal asymptote on the right side (i.e., large values of x) of the graph of y versus x from the xy object. Primarily used within initial functions for self-starting nonlinear regression models.
  NLSstRtAsymptote <- function(xy) NULL

  #' Extract the number of ‘observations’ from a model fit. This is principally intended to be used in computing BIC (see AIC).
  nobs <- function(object, ...) NULL

  #' Extract the number of ‘observations’ from a model fit. This is principally intended to be used in computing BIC (see AIC).
  nobs <- function(object, use.fallback = FALSE, ...) NULL

  #' numericDeriv numerically evaluates the gradient of an expression.
  numericDeriv <- function(expr, theta, rho = parent.frame(), dir = 1, eps = .Machine$double.eps ^ (1/if(central) 3 else 2), central = FALSE) NULL

  #' An offset is a term to be added to a linear predictor, such as in a generalised linear model, with known coefficient 1 rather than an estimated coefficient.
  offset <- function(object) NULL

  #' Test whether two or more samples from normal distributions have the same means. The variances are not necessarily assumed to be equal.
  oneway.test <- function(formula, data, subset, na.action, var.equal = FALSE) NULL

  #' General-purpose optimization based on Nelder–Mead, quasi-Newton and conjugate-gradient algorithms. It includes an option for box-constrained optimization and simulated annealing.
  optim <- function(par, fn, gr = NULL, ..., method = c("Nelder-Mead", "BFGS", "CG", "L-BFGS-B", "SANN", "Brent"), lower = -Inf, upper = Inf, control = list(), hessian = FALSE) NULL

  #' General-purpose optimization based on Nelder–Mead, quasi-Newton and conjugate-gradient algorithms. It includes an option for box-constrained optimization and simulated annealing.
  optimHess <- function(par, fn, gr = NULL, ..., control = list()) NULL

  #' The function optimize searches the interval from lower to upper for a minimum or maximum of the function f with respect to its first argument.
  optimise <- function(f, interval, ..., lower = min(interval), upper = max(interval), maximum = FALSE, tol = .Machine$double.eps^0.25) NULL

  #' The function optimize searches the interval from lower to upper for a minimum or maximum of the function f with respect to its first argument.
  optimize <- function(f, interval, ..., lower = min(interval), upper = max(interval), maximum = FALSE, tol = .Machine$double.eps^0.25) NULL

  #' Theses functions return the order (index) or the "label" attribute for the leaves in a dendrogram. These indices can then be used to access the appropriate components of any additional data.
  order.dendrogram <- function(x) NULL

  #' Given a set of p-values, returns p-values adjusted using one of several methods.
  p.adjust <- function(p, method = p.adjust.methods, n = length(p)) NULL

  #' The function acf computes (and by default plots) estimates of the autocovariance or autocorrelation function. Function pacf is the function used for the partial autocorrelations. Function ccf computes the cross-correlation or cross-covariance of two univariate series.
  pacf <- function(x, lag.max, plot, na.action, ...) NULL

  #' The function acf computes (and by default plots) estimates of the autocovariance or autocorrelation function. Function pacf is the function used for the partial autocorrelations. Function ccf computes the cross-correlation or cross-covariance of two univariate series.
  pacf <- function(x, lag.max = NULL, plot = TRUE, na.action = na.fail, ...) NULL

  #' Combines two vectors into an object of class "Pair".
  Pair <- function(x, y) NULL

  #' Calculate pairwise comparisons between pairs of proportions with correction for multiple testing
  pairwise.prop.test <- function(x, n, p.adjust.method = p.adjust.methods, ...) NULL

  #' Calculate pairwise comparisons between group levels with corrections for multiple testing
  pairwise.t.test <- function(x, g, p.adjust.method = p.adjust.methods, pool.sd = !paired, paired = FALSE, alternative = c("two.sided", "less", "greater"), ...) NULL

  #' Creates table of p values for pairwise comparisons with corrections for multiple testing.
  pairwise.table <- function(compare.levels, level.names, p.adjust.method) NULL

  #' Calculate pairwise comparisons between group levels with corrections for multiple testing.
  pairwise.wilcox.test <- function(x, g, p.adjust.method = p.adjust.methods, paired = FALSE, ...) NULL

  #' Computes answers to a generalised birthday paradox problem. pbirthday computes the probability of a coincidence and qbirthday computes the smallest number of observations needed to have at least a specified probability of coincidence.
  pbirthday <- function(n, classes = 365, coincident = 2) NULL

  #' Plotting method for objects of class "spec". For multivariate time series it plots the marginal spectra of the series or pairs plots of the coherency and phase of the cross-spectra.
  plot.spec.coherency <- function(x, ci = 0.95, xlab = "frequency", ylab = "squared coherency", ylim = c(0, 1), type = "l", main = NULL, ci.col = "blue", ci.lty = 3, ...) NULL

  #' Family objects provide a convenient way to specify the details of the models used by functions such as glm. See the documentation for glm for the details on how such model fitting takes place.
  poisson <- function(link = "log") NULL

  #' Performs an exact test of a simple null hypothesis about the rate parameter in Poisson distribution, or for the ratio between two rate parameters.
  poisson.test <- function(x, T = 1, r = 1, alternative = c("two.sided", "less", "greater"), conf.level = 0.95) NULL

  #' Returns or evaluates orthogonal polynomials of degree 1 to degree over the specified set of points x: these are all orthogonal to the constant polynomial of degree 0. Alternatively, evaluate raw polynomials.
  poly <- function(x, ..., degree = 1, coefs = NULL, raw = FALSE, simple = FALSE) NULL

  #' Creates a link object based on the link function \eta = \mu ^ \lambda.
  power <- function(lambda = 1) NULL

  #' Compute power of test or determine parameters to obtain target power.
  power.anova.test <- function(groups = NULL, n = NULL, between.var = NULL, within.var = NULL, sig.level = 0.05, power = NULL) NULL

  #' Compute the power of the two-sample test for proportions, or determine parameters to obtain a target power.
  power.prop.test <- function(n = NULL, p1 = NULL, p2 = NULL, sig.level = 0.05, power = NULL, alternative = c("two.sided", "one.sided"), strict = FALSE, tol = .Machine$double.eps^0.25) NULL

  #' Compute the power of the one- or two- sample t test, or determine parameters to obtain a target power.
  power.t.test <- function(n = NULL, delta = NULL, sd = 1, sig.level = 0.05, power = NULL, type = c("two.sample", "one.sample", "paired"), alternative = c("two.sided", "one.sided"), strict = FALSE, tol = .Machine$double.eps^0.25) NULL

  #' Computes the Phillips-Perron test for the null hypothesis that x has a unit root against a stationary alternative.
  PP.test <- function(x, lshort = TRUE) NULL

  #' Generates the sequence of probability points (1:m - a)/(m + (1-a)-a) where m is either n, if length(n)==1, or length(n).
  ppoints <- function(n, a = if(n <= 10) 3/8 else 1/2) NULL

  #' Fit a projection pursuit regression model.
  ppr <- function(x, ...) NULL

  #' Fit a projection pursuit regression model.
  ppr <- function(formula, data, weights, subset, na.action, contrasts = NULL, ..., model = FALSE) NULL

  #' Fit a projection pursuit regression model.
  ppr <- function(x, y, weights = rep(1, n), ww = rep(1, q), nterms, max.terms = nterms, optlevel = 2, sm.method = c("supsmu", "spline", "gcvspline"), bass = 0, span = 0, df = 5, gcvpen = 1, trace = FALSE, ...) NULL

  #' Performs a principal components analysis on the given data matrix and returns the results as an object of class prcomp.
  prcomp <- function(x, ...) NULL

  #' Performs a principal components analysis on the given data matrix and returns the results as an object of class prcomp.
  prcomp <- function(formula, data = NULL, subset, na.action, ...) NULL

  #' Performs a principal components analysis on the given data matrix and returns the results as an object of class prcomp.
  prcomp <- function(x, retx = TRUE, center = TRUE, scale. = FALSE, tol = NULL, rank. = NULL, ...) NULL

  #' Compute an object to be used for plots relating to the given model object.
  preplot <- function(object, ...) NULL

  #' princomp performs a principal components analysis on the given numeric data matrix and returns the results as an object of class princomp.
  princomp <- function(x, ...) NULL

  #' princomp performs a principal components analysis on the given numeric data matrix and returns the results as an object of class princomp.
  princomp <- function(formula, data = NULL, subset, na.action, ...) NULL

  #' princomp performs a principal components analysis on the given numeric data matrix and returns the results as an object of class princomp.
  princomp <- function(x, cor = FALSE, scores = TRUE, covmat = NULL, subset = rep_len(TRUE, nrow(as.matrix(x))), fix_sign = TRUE, ...) NULL

  #' Utility function to be used in higher-level print methods, such as those for summary.lm, summary.glm and anova. The goal is to provide a flexible interface with smart defaults such that often, only x needs to be specified.
  printCoefmat <- function(x, digits = max(3, getOption("digits") - 2), signif.stars = getOption("show.signif.stars"), signif.legend = signif.stars, dig.tst = max(1, min(5, digits - 1)), cs.ind = 1L:k, tst.ind = k + 1L, zap.ind = integer(), P.values = NULL, has.Pvalue = nc >= 4L && length(cn <- colnames(x)) && substr(cn[nc], 1L, 3L) %in% c("Pr(", "p-v"), eps.Pvalue = .Machine$double.eps, na.print = "NA", quote = FALSE, right = TRUE, ...) NULL

  #' Investigates the behavior of the objective function near the solution represented by fitted.
  profile <- function(fitted, ...) NULL

  #' proj returns a matrix or list of matrices giving the projections of the data onto the terms of a linear model. It is most frequently used for aov models.
  proj <- function(object, ...) NULL

  #' proj returns a matrix or list of matrices giving the projections of the data onto the terms of a linear model. It is most frequently used for aov models.
  proj <- function(object, onedf = FALSE, unweighted.scale = FALSE, ...) NULL

  #' proj returns a matrix or list of matrices giving the projections of the data onto the terms of a linear model. It is most frequently used for aov models.
  proj <- function(object, onedf = TRUE, ...) NULL

  #' These functions ‘rotate’ loading matrices in factor analysis.
  promax <- function(x, m = 4) NULL

  #' prop.test can be used for testing the null that the proportions (probabilities of success) in several groups are the same, or that they equal certain given values.
  prop.test <- function(x, n, p = NULL, alternative = c("two.sided", "less", "greater"), conf.level = 0.95, correct = TRUE) NULL

  #' Performs chi-squared test for trend in proportions, i.e., a test asymptotically optimal for local alternatives where the log odds vary in proportion with score. By default, score is chosen as the group numbers.
  prop.trend.test <- function(x, n, score = seq_along(x)) NULL

  #' Computes answers to a generalised birthday paradox problem. pbirthday computes the probability of a coincidence and qbirthday computes the smallest number of observations needed to have at least a specified probability of coincidence.
  qbirthday <- function(prob = 0.5, classes = 365, coincident = 2) NULL

  #' qqnorm is a generic function the default method of which produces a normal QQ plot of the values in y. qqline adds a line to a “theoretical”, by default normal, quantile-quantile plot which passes through the probs quantiles, by default the first and third quartiles.
  qqline <- function(y, datax = FALSE, distribution = qnorm, probs = c(0.25, 0.75), qtype = 7, ...) NULL

  #' qqnorm is a generic function the default method of which produces a normal QQ plot of the values in y. qqline adds a line to a “theoretical”, by default normal, quantile-quantile plot which passes through the probs quantiles, by default the first and third quartiles.
  qqnorm <- function(y, ...) NULL

  #' qqnorm is a generic function the default method of which produces a normal QQ plot of the values in y. qqline adds a line to a “theoretical”, by default normal, quantile-quantile plot which passes through the probs quantiles, by default the first and third quartiles.
  qqnorm <- function(y, ylim, main = "Normal Q-Q Plot", xlab = "Theoretical Quantiles", ylab = "Sample Quantiles", plot.it = TRUE, datax = FALSE, ...) NULL

  #' qqnorm is a generic function the default method of which produces a normal QQ plot of the values in y. qqline adds a line to a “theoretical”, by default normal, quantile-quantile plot which passes through the probs quantiles, by default the first and third quartiles.
  qqplot <- function(x, y, plot.it = TRUE, xlab = deparse1(substitute(x)), ylab = deparse1(substitute(y)), ..., conf.level = NULL, conf.args = list(exact = NULL, simulate.p.value = FALSE, B = 2000, col = NA, border = NULL)) NULL

  #' Performs a Quade test with unreplicated blocked data.
  quade.test <- function(y, ...) NULL

  #' Performs a Quade test with unreplicated blocked data.
  quade.test <- function(y, groups, blocks, ...) NULL

  #' Performs a Quade test with unreplicated blocked data.
  quade.test <- function(formula, data, subset, na.action, ...) NULL

  #' The generic function quantile produces sample quantiles corresponding to the given probabilities. The smallest observation corresponds to a probability of 0 and the largest to a probability of 1.
  quantile <- function(x, ...) NULL

  #' The generic function quantile produces sample quantiles corresponding to the given probabilities. The smallest observation corresponds to a probability of 0 and the largest to a probability of 1.
  quantile <- function(x, probs = seq(0, 1, 0.25), na.rm = FALSE, names = TRUE, type = 7, digits = 7, ...) NULL

  #' Family objects provide a convenient way to specify the details of the models used by functions such as glm. See the documentation for glm for the details on how such model fitting takes place.
  quasi <- function(link = "identity", variance = "constant") NULL

  #' Family objects provide a convenient way to specify the details of the models used by functions such as glm. See the documentation for glm for the details on how such model fitting takes place.
  quasibinomial <- function(link = "logit") NULL

  #' Family objects provide a convenient way to specify the details of the models used by functions such as glm. See the documentation for glm for the details on how such model fitting takes place.
  quasipoisson <- function(link = "log") NULL

  #' Generate random 2-way tables with given marginals using Patefield's algorithm.
  r2dtable <- function(n, r, c) NULL

  #' Read, write and coerce ‘flat’ (contingency) tables, aka ftables.
  read.ftable <- function(file, sep = "", quote = "\"", row.var.names, col.vars, skip = 0) NULL

  #' Draws rectangles around the branches of a dendrogram highlighting the corresponding clusters. First the dendrogram is cut at a certain level, then a rectangle is drawn around selected branches.
  rect.hclust <- function(tree, k = NULL, which = NULL, x = NULL, h = NULL, border = 2, cluster = NULL) NULL

  #' delete.response returns a terms object for the same model but with no response variable.
  reformulate <- function(termlabels, response = NULL, intercept = TRUE, env = parent.frame()) NULL

  #' The levels of a factor are re-ordered so that the level specified by ref is first and the others are moved down. This is useful for contr.treatment contrasts which take the first level as the reference.
  relevel <- function(x, ref, ...) NULL

  #' reorder is a generic function. The "default" method treats its first argument as a categorical variable, and reorders its levels based on the values of a second variable, usually numeric.
  reorder <- function(x, ...) NULL

  #' reorder is a generic function. The "default" method treats its first argument as a categorical variable, and reorders its levels based on the values of a second variable, usually numeric.
  reorder <- function(x, X, FUN = mean, ..., order = is.ordered(x), decreasing = FALSE) NULL

  #' Returns a vector or a list of the number of replicates for each term in the formula.
  replications <- function(formula, data = NULL, na.action) NULL

  #' This function reshapes a data frame between ‘wide’ format (with repeated measurements in separate columns of the same row) and ‘long’ format (with the repeated measurements in separate rows).
  reshape <- function(data, varying = NULL, v.names = NULL, timevar = "time", idvar = "id", ids = 1:NROW(data), times = seq_along(varying[[1]]), drop = NULL, direction, new.row.names = NULL, sep = ".", split = if (sep == "") { list(regexp = "[A-Za-z][0-9]", include = TRUE) } else { list(regexp = sep, include = FALSE, fixed = TRUE)} ) NULL

  #' residuals is a generic function which extracts model residuals from objects returned by modeling functions.
  resid <- function(object, ...) NULL

  #' residuals is a generic function which extracts model residuals from objects returned by modeling functions.
  residuals <- function(object, ...) NULL

  #' This suite of functions can be used to compute some of the regression (leave-one-out deletion) diagnostics for linear and generalized linear models discussed in Belsley, Kuh and Welsch (1980), Cook and Weisberg (1982), etc.
  rstandard <- function(model, ...) NULL

  #' This suite of functions can be used to compute some of the regression (leave-one-out deletion) diagnostics for linear and generalized linear models discussed in Belsley, Kuh and Welsch (1980), Cook and Weisberg (1982), etc.
  rstandard <- function(model, infl = lm.influence(model, do.coef = FALSE), sd = sqrt(deviance(model)/df.residual(model)), type = c("sd.1", "predictive"), ...) NULL

  #' This suite of functions can be used to compute some of the regression (leave-one-out deletion) diagnostics for linear and generalized linear models discussed in Belsley, Kuh and Welsch (1980), Cook and Weisberg (1982), etc.
  rstandard <- function(model, infl = influence(model, do.coef = FALSE), type = c("deviance", "pearson"), ...) NULL

  #' This suite of functions can be used to compute some of the regression (leave-one-out deletion) diagnostics for linear and generalized linear models discussed in Belsley, Kuh and Welsch (1980), Cook and Weisberg (1982), etc.
  rstudent <- function(model, ...) NULL

  #' This suite of functions can be used to compute some of the regression (leave-one-out deletion) diagnostics for linear and generalized linear models discussed in Belsley, Kuh and Welsch (1980), Cook and Weisberg (1982), etc.
  rstudent <- function(model, infl = lm.influence(model, do.coef = FALSE), res = infl$wt.res, ...) NULL

  #' This suite of functions can be used to compute some of the regression (leave-one-out deletion) diagnostics for linear and generalized linear models discussed in Belsley, Kuh and Welsch (1980), Cook and Weisberg (1982), etc.
  rstudent <- function(model, infl = influence(model, do.coef = FALSE), ...) NULL

  #' Compute running medians of odd span. This is the ‘most robust’ scatter plot smoothing possible. For efficiency (and historical reason), you can use one of two different algorithms giving identical results.
  runmed <- function(x, k, endrule = c("median", "keep", "constant"), algorithm = NULL, na.action = c("+Big_alternate", "-Big_alternate", "na.omit", "fail"), print.level = 0) NULL

  #' Generate n random matrices, distributed according to the Wishart distribution with parameters Sigma and df, W_p(\Sigma, m),\ m=\code{df},\ \Sigma=\code{Sigma}.
  rWishart <- function(n, df, Sigma) NULL

  #' Plot and add a smooth curve computed by loess to a scatter plot.
  scatter.smooth <- function(x, y = NULL, span = 2/3, degree = 1, family = c("symmetric", "gaussian"), xlab = NULL, ylab = NULL, ylim = range(y, pred$y, na.rm = TRUE), evaluation = 50, ..., lpars = list()) NULL

  #' screeplot.default plots the variances against the number of the principal component. This is also the plot method for classes "princomp" and "prcomp".
  screeplot <- function(x, ...) NULL

  #' screeplot.default plots the variances against the number of the principal component. This is also the plot method for classes "princomp" and "prcomp".
  screeplot <- function(x, npcs = min(10, length(x$sdev)), type = c("barplot", "lines"), main = deparse1(substitute(x)), ...) NULL

  #' This function computes the standard deviation of the values in x. If na.rm is TRUE then missing values are removed before computation proceeds.
  sd <- function(x, na.rm = FALSE) NULL

  #' Returns the standard errors for one or more contrasts in an aov object.
  se.contrast <- function(object, ...) NULL

  #' Returns the standard errors for one or more contrasts in an aov object.
  se.contrast <- function(object, contrast.obj, coef = contr.helmert(ncol(contrast))[, 1], data = NULL, ...) NULL

  #' Construct self-starting nonlinear models to be used in nls, etc. Via function initial to compute approximate parameter values from data, such models are “self-starting”, i.e., do not need a start argument in, e.g., nls().
  selfStart <- function(model, initial, parameters, template) NULL

  #' This is a convenience function that sets the names on an object and returns the object. It is most useful at the end of a function definition where one is creating the object to be returned and would prefer not to store it under a name just so the names can be assigned.
  setNames <- function(object = nm, nm) NULL

  #' Performs the Shapiro-Wilk test of normality.
  shapiro.test <- function(x) NULL

  #' Extract the estimated standard deviation of the errors, the “residual standard deviation” (misnamed also “residual standard error”, e.g., in summary.lm()'s output, from a fitted model).
  sigma <- function(object, ...) NULL

  #' Extract the estimated standard deviation of the errors, the “residual standard deviation” (misnamed also “residual standard error”, e.g., in summary.lm()'s output, from a fitted model).
  sigma <- function(object, use.fallback = TRUE, ...) NULL

  #' Simulate one or more responses from the distribution corresponding to a fitted model object.
  simulate <- function(object, nsim = 1, seed = NULL, ...) NULL

  #' Tukey's smoothers, 3RS3R, 3RSS, 3R, etc.
  smooth <- function(x, kind = c("3RS3R", "3RSS", "3RSR", "3R", "3", "S"), twiceit = FALSE, endrule = c("Tukey", "copy"), do.ends = FALSE) NULL

  #' Fits a cubic smoothing spline to the supplied data.
  smooth.spline <- function(x, y = NULL, w = NULL, df, spar = NULL, lambda = NULL, cv = FALSE, all.knots = FALSE, nknots = .nknots.smspl, keep.data = TRUE, df.offset = 0, penalty = 1, control.spar = list(), tol = 1e-6 * IQR(x), keep.stuff = FALSE) NULL

  #' Smooth end points of a vector y using subsequently smaller medians and Tukey's end point rule at the very end. (of odd span),
  smoothEnds <- function(y, k = 3) NULL

  #' This is a constructor function for the class of sortedXyData objects. These objects are mostly used in the initial function for a self-starting nonlinear regression model, which will be of the selfStart class.
  sortedXyData <- function(x, y, data) NULL

  #' Fits an AR model to x (or uses the existing fit) and computes (and by default plots) the spectral density of the fitted model.
  spec.ar <- function(x, n.freq, order = NULL, plot = TRUE, na.action = na.fail, method = "yule-walker", ...) NULL

  #' spec.pgram calculates the periodogram using a fast Fourier transform, and optionally smooths the result with a series of modified Daniell smoothers (moving averages giving half weight to the end values).
  spec.pgram <- function(x, spans = NULL, kernel, taper = 0.1, pad = 0, fast = TRUE, demean = FALSE, detrend = TRUE, plot = TRUE, na.action = na.fail, ...) NULL

  #' Apply a cosine-bell taper to a time series.
  spec.taper <- function(x, p = 0.1) NULL

  #' The spectrum function estimates the spectral density of a time series.
  spectrum <- function(x, ..., method = c("pgram", "ar")) NULL

  #' Perform cubic (or Hermite) spline interpolation of given data points, returning either a list of points obtained by the interpolation or a function performing the interpolation.
  spline <- function(x, y = NULL, n = 3*length(x), method = "fmm", xmin = min(x), xmax = max(x), xout, ties = mean) NULL

  #' Perform cubic (or Hermite) spline interpolation of given data points, returning either a list of points obtained by the interpolation or a function performing the interpolation.
  splinefun <- function(x, y = NULL, method = c("fmm", "periodic", "natural", "monoH.FC", "hyman"), ties = mean) NULL

  #' Perform cubic (or Hermite) spline interpolation of given data points, returning either a list of points obtained by the interpolation or a function performing the interpolation.
  splinefunH <- function(x, y, m) NULL

  #' This selfStart model evaluates the asymptotic regression function and its gradient. It has an initial attribute that will evaluate initial estimates of the parameters Asym, R0, and lrc for a given set of data.
  SSasymp <- function(input, Asym, R0, lrc) NULL

  #' This selfStart model evaluates an alternative parametrization of the asymptotic regression function and the gradient with respect to those parameters. It has an initial attribute that creates initial estimates of the parameters Asym, lrc, and c0.
  SSasympOff <- function(input, Asym, lrc, c0) NULL

  #' This selfStart model evaluates the asymptotic regression function through the origin and its gradient. It has an initial attribute that will evaluate initial estimates of the parameters Asym and lrc for a given set of data.
  SSasympOrig <- function(input, Asym, lrc) NULL

  #' This selfStart model evaluates the biexponential model function and its gradient. It has an initial attribute that creates initial estimates of the parameters A1, lrc1, A2, and lrc2.
  SSbiexp <- function(input, A1, lrc1, A2, lrc2) NULL

  #' Functions to compute matrix of residual sums of squares and products, or the estimated variance matrix for multivariate linear models.
  SSD <- function(object, ...) NULL

  #' This selfStart model evaluates the first-order compartment function and its gradient. It has an initial attribute that creates initial estimates of the parameters lKe, lKa, and lCl.
  SSfol <- function(Dose, input, lKe, lKa, lCl) NULL

  #' This selfStart model evaluates the four-parameter logistic function and its gradient. It has an initial attribute computing initial estimates of the parameters A, B, xmid, and scal for a given set of data.
  SSfpl <- function(input, A, B, xmid, scal) NULL

  #' This selfStart model evaluates the Gompertz growth model and its gradient. It has an initial attribute that creates initial estimates of the parameters Asym, b2, and b3.
  SSgompertz <- function(x, Asym, b2, b3) NULL

  #' This selfStart model evaluates the logistic function and its gradient. It has an initial attribute that creates initial estimates of the parameters Asym, xmid, and scal. In R 3.4.2 and earlier, that init function failed when min(input) was exactly zero.
  SSlogis <- function(input, Asym, xmid, scal) NULL

  #' This selfStart model evaluates the Michaelis-Menten model and its gradient. It has an initial attribute that will evaluate initial estimates of the parameters Vm and K
  SSmicmen <- function(input, Vm, K) NULL

  #' This selfStart model evaluates the Weibull model for growth curve data and its gradient. It has an initial attribute that will evaluate initial estimates of the parameters Asym, Drop, lrc, and pwr for a given set of data.
  SSweibull <- function(x, Asym, Drop, lrc, pwr) NULL

  #' Extract and encode the times the first and last observations were taken. Provided only for compatibility with S version 2.
  start <- function(x, ...) NULL

  #' This is a utility function, used in lm and glm methods for anova(..., test != NULL) and should not be used by the average user.
  stat.anova <- function(table, test = c("Rao","LRT", "Chisq", "F", "Cp"), scale, df.scale, n) NULL

  #' Select a formula-based model by AIC.
  step <- function(object, scope, scale = 0, direction = c("both", "backward", "forward"), trace = 1, keep = NULL, steps = 1000, k = 2, ...) NULL

  #' Given the vectors (x_1, \ldots, x_n) and (y_0,y_1,\ldots, y_n) (one value more!), stepfun(x, y, ...) returns an interpolating ‘step’ function, say fn. I.e., fn(t) = c_i (constant) for t \in (x_i, x_{i+1}) and at the abscissa values, if (by default) right = FALSE, fn(x_i) = y_i and for right = TRUE, fn(x_i) = y_{i-1}, for i=1,\ldots,n.
  stepfun <- function(x, y, f = as.numeric(right), ties = "ordered", right = FALSE) NULL

  #' Decompose a time series into seasonal, trend and irregular components using loess, acronym STL.
  stl <- function(x, s.window, s.degree = 0, t.window = NULL, t.degree = 1, l.window = nextodd(period), l.degree = t.degree, s.jump = ceiling(s.window/10), t.jump = ceiling(t.window/10), l.jump = ceiling(l.window/10), robust = FALSE, inner = if(robust) 1 else 2, outer = if(robust) 15 else 0, na.action = na.fail) NULL

  #' Fit a structural model for a time series by maximum likelihood.
  StructTS <- function(x, type = c("level", "trend", "BSM"), init = NULL, fixed = NULL, optim.control = NULL) NULL

  #' Smooth the (x, y) values by Friedman's ‘super smoother’.
  supsmu <- function(x, y, wt =, span = "cv", periodic = FALSE, bass = 0, trace = FALSE) NULL

  #' Symbolically encode a given numeric or logical vector or array. Particularly useful for visualization of structured matrices, e.g., correlation, sparse, or logical ones.
  symnum <- function(x, cutpoints = c(0.3, 0.6, 0.8, 0.9, 0.95), symbols = if(numeric.x) c(" ", ".", ",", "+", "*", "B") else c(".", "|"), legend = length(symbols) >= 3, na = "?", eps = 1e-5, numeric.x = is.numeric(x), corr = missing(cutpoints) && numeric.x, show.max = if(corr) "1", show.min = NULL, abbr.colnames = has.colnames, lower.triangular = corr && is.numeric(x) && is.matrix(x), diag.lower.tri = corr && !is.null(show.max)) NULL

  #' Performs one and two sample t-tests on vectors of data.
  t.test <- function(x, ...) NULL

  #' Performs one and two sample t-tests on vectors of data.
  t.test <- function(x, y = NULL, alternative = c("two.sided", "less", "greater"), mu = 0, paired = FALSE, var.equal = FALSE, conf.level = 0.95, ...) NULL

  #' Performs one and two sample t-tests on vectors of data.
  t.test <- function(formula, data, subset, na.action = na.pass, ...) NULL

  #' Plots regression terms against their predictors, optionally with standard errors and partial residuals added.
  termplot <- function(model, data = NULL, envir = environment(formula(model)), partial.resid = FALSE, rug = FALSE, terms = NULL, se = FALSE, xlabs = NULL, ylabs = NULL, main = NULL, col.term = 2, lwd.term = 1.5, col.se = "orange", lty.se = 2, lwd.se = 1, col.res = "gray", cex = 1, pch = par("pch"), col.smth = "darkred", lty.smth = 2, span.smth = 2/3, ask = dev.interactive() && nb.fig < n.tms, use.factor.levels = TRUE, smooth = NULL, ylim = "common", plot = TRUE, transform.x = FALSE, ...) NULL

  #' The function terms is a generic function which can be used to extract terms objects from various kinds of R data objects.
  terms <- function(x, ...) NULL

  #' time creates the vector of times at which a time series was sampled.
  time <- function(x, ...) NULL

  #' time creates the vector of times at which a time series was sampled.
  time <- function(x, offset = 0, ts.eps = getOption("ts.eps"), ...) NULL

  #' In its simplest use, toeplitz() forms a symmetric Toeplitz matrix given its first column (or row). For the general case, asymmetric and non-square Toeplitz matrices are formed either by specifying the first column and row separately,
  toeplitz2 <- function(x, nrow = length(x) +1 - ncol, ncol = length(x) +1 - nrow) NULL

  #' The function ts is used to create time-series objects.
  ts <- function(data = NA, start = 1, end = numeric(), frequency = 1, deltat = 1, ts.eps = getOption("ts.eps"), class = if(nseries > 1) c("mts", "ts", "matrix", "array") else "ts", names = ) NULL

  #' Bind time series which have a common frequency. ts.union pads with NAs to the total time coverage, ts.intersect restricts to the time covered by all the series.
  ts.intersect <- function(..., dframe = FALSE) NULL

  #' Plot several time series on a common plot. Unlike plot.ts the series can have a different time bases, but they should have the same frequency.
  ts.plot <- function(..., gpars = list()) NULL

  #' Bind time series which have a common frequency. ts.union pads with NAs to the total time coverage, ts.intersect restricts to the time covered by all the series.
  ts.union <- function(..., dframe = FALSE) NULL

  #' A generic function to plot time-series diagnostics.
  tsdiag <- function(object, gof.lag, ...) NULL

  #' tsp returns the tsp attribute (or NULL). It is included for compatibility with S version 2. tsp<- sets the tsp attribute. hasTsp ensures x has a tsp attribute, by adding one if needed.
  tsp <- function(x) NULL

  #' Performs fixed-interval smoothing on a univariate time series via a state-space model. Fixed-interval smoothing gives the best estimate of the state at each time point based on the whole observed series.
  tsSmooth <- function(object, ...) NULL

  #' Create a set of confidence intervals on the differences between the means of the levels of a factor with the specified family-wise probability of coverage. The intervals are based on the Studentized range statistic, Tukey's ‘Honest Significant Difference’ method.
  TukeyHSD <- function(x, which, ordered = FALSE, conf.level = 0.95, ...) NULL

  #' The function uniroot searches the interval from lower to upper for a root (i.e., zero) of the function f with respect to its first argument.
  uniroot <- function(f, interval, ..., lower = min(interval), upper = max(interval), f.lower = f(lower, ...), f.upper = f(upper, ...), extendInt = c("no", "yes", "downX", "upX"), check.conv = FALSE, tol = .Machine$double.eps^0.25, maxiter = 1000, trace = 0) NULL

  #' update will update and (by default) re-fit a model. It does this by extracting the call stored in the object, updating the call and (by default) evaluating that call. Sometimes it is useful to call update with only one argument, for example if the data frame has been corrected.
  update <- function(object, ...) NULL

  #' update will update and (by default) re-fit a model. It does this by extracting the call stored in the object, updating the call and (by default) evaluating that call. Sometimes it is useful to call update with only one argument, for example if the data frame has been corrected.
  update <- function(object, formula., ..., evaluate = TRUE) NULL

  #' var, cov and cor compute the variance of x and the covariance or correlation of x and y if these are vectors. If x and y are matrices then the covariances (or correlations) between the columns of x and the columns of y are computed.
  var <- function(x, y = NULL, na.rm = FALSE, use) NULL

  #' Performs an F test to compare the variances of two samples from normal populations.
  var.test <- function(x, ...) NULL

  #' Performs an F test to compare the variances of two samples from normal populations.
  var.test <- function(x, y, ratio = 1, alternative = c("two.sided", "less", "greater"), conf.level = 0.95, ...) NULL

  #' Performs an F test to compare the variances of two samples from normal populations.
  var.test <- function(formula, data, subset, na.action, ...) NULL

  #' Simple utilities returning (non-missing) case names, and (non-eliminated) variable names.
  variable.names <- function(object, ...) NULL

  #' Simple utilities returning (non-missing) case names, and (non-eliminated) variable names.
  variable.names <- function(object, full = FALSE, ...) NULL

  #' These functions ‘rotate’ loading matrices in factor analysis.
  varimax <- function(x, normalize = TRUE, eps = 1e-5) NULL

  #' Returns the variance-covariance matrix of the main parameters of a fitted model object. The “main” parameters of model correspond to those returned by coef, and typically do not contain a nuisance scale parameter (sigma).
  vcov <- function(object, ...) NULL

  #' Returns the variance-covariance matrix of the main parameters of a fitted model object. The “main” parameters of model correspond to those returned by coef, and typically do not contain a nuisance scale parameter (sigma).
  vcov <- function(object, complete = TRUE, ...) NULL

  #' Returns the variance-covariance matrix of the main parameters of a fitted model object. The “main” parameters of model correspond to those returned by coef, and typically do not contain a nuisance scale parameter (sigma).
  vcov <- function(object, complete = FALSE, ...) NULL

  #' Compute a weighted mean.
  weighted.mean <- function(x, w, ...) NULL

  #' Compute a weighted mean.
  weighted.mean <- function(x, w, ..., na.rm = FALSE) NULL

  #' Computed weighted residuals from a linear model fit.
  weighted.residuals <- function(obj, drop0 = TRUE) NULL

  #' weights is a generic function which extracts fitting weights from objects returned by modeling functions.
  weights <- function(object, ...) NULL

  #' Performs one- and two-sample Wilcoxon tests on vectors of data; the latter is also known as ‘Mann-Whitney’ test.
  wilcox.test <- function(x, ...) NULL

  #' Performs one- and two-sample Wilcoxon tests on vectors of data; the latter is also known as ‘Mann-Whitney’ test.
  wilcox.test <- function(x, y = NULL, alternative = c("two.sided", "less", "greater"), mu = 0, paired = FALSE, exact = NULL, correct = TRUE, conf.int = FALSE, conf.level = 0.95, tol.root = 1e-4, digits.rank = Inf, ...) NULL

  #' Performs one- and two-sample Wilcoxon tests on vectors of data; the latter is also known as ‘Mann-Whitney’ test.
  wilcox.test <- function(formula, data, subset, na.action = na.pass, ...) NULL

  #' window is a generic function which extracts the subset of the object x observed between the times start and end. If a frequency is specified, the series is then re-sampled at the new frequency.
  window <- function(x, ...) NULL

  #' window is a generic function which extracts the subset of the object x observed between the times start and end. If a frequency is specified, the series is then re-sampled at the new frequency.
  window <- function(x, start = NULL, end = NULL, frequency = NULL, deltat = NULL, extend = FALSE, ts.eps = getOption("ts.eps"), ...) NULL

  #' window is a generic function which extracts the subset of the object x observed between the times start and end. If a frequency is specified, the series is then re-sampled at the new frequency.
  window <- function(x, start, end, frequency, deltat, ...) NULL

  #' Read, write and coerce ‘flat’ (contingency) tables, aka ftables.
  write.ftable <- function(x, file = "", quote = TRUE, append = FALSE, digits = getOption("digits"), sep = " ", ...) NULL

  #' Create a contingency table (optionally a sparse matrix) from cross-classifying factors, usually contained in a data frame, using a formula interface.
  xtabs <- function(formula = ~., data = parent.frame(), subset, sparse = FALSE, na.action, na.rm = FALSE, addNA = FALSE, exclude = if(!addNA) c(NA, NaN), drop.unused.levels = FALSE) NULL
