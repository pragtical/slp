#' R standard package `parallel`. Qualify exported names with `parallel::`.
`parallel` <- new.env()

  #' These are low-level support functions for the forking approach.
  children <- function(select) NULL

  #' These functions provide several ways to parallelize computations using a cluster.
  clusterApply <- function(cl = NULL, x, fun, ...) NULL

  #' Attempt to detect the number of CPU cores on the current host.
  detectCores <- function(all.tests = FALSE, logical = TRUE) NULL

  #' Creates a set of copies of R running in parallel and communicating over sockets.
  makeCluster <- function(spec, type, ...) NULL

  #' mcaffinity retrieves or sets the CPU affinity mask of the current process, i.e., the set of CPUs the process is allowed to be run on. (CPU here means logical CPU which can be CPU, core or hyperthread unit.)
  mcaffinity <- function(affinity = NULL) NULL

  #' These functions are based on forking and so are not available on Windows.
  mccollect <- function(jobs, wait = TRUE, timeout = 0, intermediate = FALSE) NULL

  #' These are low-level functions, not available on Windows, and not exported from the namespace.
  mcexit <- function(exit.code = 0L, send = NULL) NULL

  #' These are low-level functions, not available on Windows, and not exported from the namespace.
  mcfork <- function(estranged = FALSE) NULL

  #' These are low-level support functions for the forking approach.
  mckill <- function(process, signal = 2L) NULL

  #' mclapply is a parallelized version of lapply, it returns a list of the same length as X, each element of which is the result of applying FUN to the corresponding element of X.
  mclapply <- function(X, FUN, ..., mc.preschedule = TRUE, mc.set.seed = TRUE, mc.silent = FALSE, mc.cores = getOption("mc.cores", 2L), mc.cleanup = TRUE, mc.allow.recursive = TRUE, affinity.list = NULL) NULL

  #' mclapply is a parallelized version of lapply, it returns a list of the same length as X, each element of which is the result of applying FUN to the corresponding element of X.
  mcMap <- function(f, ...) NULL

  #' mclapply is a parallelized version of lapply, it returns a list of the same length as X, each element of which is the result of applying FUN to the corresponding element of X.
  mcmapply <- function(FUN, ..., MoreArgs = NULL, SIMPLIFY = TRUE, USE.NAMES = TRUE, mc.preschedule = TRUE, mc.set.seed = TRUE, mc.silent = FALSE, mc.cores = getOption("mc.cores", 2L), mc.cleanup = TRUE, affinity.list = NULL) NULL

  #' These functions are based on forking and so are not available on Windows.
  mcparallel <- function(expr, name, mc.set.seed = TRUE, silent = FALSE, mc.affinity = NULL, mc.interactive = FALSE, detached = FALSE) NULL

  #' pvec parallelizes the execution of a function on vector elements by splitting the vector and submitting each part to one core. The function must be a vectorized map, i.e. it takes a vector input and creates a vector output of exactly the same length as the input which doesn't depend on the partition of the vector.
  pvec <- function(v, FUN, ..., mc.set.seed = TRUE, mc.silent = FALSE, mc.cores = getOption("mc.cores", 2L), mc.cleanup = TRUE) NULL

  #' These are low-level support functions for the forking approach.
  readChild <- function(child) NULL

  #' These are low-level support functions for the forking approach.
  readChildren <- function(timeout = 0) NULL

  #' These are low-level support functions for the forking approach.
  selectChildren <- function(children = NULL, timeout = 0) NULL

  #' These are low-level support functions for the forking approach.
  sendChildStdin <- function(child, what) NULL

  #' These are low-level support functions for the forking approach.
  sendMaster <- function(what, raw.asis = TRUE) NULL

  #' This divides up 1:nx into ncl lists of approximately equal size, as a way to allocate tasks to nodes in a cluster.
  splitIndices <- function(nx, ncl) NULL
