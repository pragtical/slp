#' R standard package `compiler`. Qualify exported names with `compiler::`.
`compiler` <- new.env()

  #' These functions provide an interface to a byte code compiler for R.
  cmpfile <- function(infile, outfile, ascii = FALSE, env = .GlobalEnv, verbose = FALSE, options = NULL, version = NULL) NULL

  #' These functions provide an interface to a byte code compiler for R.
  cmpfun <- function(f, options = NULL) NULL

  #' These functions provide an interface to a byte code compiler for R.
  compile <- function(e, env = .GlobalEnv, options = NULL, srcref = NULL) NULL

  #' These functions provide an interface to a byte code compiler for R.
  compilePKGS <- function(enable) NULL

  #' These functions provide an interface to a byte code compiler for R.
  disassemble <- function(code) NULL

  #' These functions provide an interface to a byte code compiler for R.
  enableJIT <- function(level) NULL

  #' These functions provide an interface to a byte code compiler for R.
  getCompilerOption <- function(name, options) NULL

  #' These functions provide an interface to a byte code compiler for R.
  loadcmp <- function(file, envir = .GlobalEnv, chdir = FALSE) NULL

  #' These functions provide an interface to a byte code compiler for R.
  setCompilerOptions <- function(...) NULL
