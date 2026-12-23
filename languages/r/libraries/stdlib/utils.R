#' File interchange and data inspection utilities that ship with R.
`utils` <- new.env()

  #' Parse a comma-separated file into a data frame using the first row as column names by default.
  #' @returns data.frame
  read.csv <- function(file, header = TRUE, sep = ",", ...) NULL

  #' Export tabular data as CSV. Pass `row.names = FALSE` to avoid a leading index column.
  #' @returns NULL
  write.csv <- function(x, file, ...) NULL

  #' Preview the first rows or elements without printing the whole data set.
  #' @returns object
  head <- function(x, n = 6L, ...) NULL
