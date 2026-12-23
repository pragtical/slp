#' Assemble equal-length columns into a data frame. Name arguments to choose the column names.
#' @returns data.frame
data.frame <- function(..., row.names = NULL, check.names = TRUE) NULL

#' Arrange data into rows and columns. Supply `byrow = TRUE` to fill rows first.
#' @returns matrix
matrix <- function(data = NA, nrow = 1, ncol = 1, byrow = FALSE) NULL

#' Group values without forcing them to share a type. Retrieve a named element using `$`.
#' @returns list
list <- function(...) NULL

#' Apply a function to each element and collect the results in a list.
#' @returns list
lapply <- function(X, FUN, ...) NULL

#' Apply a function elementwise and simplify the results into a vector or array when possible.
#' @returns vector
sapply <- function(X, FUN, ..., simplify = TRUE) NULL

#' Run a function over rows with `MARGIN = 1` or columns with `MARGIN = 2`.
#' @returns array
apply <- function(X, MARGIN, FUN, ...) NULL

#' Retrieve or assign element names. For data frames these are column names.
#' @returns character
names <- function(x) NULL

#' Return a matrix or data frame dimension. Check for `NULL` on objects without dimensions.
#' @returns integer
nrow <- function(x) NULL

#' Return a matrix or data frame dimension. Check for `NULL` on objects without dimensions.
#' @returns integer
ncol <- function(x) NULL

#' Generate a regular sequence. Specify either a step size or the desired number of values.
#' @returns numeric
seq <- function(from, to, by, length.out) NULL

#' Join character representations. Use `sep` within each result and `collapse` between results.
#' @returns character
paste <- function(..., sep = " ", collapse = NULL) NULL

#' Convert to a character vector using the object’s conversion method.
#' @returns character
as.character <- function(x, ...) NULL

#' Test each element for a missing value. Direct comparisons with `NA` propagate the missing value.
#' @returns logical
is.na <- function(x) NULL

#' Keep rows satisfying the expression. Use `select` to restrict the result to specific columns.
#' @returns data.frame
subset <- function(x, subset, select, ...) NULL

#' Order elements using the supplied comparison or the default ordering.
#' @returns vector
sort <- function(x, decreasing = FALSE, ...) NULL

#' Combine values into a vector. Mixed atomic types are promoted to a common type.
#' @returns vector
c <- function(..., recursive = FALSE) NULL

#' Read the length of the sequence.
#' @returns integer
length <- function(x) NULL

#' Display a representation selected by the class of the object. The value is returned invisibly.
#' @returns object
print <- function(x, ...) NULL

#' Join character representations. Use `sep` within each result and `collapse` between results.
#' @returns character
paste <- function(..., sep = ' ') NULL

#' Compute a summary statistic. Set `na.rm = TRUE` to ignore missing observations.
#' @returns numeric
mean <- function(x, ...) NULL

#' Add the supplied values. Use `na.rm = TRUE` if missing values should be skipped.
#' @returns numeric
sum <- function(..., na.rm = FALSE) NULL

#' Generate a regular sequence. Specify either a step size or the desired number of values.
#' @returns vector
seq <- function(from, to, by) NULL

#' Group values without forcing them to share a type. Retrieve a named element using `$`.
#' @returns list
list <- function(...) NULL

#' Split each string into components. The result is a list, one character vector per input string.
#' @returns list
strsplit <- function(x, split) NULL

#' Parse a comma-separated file into a data frame using the first row as column names by default.
#' @returns data.frame
read.csv <- function(file, header = TRUE, ...) NULL
