#' R standard package `splines`. Qualify exported names with `splines::`.
`splines` <- new.env()

  #' This is a generic function. Methods for this function coerce objects of given classes to vectors.
  asVector <- function(object) NULL

  #' Create a monotone inverse of a monotone natural spline.
  backSpline <- function(object) NULL

  #' Generate the B-spline basis matrix for a polynomial spline.
  bs <- function(x, df = NULL, knots = NULL, degree = 3, intercept = FALSE, Boundary.knots = range(x), warn.outside = TRUE) NULL

  #' Create an interpolation spline, either from x and y vectors (default method), or from a formula / data.frame combination (formula method).
  interpSpline <- function(obj1, obj2, bSpline = FALSE, period = NULL, ord = 4L, na.action = na.fail, sparse = FALSE) NULL

  #' Generate the B-spline basis matrix for a natural cubic spline.
  ns <- function(x, df = NULL, knots = NULL, intercept = FALSE, Boundary.knots = range(x)) NULL

  #' Create a periodic interpolation spline, either from x and y vectors, or from a formula/data.frame combination.
  periodicSpline <- function(obj1, obj2, knots, period = 2*pi, ord = 4L) NULL

  #' Create the piecewise polynomial representation of a spline object.
  polySpline <- function(object, ...) NULL

  #' Evaluate the design matrix for the B-splines defined by knots at the values in x.
  splineDesign <- function(knots, x, ord = 4, derivs, outer.ok = FALSE, sparse = FALSE) NULL

  #' Return the knot vector corresponding to a spline object.
  splineKnots <- function(object) NULL

  #' Return the order of a spline object.
  splineOrder <- function(object) NULL

  #' Create an object to represent a set of x-y pairs. The resulting object can be treated as a matrix or as a data frame or as a vector. When treated as a vector it reduces to the y component only.
  xyVector <- function(x, y) NULL
