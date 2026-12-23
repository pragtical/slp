#' ... and ..1, ..2 etc are used to refer to arguments passed down from a calling function. These (and the following) can only be used inside a function which has ... among its formal arguments.
...elt <- function(n) NULL

#' ... and ..1, ..2 etc are used to refer to arguments passed down from a calling function. These (and the following) can only be used inside a function which has ... among its formal arguments.
...length <- function() NULL

#' ... and ..1, ..2 etc are used to refer to arguments passed down from a calling function. These (and the following) can only be used inside a function which has ... among its formal arguments.
...names <- function() NULL

#' Bin a numeric vector and return integer codes for the binning.
.bincode <- function(x, breaks, right = TRUE, include.lowest = FALSE) NULL

#' R possesses a simple generic function mechanism which can be used for an object-oriented style of programming. Method dispatch takes place based on the class of the first argument to the generic function.
.class2 <- function(x) NULL

#' Returns a matrix of integers indicating their column number in a matrix-like object, or a factor of column labels.
.col <- function(dim) NULL

#' A call to trace allows you to insert debugging code (e.g., a call to browser or recover) at chosen places in any function. A call to untrace cancels the tracing. Specified methods can be traced the same way, without tracing all calls to the generic function. Trace code (tracer) can be any R expression. Tracing can be temporarily turned on or off globally by calling tracingState.
.doTrace <- function(expr, msg) NULL

#' Load the specified file of compiled code if it has not been loaded already, or unloads it.
.dynLibs <- function(new) NULL

#' formatC() formats numbers individually and flexibly using C style format specifications.
.format.zeros <- function(x, zero.print, nx = suppressWarnings(as.numeric(x)), replace = FALSE, warn.non.fitting = TRUE) NULL

#' These functions provide a mechanism for handling unusual conditions, including errors and warnings.
.handleSimpleError <- function(h, msg, call) NULL

#' These functions are for working with source files and more generally with “source references” ("srcref"), i.e., references to source code. The resulting data is used for printing and source level debugging, and is typically available in interactive R sessions, namely when options(keep.source = TRUE).
.isOpen <- function(srcfile) NULL

#' The condition number of a regular (square) matrix is the product of the norm of the matrix and the norm of its inverse (or pseudo-inverse), and hence depends on the kind of matrix-norm.
.kappa_tri <- function(z, exact = FALSE, LINPACK = TRUE, norm = NULL, uplo = "U", ...) NULL

#' Packages can supply functions to be called when loaded, attached, detached or unloaded.
.Last.lib <- function(libpath) NULL

#' Generate a diagnostic message from its arguments.
.makeMessage <- function(..., domain = NULL, appendLF = FALSE) NULL

#' mapply is a multivariate version of sapply. mapply applies FUN to the first elements of each ... argument, the second elements, the third elements, and so on. Arguments are recycled if necessary.
.mapply <- function(FUN, dots, MoreArgs) NULL

#' In order to pinpoint missing functionality, the R core team uses these functions for missing R functions and not yet used arguments of existing R functions (which are typically there for compatibility purposes).
.NotYetImplemented <- function() NULL

#' In order to pinpoint missing functionality, the R core team uses these functions for missing R functions and not yet used arguments of existing R functions (which are typically there for compatibility purposes).
.NotYetUsed <- function(arg, error = TRUE) NULL

#' Packages can supply functions to be called when loaded, attached, detached or unloaded.
.onAttach <- function(libname, pkgname) NULL

#' Packages can supply functions to be called when loaded, attached, detached or unloaded.
.onDetach <- function(libpath) NULL

#' Packages can supply functions to be called when loaded, attached, detached or unloaded.
.onLoad <- function(libname, pkgname) NULL

#' Packages can supply functions to be called when loaded, attached, detached or unloaded.
.onUnload <- function(libpath) NULL

#' .packages returns information about package availability.
.packages <- function(all.available = FALSE, lib.loc = NULL) NULL

#' Compute a sequence of about n+1 equally spaced ‘round’ values which cover the range of the values in x. The values are chosen so that they are 1, 2 or 5 times a power of 10.
.pretty <- function(x, n = 5L, min.n = n %/% 3, shrink.sml = 0.75, high.u.bias = 1.5, u5.bias = .5 + 1.5*high.u.bias, eps.correct = 0L, f.min = 2^-20, bounds = TRUE) NULL

#' range returns a vector containing the minimum and maximum of all the given arguments.
.rangeNum <- function(..., na.rm, finite, isNumeric) NULL

#' Returns a matrix of integers indicating their row number in a matrix-like object, or a factor indicating the row labels.
.row <- function(dim) NULL

#' These functions provide a mechanism for handling unusual conditions, including errors and warnings.
.signalSimpleWarning <- function(msg, call) NULL

#' Miscellaneous internal/programming utilities.
.standard_regexps <- function() NULL

#' By default traceback() prints the call stack of the last uncaught error, i.e., the sequence of calls that lead to the error. This is useful when an error occurs with an unidentifiable error message. It can also be used to print the current stack or arbitrary lists of calls.
.traceback <- function(x = NULL, max.lines = getOption("traceback.max.lines", getOption("deparse.max.lines", -1L))) NULL

#' These functions provide a mechanism for handling unusual conditions, including errors and warnings.
.tryResumeInterrupt <- function() NULL

#' The function factor is used to encode a vector as a factor (the terms ‘category’ and ‘enumerated type’ are also used for factors). If argument ordered is TRUE, the factor levels are assumed to be ordered. For compatibility with S there is also a function ordered.
.valid.factor <- function(object) NULL

#' Abbreviate strings to at least minlength characters, such that they remain unique (if they were), unless strict = TRUE.
abbreviate <- function(names.arg, minlength = 4, use.classes = TRUE, dot = FALSE, strict = FALSE, method = c("left.kept", "both.sides"), named = TRUE) NULL

#' These functions represent an interface for adjustments to environments and bindings within environments. They allow for locking environments as well as individual bindings, and for linking a variable to a function.
activeBindingFunction <- function(sym, env) NULL

#' The function factor is used to encode a vector as a factor (the terms ‘category’ and ‘enumerated type’ are also used for factors). If argument ordered is TRUE, the factor levels are assumed to be ordered. For compatibility with S there is also a function ordered.
addNA <- function(x, ifany = FALSE) NULL

#' Searches for approximate matches to pattern (the first argument) within each element of the string x (the second argument) using the generalized Levenshtein edit distance (the minimal possibly weighted number of insertions, deletions and substitutions needed to transform one string into another).
agrep <- function(pattern, x, max.distance = 0.1, costs = NULL, ignore.case = FALSE, value = FALSE, fixed = TRUE, useBytes = FALSE) NULL

#' Searches for approximate matches to pattern (the first argument) within each element of the string x (the second argument) using the generalized Levenshtein edit distance (the minimal possibly weighted number of insertions, deletions and substitutions needed to transform one string into another).
agrepl <- function(pattern, x, max.distance = 0.1, costs = NULL, ignore.case = FALSE, fixed = TRUE, useBytes = FALSE) NULL

#' Functions to construct, coerce and check for both kinds of R lists.
alist <- function(...) NULL

#' Given a set of logical vectors, are all of the values true?
all <- function(..., na.rm = FALSE) NULL

#' all.equal(x, y) is a utility to compare R objects x and y testing ‘near equality’. If they are different, comparison is still made to some extent, and a report of the differences is returned. Do not use all.equal directly in if expressions—either use isTRUE(all.equal(....)) or identical if appropriate.
all.equal <- function(target, current, ...) NULL

#' all.equal(x, y) is a utility to compare R objects x and y testing ‘near equality’. If they are different, comparison is still made to some extent, and a report of the differences is returned. Do not use all.equal directly in if expressions—either use isTRUE(all.equal(....)) or identical if appropriate.
all.equal <- function(target, current, ..., check.class = TRUE) NULL

#' all.equal(x, y) is a utility to compare R objects x and y testing ‘near equality’. If they are different, comparison is still made to some extent, and a report of the differences is returned. Do not use all.equal directly in if expressions—either use isTRUE(all.equal(....)) or identical if appropriate.
all.equal <- function(target, current, tolerance = sqrt(.Machine$double.eps), scale = NULL, countEQ = FALSE, formatFUN = function(err, what) format(err), ..., check.attributes = TRUE, check.class = TRUE, giveErr = FALSE) NULL

#' all.equal(x, y) is a utility to compare R objects x and y testing ‘near equality’. If they are different, comparison is still made to some extent, and a report of the differences is returned. Do not use all.equal directly in if expressions—either use isTRUE(all.equal(....)) or identical if appropriate.
all.equal <- function(target, current, ..., check.attributes = TRUE, use.names = TRUE) NULL

#' all.equal(x, y) is a utility to compare R objects x and y testing ‘near equality’. If they are different, comparison is still made to some extent, and a report of the differences is returned. Do not use all.equal directly in if expressions—either use isTRUE(all.equal(....)) or identical if appropriate.
all.equal <- function(target, current, all.names = TRUE, evaluate = TRUE, ...) NULL

#' all.equal(x, y) is a utility to compare R objects x and y testing ‘near equality’. If they are different, comparison is still made to some extent, and a report of the differences is returned. Do not use all.equal directly in if expressions—either use isTRUE(all.equal(....)) or identical if appropriate.
all.equal <- function(target, current, check.environment=TRUE, ...) NULL

#' all.equal(x, y) is a utility to compare R objects x and y testing ‘near equality’. If they are different, comparison is still made to some extent, and a report of the differences is returned. Do not use all.equal directly in if expressions—either use isTRUE(all.equal(....)) or identical if appropriate.
all.equal <- function(target, current, ..., tolerance = 1e-3, scale, check.tzone = TRUE) NULL

#' Return a character vector containing all the names which occur in an expression or call.
all.names <- function(expr, functions = TRUE, max.names = -1L, unique = FALSE) NULL

#' Return a character vector containing all the names which occur in an expression or call.
all.vars <- function(expr, functions = FALSE, max.names = -1L, unique = TRUE) NULL

#' These functions provide a mechanism for handling unusual conditions, including errors and warnings.
allowInterrupts <- function(expr) NULL

#' Given a set of logical vectors, is at least one of the values true?
any <- function(..., na.rm = FALSE) NULL

#' duplicated() determines which elements of a vector or data frame are duplicates of elements with smaller subscripts, and returns a logical vector indicating which elements (rows) are duplicates.
anyDuplicated <- function(x, incomparables = FALSE, ...) NULL

#' duplicated() determines which elements of a vector or data frame are duplicates of elements with smaller subscripts, and returns a logical vector indicating which elements (rows) are duplicates.
anyDuplicated <- function(x, incomparables = FALSE, fromLast = FALSE, ...) NULL

#' duplicated() determines which elements of a vector or data frame are duplicates of elements with smaller subscripts, and returns a logical vector indicating which elements (rows) are duplicates.
anyDuplicated <- function(x, incomparables = FALSE, MARGIN = 1, fromLast = FALSE, ...) NULL

#' Transpose an array by permuting its dimensions and optionally resizing it.
aperm <- function(a, perm, ...) NULL

#' Transpose an array by permuting its dimensions and optionally resizing it.
aperm <- function(a, perm = NULL, resize = TRUE, ...) NULL

#' Transpose an array by permuting its dimensions and optionally resizing it.
aperm <- function(a, perm = NULL, resize = TRUE, keep.class = TRUE, ...) NULL

#' Add elements to a vector.
append <- function(x, values, after = length(x)) NULL

#' Returns a vector or array or list of values obtained by applying a function to margins of an array or matrix.
apply <- function(X, MARGIN, FUN, ..., simplify = TRUE) NULL

#' Basic functions which support complex arithmetic in R, in addition to the arithmetic operators +, -, *, /, and ^.
Arg <- function(z) NULL

#' Displays the argument names and corresponding default values of a (non-primitive or primitive) function.
args <- function(name) NULL

#' Creates or tests for arrays.
array <- function(data = NA, dim = length(data), dimnames = NULL) NULL

#' array2DF converts an array, including list arrays commonly returned by tapply, into data frames for use in further analysis or plotting functions.
array2DF <- function(x, responseName = "Value", sep = "", base = list(LETTERS), simplify = TRUE, allowLong = TRUE) NULL

#' Give the TRUE indices of a logical object, allowing for array indices.
arrayInd <- function(ind, .dim, .dimnames = NULL, useNames = FALSE) NULL

#' Creates or tests for arrays.
as.array <- function(x, ...) NULL

#' Create or test for objects of mode "call" (or "(", see Details).
as.call <- function(x) NULL

#' Create or test for objects of type "character".
as.character <- function(x, ...) NULL

#' Basic functions which support complex arithmetic in R, in addition to the arithmetic operators +, -, *, /, and ^.
as.complex <- function(x, ...) NULL

#' Functions to check if an object is a data frame, or coerce it if possible.
as.data.frame <- function(x, row.names = NULL, optional = FALSE, ...) NULL

#' Functions to check if an object is a data frame, or coerce it if possible.
as.data.frame <- function(x, ..., stringsAsFactors = FALSE) NULL

#' Functions to check if an object is a data frame, or coerce it if possible.
as.data.frame <- function(x, row.names = NULL, optional = FALSE, ..., cut.names = FALSE, col.names = names(x), fix.empty.names = TRUE, check.names = !optional, stringsAsFactors = FALSE) NULL

#' Functions to check if an object is a data frame, or coerce it if possible.
as.data.frame <- function(x, row.names = NULL, optional = FALSE, make.names = TRUE, ..., stringsAsFactors = FALSE) NULL

#' Functions to convert between character representations and objects of class "Date" representing calendar dates.
as.Date <- function(x, ...) NULL

#' Functions to convert between character representations and objects of class "Date" representing calendar dates.
as.Date <- function(x, format, tryFormats = c("%Y-%m-%d", "%Y/%m/%d"), optional = FALSE, ...) NULL

#' Functions to convert between character representations and objects of class "Date" representing calendar dates.
as.Date <- function(x, origin, ...) NULL

#' Functions to convert between character representations and objects of class "Date" representing calendar dates.
as.Date <- function(x, tz = "UTC", ...) NULL

#' Time intervals creation, printing, and some arithmetic. The print() method calls these “time differences”.
as.difftime <- function(tim, format = "%X", units = "auto", tz = "UTC") NULL

#' Create, coerce to or test for a double-precision vector.
as.double <- function(x, ...) NULL

#' A generic function coercing an R object to an environment. A number or a character string is converted to the corresponding environment on the search path.
as.environment <- function(x) NULL

#' Creates or tests for objects of mode and class "expression".
as.expression <- function(x, ...) NULL

#' The function factor is used to encode a vector as a factor (the terms ‘category’ and ‘enumerated type’ are also used for factors). If argument ordered is TRUE, the factor levels are assumed to be ordered. For compatibility with S there is also a function ordered.
as.factor <- function(x) NULL

#' as.function is a generic function which is used to convert objects to functions.
as.function <- function(x, ...) NULL

#' as.function is a generic function which is used to convert objects to functions.
as.function <- function(x, envir = parent.frame(), ...) NULL

#' Integers which are displayed in hexadecimal (short ‘hex’) format, with as many digits as are needed to display the largest, using leading zeroes as necessary.
as.hexmode <- function(x) NULL

#' Creates or tests for objects of type "integer".
as.integer <- function(x, ...) NULL

#' Functions to construct, coerce and check for both kinds of R lists.
as.list <- function(x, ...) NULL

#' Functions to construct, coerce and check for both kinds of R lists.
as.list <- function(x, all.names = FALSE, sorted = FALSE, ...) NULL

#' Create or test for objects of type "logical", and the basic logical constants.
as.logical <- function(x, ...) NULL

#' matrix creates a matrix from the given set of values.
as.matrix <- function(x, ...) NULL

#' matrix creates a matrix from the given set of values.
as.matrix <- function(x, rownames.force = NA, ...) NULL

#' A ‘name’ (also known as a ‘symbol’) is a way to refer to R objects by name (rather than the value of the object, if any, bound to that name).
as.name <- function(x) NULL

#' Creates or coerces objects of type "numeric". is.numeric is a more general test of an object being interpretable as numbers.
as.numeric <- function(x, ...) NULL

#' A simple S3 class for representing numeric versions including package versions, and associated methods.
as.numeric_version <- function(x) NULL

#' Integers which are displayed in octal (base-8 number system) format, with as many digits as are needed to display the largest, using leading zeroes as necessary.
as.octmode <- function(x) NULL

#' The function factor is used to encode a vector as a factor (the terms ‘category’ and ‘enumerated type’ are also used for factors). If argument ordered is TRUE, the factor levels are assumed to be ordered. For compatibility with S there is also a function ordered.
as.ordered <- function(x) NULL

#' A simple S3 class for representing numeric versions including package versions, and associated methods.
as.package_version <- function(x) NULL

#' Functions to construct, coerce and check for both kinds of R lists.
as.pairlist <- function(x) NULL

#' Functions to manipulate objects of classes "POSIXlt" and "POSIXct" representing calendar dates and times.
as.POSIXlt <- function(x, tz = "", ...) NULL

#' Functions to manipulate objects of classes "POSIXlt" and "POSIXct" representing calendar dates and times.
as.POSIXlt <- function(x, tz = "", format, tryFormats = c("%Y-%m-%d %H:%M:%OS", "%Y/%m/%d %H:%M:%OS", "%Y-%m-%d %H:%M", "%Y/%m/%d %H:%M", "%Y-%m-%d", "%Y/%m/%d"), optional = FALSE, ...) NULL

#' Functions to manipulate objects of classes "POSIXlt" and "POSIXct" representing calendar dates and times.
as.POSIXlt <- function(x, tz = "", optional = FALSE, ...) NULL

#' Functions to manipulate objects of classes "POSIXlt" and "POSIXct" representing calendar dates and times.
as.POSIXlt <- function(x, tz = "", origin, ...) NULL

#' Functions to manipulate objects of classes "POSIXlt" and "POSIXct" representing calendar dates and times.
as.POSIXlt <- function(x, tz = "UTC", ...) NULL

#' qr computes the QR decomposition of a matrix.
as.qr <- function(x) NULL

#' Creates or tests for objects of type "raw".
as.raw <- function(x) NULL

#' Create, coerce to or test for a double-precision vector.
as.single <- function(x, ...) NULL

#' A ‘name’ (also known as a ‘symbol’) is a way to refer to R objects by name (rather than the value of the object, if any, bound to that name).
as.symbol <- function(x) NULL

#' table uses cross-classifying factors to build a contingency table of the counts at each combination of factor levels.
as.table <- function(x, ...) NULL

#' A vector in R is either an atomic vector i.e., one of the atomic types, see ‘Details’, or of type (typeof) or mode list or expression.
as.vector <- function(x, mode = "any") NULL

#' Split an array or matrix by its margins.
asplit <- function(x, MARGIN) NULL

#' Assign a value to a name in an environment.
assign <- function(x, value, pos = -1, envir = as.environment(pos), inherits = FALSE, immediate = TRUE) NULL

#' The database is attached to the R search path. This means that the database is searched by R when evaluating a variable, so objects in the database can be accessed by simply giving their names.
attach <- function(what, pos = 2L, name = deparse1(substitute(what), backtick=FALSE), warn.conflicts = TRUE) NULL

#' Functions to load and unload name spaces.
attachNamespace <- function(ns, pos = 2L, depends = NULL, exclude, include.only) NULL

#' Get or set specific attributes of an object.
attr <- function(x, which, exact = FALSE) NULL

#' Get or set specific attributes of an object.
attr <- function(x, which) NULL

#' all.equal(x, y) is a utility to compare R objects x and y testing ‘near equality’. If they are different, comparison is still made to some extent, and a report of the differences is returned. Do not use all.equal directly in if expressions—either use isTRUE(all.equal(....)) or identical if appropriate.
attr.all.equal <- function(target, current, ..., check.attributes = TRUE, check.names = TRUE) NULL

#' These functions access an object's attributes. The first form below returns the object's attribute list. The replacement forms uses the list on the right-hand side of the assignment as the object's attributes (if appropriate).
attributes <- function(x) NULL

#' autoload creates a promise-to-evaluate autoloader and stores it with name name in .AutoloadEnv environment. When R attempts to evaluate name, autoloader is run, the package is loaded and name is re-evaluated in the new package's environment. The result is that R behaves as if package was loaded but it does not occupy memory.
autoload <- function(name, package, reset = FALSE, ...) NULL

#' autoload creates a promise-to-evaluate autoloader and stores it with name name in .AutoloadEnv environment. When R attempts to evaluate name, autoloader is run, the package is loaded and name is re-evaluated in the new package's environment. The result is that R behaves as if package was loaded but it does not occupy memory.
autoloader <- function(name, package, ...) NULL

#' Solves a triangular system of linear equations.
backsolve <- function(r, x, k = ncol(r), upper.tri = TRUE, transpose = FALSE) NULL

#' Utilities to ‘balance’ objects of class "POSIXlt".
balancePOSIXlt <- function(x, fill.only = FALSE, classed = TRUE) NULL

#' Get, set, test for and create environments.
baseenv <- function() NULL

#' basename removes all of the path up to and including the last path separator (if any).
basename <- function(path) NULL

#' These functions represent an interface for adjustments to environments and bindings within environments. They allow for locking environments as well as individual bindings, and for linking a variable to a function.
bindingIsActive <- function(sym, env) NULL

#' These functions represent an interface for adjustments to environments and bindings within environments. They allow for locking environments as well as individual bindings, and for linking a variable to a function.
bindingIsLocked <- function(sym, env) NULL

#' Translation of text messages typically from calls to stop(), warning(), or message() happens when Native Language Support (NLS) was enabled in this build of R as it is almost always, see also the bindtextdomain() example.
bindtextdomain <- function(domain, dirname = NULL) NULL

#' Logical operations on integer vectors with elements viewed as sets of bits.
bitwAnd <- function(a, b) NULL

#' Logical operations on integer vectors with elements viewed as sets of bits.
bitwNot <- function(a) NULL

#' Logical operations on integer vectors with elements viewed as sets of bits.
bitwOr <- function(a, b) NULL

#' Logical operations on integer vectors with elements viewed as sets of bits.
bitwShiftL <- function(a, n) NULL

#' Logical operations on integer vectors with elements viewed as sets of bits.
bitwShiftR <- function(a, n) NULL

#' Logical operations on integer vectors with elements viewed as sets of bits.
bitwXor <- function(a, b) NULL

#' Get or set the body of a function which is basically all of the function definition but its formal arguments (formals), see the ‘Details’.
body <- function(fun = sys.function(sys.parent())) NULL

#' Get or set the body of a function which is basically all of the function definition but its formal arguments (formals), see the ‘Details’.
body <- function(fun, envir = environment(fun)) NULL

#' An analogue of the LISP backquote macro. bquote quotes its argument except that terms wrapped in .() are evaluated in the specified where environment. If splice = TRUE then terms wrapped in ..() are evaluated and spliced into a call.
bquote <- function(expr, where = parent.frame(), splice = FALSE) NULL

#' Interrupt the execution of an expression and allow the inspection of the environment where browser was called from.
browser <- function(text = "", condition = NULL, expr = TRUE, skipCalls = 0L) NULL

#' A call to browser can provide context by supplying either a text argument or a condition argument. These functions can be used to retrieve either of these arguments.
browserText <- function(n = 1) NULL

#' Return the names of all the built-in objects. These are fetched directly from the symbol table of the R interpreter.
builtins <- function(internal = FALSE) NULL

#' Function by is an object-oriented wrapper for tapply applied to data frames.
by <- function(data, INDICES, FUN, ..., simplify = TRUE) NULL

#' Functions to create, open and close connections, i.e., “generalized files”, such as possibly compressed files, URLs, pipes, etc.
bzfile <- function(description, open = "", encoding = getOption("encoding"), compression = 9) NULL

#' This is a generic function which combines its arguments.
c <- function(...) NULL

#' This is a generic function which combines its arguments.
c <- function(..., recursive = FALSE, use.names = TRUE) NULL

#' Create or test for objects of mode "call" (or "(", see Details).
call <- function(name, ...) NULL

#' A downward-only version of Scheme's call with current continuation.
callCC <- function(fun) NULL

#' Report on the optional features which have been compiled into this build of R.
capabilities <- function(what = NULL, Xchk = any(nas %in% c("X11", "jpeg", "png", "tiff"))) NULL

#' Translate characters in character vectors, in particular from upper to lower case or vice versa.
casefold <- function(x, upper = FALSE) NULL

#' Outputs the objects, concatenating the representations. cat performs much less conversion than print.
cat <- function(... , file = "", sep = " ", fill = FALSE, labels = NULL, append = FALSE) NULL

#' Take a sequence of vector, matrix or data-frame arguments and combine by columns or rows, respectively. These are generic functions with methods for other R classes.
cbind <- function(..., deparse.level = 1) NULL

#' Seeks a unique match of its first argument among the elements of its second. If successful, it returns this element; otherwise, it performs an action specified by the third argument.
char.expand <- function(input, target, nomatch = stop("no match")) NULL

#' Create or test for objects of type "character".
character <- function(length = 0) NULL

#' charmatch seeks matches for the elements of its first argument among those of its second.
charmatch <- function(x, table, nomatch = NA_integer_) NULL

#' Translate characters in character vectors, in particular from upper to lower case or vice versa.
chartr <- function(old, new, x) NULL

#' Warn about extraneous arguments in the ... of its caller. A utility to be used e.g., in S3 methods which need a formal ... argument but do not make any use of it. This helps catching user errors in calling the function in question (which is the caller of chkDots()).
chkDots <- function(..., which.call = -1, allowed = character(0)) NULL

#' Compute the Cholesky factorization of a real symmetric positive-definite square matrix.
chol <- function(x, ...) NULL

#' Compute the Cholesky factorization of a real symmetric positive-definite square matrix.
chol <- function(x, pivot = FALSE, LINPACK = FALSE, tol = -1, ...) NULL

#' Invert a symmetric, positive definite square matrix from its Cholesky decomposition. Equivalently, compute (X'X)^{-1} from the (R part) of the QR decomposition of X.
chol2inv <- function(x, size = NCOL(x), LINPACK = FALSE) NULL

#' chooseOpsMethod is a function called by the Ops Group Generic when two suitable methods are found for a given call. It determines which method to use for the operation based on the objects being dispatched.
chooseOpsMethod <- function(x, y, mx, my, cl, reverse) NULL

#' R possesses a simple generic function mechanism which can be used for an object-oriented style of programming. Method dispatch takes place based on the class of the first argument to the generic function.
class <- function(x) NULL

#' Functions to create, open and close connections, i.e., “generalized files”, such as possibly compressed files, URLs, pipes, etc.
close <- function(con, ...) NULL

#' Functions to create, open and close connections, i.e., “generalized files”, such as possibly compressed files, URLs, pipes, etc.
close <- function(con, type = "rw", ...) NULL

#' Returns a matrix of integers indicating their column number in a matrix-like object, or a factor of column labels.
col <- function(x, as.factor = FALSE) NULL

#' Retrieve or set the row or column names of a matrix-like object.
colnames <- function(x, do.NULL = TRUE, prefix = "col") NULL

#' Retrieve or set the row or column names of a matrix-like object.
colnames <- function(x) NULL

#' Provides access to a copy of the command line arguments supplied when this R session was invoked.
commandArgs <- function(trailingOnly = FALSE) NULL

#' These functions set and query a comment attribute for any R objects. This is typically useful for data.frames or model fits.
comment <- function(x) NULL

#' Basic functions which support complex arithmetic in R, in addition to the arithmetic operators +, -, *, /, and ^.
complex <- function(length.out = 0, real = numeric(), imaginary = numeric(), modulus = 1, argument = 0) NULL

#' These functions provide a mechanism for handling unusual conditions, including errors and warnings.
computeRestarts <- function(cond = NULL) NULL

#' These functions provide a mechanism for handling unusual conditions, including errors and warnings.
conditionCall <- function(c) NULL

#' These functions provide a mechanism for handling unusual conditions, including errors and warnings.
conditionMessage <- function(c) NULL

#' library and require load and attach add-on packages.
conflictRules <- function(pkg, mask.ok = NULL, exclude = NULL) NULL

#' conflicts reports on objects that exist with the same name in two or more places on the search path, usually because an object in the user's workspace or a package is masking a system object of the same name. This helps discover unintentional masking.
conflicts <- function(where = search(), detail = FALSE) NULL

#' Basic functions which support complex arithmetic in R, in addition to the arithmetic operators +, -, *, /, and ^.
Conj <- function(z) NULL

#' The R Who-is-who, describing who made significant contributions to the development of R.
contributors <- function() NULL

#' Given matrices x and y as arguments, return a matrix cross-product. This is formally equivalent to (but faster than) the call t(x) %*% y (crossprod) or x %*% t(y) (tcrossprod).
crossprod <- function(x, y = NULL, ...) NULL

#' Report information on the C stack size and usage (if available).
Cstack_info <- function() NULL

#' Returns a vector whose elements are the cumulative sums, products, minima or maxima of the elements of the argument.
cummax <- function(x) NULL

#' Returns a vector whose elements are the cumulative sums, products, minima or maxima of the elements of the argument.
cummin <- function(x) NULL

#' Returns a vector whose elements are the cumulative sums, products, minima or maxima of the elements of the argument.
cumprod <- function(x) NULL

#' Returns a vector whose elements are the cumulative sums, products, minima or maxima of the elements of the argument.
cumsum <- function(x) NULL

#' Retrieve the headers for a URL for a supported protocol such as ‘⁠http://⁠’, ‘⁠ftp://⁠’, ‘⁠https://⁠’ and ‘⁠ftps://⁠’.
curlGetHeaders <- function(url, redirect = TRUE, verify = TRUE, timeout = 0L, TLS = "") NULL

#' cut divides the range of x into intervals and codes the values in x according to which interval they fall. The leftmost interval corresponds to level one, the next leftmost to level two and so on.
cut <- function(x, ...) NULL

#' cut divides the range of x into intervals and codes the values in x according to which interval they fall. The leftmost interval corresponds to level one, the next leftmost to level two and so on.
cut <- function(x, breaks, labels = NULL, include.lowest = FALSE, right = TRUE, dig.lab = 3, ordered_result = FALSE, ...) NULL

#' Determine the class of an arbitrary R object.
data.class <- function(x) NULL

#' The function data.frame() creates data frames, tightly coupled collections of variables which share many of the properties of matrices and of lists, used as the fundamental data structure by most of R's modeling software.
data.frame <- function(..., row.names = NULL, check.rows = FALSE, check.names = TRUE, fix.empty.names = TRUE, stringsAsFactors = FALSE) NULL

#' Return the matrix obtained by converting all the variables in a data frame to numeric mode and then binding them together as the columns of a matrix. Factors and ordered factors are replaced by their internal codes.
data.matrix <- function(frame, rownames.force = NA) NULL

#' Returns a character string of the current system date and time.
date <- function() NULL

#' Set, unset or query the debugging flag on a function. The text and condition arguments are the same as those that can be supplied via a call to browser. They can be retrieved by the user once the browser has been entered, and provide a mechanism to allow users to identify which breakpoint has been activated.
debug <- function(fun, text = "", condition = NULL, signature = NULL) NULL

#' Set, unset or query the debugging flag on a function. The text and condition arguments are the same as those that can be supplied via a call to browser. They can be retrieved by the user once the browser has been entered, and provide a mechanism to allow users to identify which breakpoint has been activated.
debuggingState <- function(on = NULL) NULL

#' Set, unset or query the debugging flag on a function. The text and condition arguments are the same as those that can be supplied via a call to browser. They can be retrieved by the user once the browser has been entered, and provide a mechanism to allow users to identify which breakpoint has been activated.
debugonce <- function(fun, text = "", condition = NULL, signature = NULL) NULL

#' A framework for specifying information about R code for use by the interpreter, compiler, and code analysis tools.
declare <- function(...) NULL

#' delayedAssign creates a promise to evaluate the given expression if its value is requested. This provides direct access to the lazy evaluation mechanism used by R for the evaluation of (interpreted) functions.
delayedAssign <- function(x, value, eval.env = parent.frame(1), assign.env = parent.frame(1)) NULL

#' Turn unevaluated expressions into character strings.
deparse <- function(expr, width.cutoff = 60L, backtick = mode(expr) %in% c("call", "expression", "(", "function"), control = c("keepNA", "keepInteger", "niceNames", "showAttributes"), nlines = -1L) NULL

#' Turn unevaluated expressions into character strings.
deparse1 <- function(expr, collapse = " ", width.cutoff = 500L, ...) NULL

#' det calculates the determinant of a matrix. determinant is a generic function that returns separately the modulus of the determinant, optionally on the logarithm scale, and the sign of the determinant.
det <- function(x, ...) NULL

#' Detach a database, i.e., remove it from the search() path of available R objects. Usually this is either a data.frame which has been attached or a package which was attached by library.
detach <- function(name, pos = 2L, unload = FALSE, character.only = FALSE, force = FALSE) NULL

#' det calculates the determinant of a matrix. determinant is a generic function that returns separately the modulus of the determinant, optionally on the logarithm scale, and the sign of the determinant.
determinant <- function(x, logarithm = TRUE, ...) NULL

#' Writes an ASCII text representation of an R object to a file, the R console, or a connection, or uses one to recreate the object.
dget <- function(file, keep.source = FALSE) NULL

#' Extract or replace the diagonal of a matrix, or construct a diagonal matrix.
diag <- function(x = 1, nrow, ncol, names = TRUE) NULL

#' Extract or replace the diagonal of a matrix, or construct a diagonal matrix.
diag <- function(x) NULL

#' Returns suitably lagged and iterated differences.
diff <- function(x, ...) NULL

#' Returns suitably lagged and iterated differences.
diff <- function(x, lag = 1, differences = 1, ...) NULL

#' Time intervals creation, printing, and some arithmetic. The print() method calls these “time differences”.
difftime <- function(time1, time2, tz, units = c("auto", "secs", "mins", "hours", "days", "weeks")) NULL

#' Retrieve or set the dimension of an object.
dim <- function(x) NULL

#' Retrieve or set the dimnames of an object.
dimnames <- function(x) NULL

#' These functions produce a character vector of the names of files or directories in the named directory.
dir <- function(path = ".", pattern = NULL, all.files = FALSE, full.names = FALSE, recursive = FALSE, ignore.case = FALSE, include.dirs = FALSE, no.. = FALSE) NULL

#' These functions provide a low-level interface to the computer's file system.
dir.create <- function(path, showWarnings = TRUE, recursive = FALSE, mode = "0777") NULL

#' basename removes all of the path up to and including the last path separator (if any).
dirname <- function(path) NULL

#' do.call constructs and executes a function call from a name or a function and a list of arguments to be passed to it.
do.call <- function(what, args, quote = FALSE, envir = parent.frame()) NULL

#' The dontCheck function is the same as identity, but is interpreted by R CMD check code analysis as a directive to suppress checking of x. Currently this is only used by checkFF(registration = TRUE) when checking the .NAME argument of foreign function calls.
dontCheck <- function(x) NULL

#' Create, coerce to or test for a double-precision vector.
double <- function(length = 0) NULL

#' Writes an ASCII text representation of an R object to a file, the R console, or a connection, or uses one to recreate the object.
dput <- function(x, file = "", control = c("keepNA", "keepInteger", "niceNames", "showAttributes")) NULL

#' Delete the dimensions of an array which have only one level.
drop <- function(x) NULL

#' The function droplevels is used to drop unused levels from a factor or, more commonly, from factors in a data frame.
droplevels <- function(x, ...) NULL

#' The function droplevels is used to drop unused levels from a factor or, more commonly, from factors in a data frame.
droplevels <- function(x, exclude = if(anyNA(levels(x))) NULL else NA, ...) NULL

#' The function droplevels is used to drop unused levels from a factor or, more commonly, from factors in a data frame.
droplevels <- function(x, except, exclude, ...) NULL

#' This function takes a vector of names of R objects and produces text representations of the objects on a file or connection. A dump file can usually be sourced into another R session.
dump <- function(list, file = "dumpdata.R", append = FALSE, control = "all", envir = parent.frame(), evaluate = TRUE) NULL

#' duplicated() determines which elements of a vector or data frame are duplicates of elements with smaller subscripts, and returns a logical vector indicating which elements (rows) are duplicates.
duplicated <- function(x, incomparables = FALSE, ...) NULL

#' duplicated() determines which elements of a vector or data frame are duplicates of elements with smaller subscripts, and returns a logical vector indicating which elements (rows) are duplicates.
duplicated <- function(x, incomparables = FALSE, fromLast = FALSE, nmax = NA, ...) NULL

#' duplicated() determines which elements of a vector or data frame are duplicates of elements with smaller subscripts, and returns a logical vector indicating which elements (rows) are duplicates.
duplicated <- function(x, incomparables = FALSE, MARGIN = 1, fromLast = FALSE, ...) NULL

#' Load or unload DLLs (also known as shared objects), and test whether a C function or Fortran subroutine is available.
dyn.load <- function(x, local = TRUE, now = TRUE, ...) NULL

#' Load or unload DLLs (also known as shared objects), and test whether a C function or Fortran subroutine is available.
dyn.unload <- function(x) NULL

#' Search by name for an object (get) or zero or more objects (mget).
dynGet <- function(x, ifnotfound = , minframe = 1L, inherits = FALSE) NULL

#' eapply applies FUN to the named values from an environment and returns the results as a list. The user can request that all named objects are used (normally names that begin with a dot are not). The output is not sorted and no enclosing environments are searched.
eapply <- function(env, FUN, ..., all.names = FALSE, USE.NAMES = TRUE) NULL

#' Computes eigenvalues and eigenvectors of numeric (double, integer, logical) or complex matrices.
eigen <- function(x, symmetric, only.values = FALSE, EISPACK = FALSE) NULL

#' Get, set, test for and create environments.
emptyenv <- function() NULL

#' encodeString escapes the strings in a character vector in the same way print.default does, and optionally fits the encoded strings within a field width.
encodeString <- function(x, width = 0, quote = "", na.encode = TRUE, justify = c("left", "right", "centre", "none")) NULL

#' Read or set the declared encodings for a character vector.
Encoding <- function(x) NULL

#' substitute returns the parse tree for the (unevaluated) expression expr, substituting any variables bound in env.
enquote <- function(cl) NULL

#' Get, set, test for and create environments.
env.profile <- function(env) NULL

#' Get, set, test for and create environments.
environment <- function(fun = NULL) NULL

#' Get, set, test for and create environments.
environment <- function(fun) NULL

#' These functions represent an interface for adjustments to environments and bindings within environments. They allow for locking environments as well as individual bindings, and for linking a variable to a function.
environmentIsLocked <- function(env) NULL

#' Get, set, test for and create environments.
environmentName <- function(env) NULL

#' These functions provide a mechanism for handling unusual conditions, including errors and warnings.
errorCondition <- function(message, ..., class = NULL, call = NULL) NULL

#' Evaluate an R expression in a specified environment.
eval <- function(expr, envir = parent.frame(), enclos = if(is.list(envir) || is.pairlist(envir)) parent.frame() else baseenv()) NULL

#' Evaluate an R expression in a specified environment.
eval.parent <- function(expr, n = 1) NULL

#' Evaluate an R expression in a specified environment.
evalq <- function(expr, envir, enclos) NULL

#' Look for an R object of the given name and possibly return it
exists <- function(x, where = -1, envir = , frame, mode = "any", inherits = TRUE) NULL

#' Create a data frame from all combinations of the supplied vectors or factors. See the description of the return value for precise details of the way this is done.
expand.grid <- function(..., KEEP.OUT.ATTRS = TRUE, stringsAsFactors = TRUE) NULL

#' Creates or tests for objects of mode and class "expression".
expression <- function(...) NULL

#' Report versions of (external) third-party software used.
extSoftVersion <- function() NULL

#' The function factor is used to encode a vector as a factor (the terms ‘category’ and ‘enumerated type’ are also used for factors). If argument ordered is TRUE, the factor levels are assumed to be ordered. For compatibility with S there is also a function ordered.
factor <- function(x = character(), levels, labels = levels, exclude = NA, ordered = is.ordered(x), nmax = NA) NULL

#' Functions to create, open and close connections, i.e., “generalized files”, such as possibly compressed files, URLs, pipes, etc.
fifo <- function(description, open = "", blocking = FALSE, encoding = getOption("encoding")) NULL

#' Functions to create, open and close connections, i.e., “generalized files”, such as possibly compressed files, URLs, pipes, etc.
file <- function(description = "", open = "", blocking = TRUE, encoding = getOption("encoding"), raw = FALSE, method = getOption("url.method", "default")) NULL

#' Utility function to access information about files on the user's file systems.
file.access <- function(names, mode = 0) NULL

#' These functions provide a low-level interface to the computer's file system.
file.append <- function(file1, file2) NULL

#' Choose a file interactively.
file.choose <- function(new = FALSE) NULL

#' These functions provide a low-level interface to the computer's file system.
file.copy <- function(from, to, overwrite = recursive, recursive = FALSE, copy.mode = TRUE, copy.date = FALSE) NULL

#' These functions provide a low-level interface to the computer's file system.
file.create <- function(..., showWarnings = TRUE) NULL

#' These functions provide a low-level interface to the computer's file system.
file.exists <- function(...) NULL

#' Utility function to extract information about files on the user's file systems.
file.info <- function(..., extra_cols = TRUE) NULL

#' These functions provide a low-level interface to the computer's file system.
file.link <- function(from, to) NULL

#' Utility function to extract information about files on the user's file systems.
file.mode <- function(...) NULL

#' Utility function to extract information about files on the user's file systems.
file.mtime <- function(...) NULL

#' Construct the path to a file from components in a platform-independent way.
file.path <- function(..., fsep = .Platform$file.sep) NULL

#' These functions provide a low-level interface to the computer's file system.
file.remove <- function(...) NULL

#' These functions provide a low-level interface to the computer's file system.
file.rename <- function(from, to) NULL

#' Display one or more (plain) text files, in a platform specific way, typically via a ‘pager’.
file.show <- function(..., header = rep("", nfiles), title = "R Information", delete.file = FALSE, pager = getOption("pager"), encoding = "") NULL

#' Utility function to extract information about files on the user's file systems.
file.size <- function(...) NULL

#' These functions provide a low-level interface to the computer's file system.
file.symlink <- function(from, to) NULL

#' uses a binary function to successively combine the elements of a given vector and a possibly given initial value.
Filter <- function(f, x) NULL

#' uses a binary function to successively combine the elements of a given vector and a possibly given initial value.
Find <- function(f, x, right = FALSE, nomatch = NULL) NULL

#' Find the paths to one or more packages.
find.package <- function(package, lib.loc = NULL, quiet = FALSE, verbose = getOption("verbose")) NULL

#' Given a vector of non-decreasing breakpoints in vec, find the interval containing each element of x; i.e., if i <- findInterval(x,v), for each index j in x v_{i_j} \le x_j < v_{i_j + 1} where v_0 := -\infty, v_{N+1} := +\infty, and N <- length(v). At the two boundaries, the returned index may differ by 1, depending on the optional arguments rightmost.closed and all.inside.
findInterval <- function(x, vec, rightmost.closed = FALSE, all.inside = FALSE, left.open = FALSE) NULL

#' These functions provide a mechanism for handling unusual conditions, including errors and warnings.
findRestart <- function(name, cond = NULL) NULL

#' Functions to create, open and close connections, i.e., “generalized files”, such as possibly compressed files, URLs, pipes, etc.
flush <- function(con) NULL

#' Forces the evaluation of a function argument.
force <- function(x) NULL

#' Call a function with a specified number of leading arguments forced before the call if the function is a closure.
forceAndCall <- function(n, FUN, ...) NULL

#' Get or set the formal arguments of a function.
formals <- function(fun = sys.function(sys.parent()), envir = parent.frame()) NULL

#' Get or set the formal arguments of a function.
formals <- function(fun, envir = environment(fun)) NULL

#' Format an R object for pretty printing.
format <- function(x, ...) NULL

#' Format an R object for pretty printing.
format <- function(x, trim = FALSE, digits = NULL, nsmall = 0L, justify = c("left", "right", "centre", "none"), width = NULL, na.encode = TRUE, scientific = NA, big.mark = "", big.interval = 3L, small.mark = "", small.interval = 5L, decimal.mark = getOption("OutDec"), zero.print = NULL, drop0trailing = FALSE, ...) NULL

#' Format an R object for pretty printing.
format <- function(x, ..., justify = "none") NULL

#' Format an R object for pretty printing.
format <- function(x, width = 12, ...) NULL

#' Information is returned on how format(x, digits, nsmall) would be formatted.
format.info <- function(x, digits = NULL, nsmall = 0) NULL

#' format.pval is intended for formatting p-values.
format.pval <- function(pv, digits = max(1, getOption("digits") - 2), eps = .Machine$double.eps, na.form = "NA", ...) NULL

#' formatC() formats numbers individually and flexibly using C style format specifications.
formatC <- function(x, digits = NULL, width = NULL, format = NULL, flag = "", mode = NULL, big.mark = "", big.interval = 3L, small.mark = "", small.interval = 5L, decimal.mark = getOption("OutDec"), preserve.width = "individual", zero.print = NULL, replace.zero = TRUE, drop0trailing = FALSE) NULL

#' Format vectors of items and their descriptions as 2-column tables or LaTeX-style description lists.
formatDL <- function(x, y, style = c("table", "list"), width = 0.9 * getOption("width"), indent = NULL) NULL

#' Solves a triangular system of linear equations.
forwardsolve <- function(l, x, k = ncol(l), upper.tri = FALSE, transpose = FALSE) NULL

#' These functions provide the base mechanisms for defining new functions in the R language.
function <- function( arglist ) NULL

#' A call of gc causes a garbage collection to take place. gcinfo sets a flag so that automatic collection is either silent (verbose = FALSE) or prints memory usage statistics (verbose = TRUE).
gc <- function(verbose = getOption("verbose"), reset = FALSE, full = TRUE) NULL

#' This function reports the time spent in garbage collection so far in the R session while GC timing was enabled.
gc.time <- function(on = TRUE) NULL

#' A call of gc causes a garbage collection to take place. gcinfo sets a flag so that automatic collection is either silent (verbose = FALSE) or prints memory usage statistics (verbose = TRUE).
gcinfo <- function(verbose) NULL

#' Provokes garbage collection on (nearly) every memory allocation. Intended to ferret out memory protection bugs. Also makes R run very slowly, unfortunately.
gctorture <- function(on = TRUE) NULL

#' Provokes garbage collection on (nearly) every memory allocation. Intended to ferret out memory protection bugs. Also makes R run very slowly, unfortunately.
gctorture2 <- function(step, wait = step, inhibit_release = FALSE) NULL

#' Search by name for an object (get) or zero or more objects (mget).
get <- function(x, pos = -1, envir = as.environment(pos), mode = "any", inherits = TRUE) NULL

#' Look for an R object of the given name and possibly return it
get0 <- function(x, envir = pos.to.env(-1L), mode = "any", inherits = TRUE, ifnotfound = NULL) NULL

#' This function allows us to query the set of routines in a DLL that are registered with R to enhance dynamic lookup, error handling when calling native routines, and potentially security in the future. This function provides a description of each of the registered routines in the DLL for the different interfaces, i.e. .C, .Call, .Fortran and .External.
getDLLRegisteredRoutines <- function(dll, addNames = TRUE) NULL

#' stop stops execution of the current expression and executes an error action.
geterrmessage <- function() NULL

#' These functions allow users to set actions to be taken before packages are attached/detached and namespaces are (un)loaded.
getHook <- function(hookName) NULL

#' This function provides a way to get a list of all the DLLs (see dyn.load) that are currently loaded in the R session.
getLoadedDLLs <- function() NULL

#' This finds and returns a description of one or more dynamically loaded or ‘exported’ built-in native symbols. 
getNativeSymbolInfo <- function(name, PACKAGE, unlist = TRUE, withRegistrationInfo = FALSE) NULL

#' Allow the user to set and examine a variety of global options which affect the way in which R computes and displays its results.
getOption <- function(x, default = NULL) NULL

#' A simple S3 class for representing numeric versions including package versions, and associated methods.
getRversion <- function() NULL

#' These functions are for working with source files and more generally with “source references” ("srcref"), i.e., references to source code. The resulting data is used for printing and source level debugging, and is typically available in interactive R sessions, namely when options(keep.source = TRUE).
getSrcLines <- function(srcfile, first, last) NULL

#' Translation of text messages typically from calls to stop(), warning(), or message() happens when Native Language Support (NLS) was enabled in this build of R as it is almost always, see also the bindtextdomain() example.
gettext <- function(..., domain = NULL, trim = TRUE) NULL

#' A wrapper for the C function sprintf, that returns a character vector containing a formatted combination of text and variable values.
gettextf <- function(fmt, ..., domain = NULL, trim = TRUE) NULL

#' getwd returns an absolute filepath representing the current working directory of the R process; setwd(dir) is used to set the working directory to dir.
getwd <- function() NULL

#' Generate factors by specifying the pattern of their levels.
gl <- function(n, k, length = n*k, labels = seq_len(n), ordered = FALSE) NULL

#' These functions provide a mechanism for handling unusual conditions, including errors and warnings.
globalCallingHandlers <- function(...) NULL

#' Get, set, test for and create environments.
globalenv <- function() NULL

#' grep, grepl, regexpr, gregexpr, regexec and gregexec search for matches to argument pattern within each element of a character vector: they differ in the format of and amount of detail in the results.
gregexec <- function(pattern, text, ignore.case = FALSE, perl = FALSE, fixed = FALSE, useBytes = FALSE) NULL

#' grep, grepl, regexpr, gregexpr, regexec and gregexec search for matches to argument pattern within each element of a character vector: they differ in the format of and amount of detail in the results.
gregexpr <- function(pattern, text, ignore.case = FALSE, perl = FALSE, fixed = FALSE, useBytes = FALSE) NULL

#' grep, grepl, regexpr, gregexpr, regexec and gregexec search for matches to argument pattern within each element of a character vector: they differ in the format of and amount of detail in the results.
grep <- function(pattern, x, ignore.case = FALSE, perl = FALSE, value = FALSE, fixed = FALSE, useBytes = FALSE, invert = FALSE) NULL

#' grep, grepl, regexpr, gregexpr, regexec and gregexec search for matches to argument pattern within each element of a character vector: they differ in the format of and amount of detail in the results.
grepl <- function(pattern, x, ignore.case = FALSE, perl = FALSE, fixed = FALSE, useBytes = FALSE) NULL

#' grepRaw searches for substring pattern matches within a raw vector x.
grepRaw <- function(pattern, x, offset = 1L, ignore.case = FALSE, value = FALSE, fixed = FALSE, all = FALSE, invert = FALSE) NULL

#' grouping returns a permutation which rearranges its first argument such that identical values are adjacent to each other. Also returned as attributes are the group-wise partitioning and the maximum group size.
grouping <- function(...) NULL

#' grep, grepl, regexpr, gregexpr, regexec and gregexec search for matches to argument pattern within each element of a character vector: they differ in the format of and amount of detail in the results.
gsub <- function(pattern, replacement, x, ignore.case = FALSE, perl = FALSE, fixed = FALSE, useBytes = FALSE) NULL

#' gzcon provides a modified connection that wraps an existing connection, and decompresses reads or compresses writes through that connection. Standard gzip headers are assumed.
gzcon <- function(con, level = 6, allowNonCompressed = TRUE, text = FALSE) NULL

#' Functions to create, open and close connections, i.e., “generalized files”, such as possibly compressed files, URLs, pipes, etc.
gzfile <- function(description, open = "", encoding = getOption("encoding"), compression = 6) NULL

#' This uses system facilities to convert a character vector between encodings: the ‘i’ stands for ‘internationalization’.
iconv <- function(x, from = "", to = "", sub = NA, mark = TRUE, toRaw = FALSE) NULL

#' This uses system facilities to convert a character vector between encodings: the ‘i’ stands for ‘internationalization’.
iconvlist <- function() NULL

#' Controls the way collation is done by ICU (an optional part of the R build).
icuSetCollate <- function(...) NULL

#' The safe and reliable way to test two objects for being exactly equal. It returns TRUE in this case, FALSE in every other case.
identical <- function(x, y, num.eq = TRUE, single.NA = TRUE, attrib.as.set = TRUE, ignore.bytecode = TRUE, ignore.environment = FALSE, ignore.srcref = TRUE, extptr.as.ref = FALSE) NULL

#' A trivial identity function returning its argument.
identity <- function(x) NULL

#' ifelse returns a value with the same shape as test which is filled with elements selected from either yes or no depending on whether the element of test is TRUE or FALSE.
ifelse <- function(test, yes, no) NULL

#' Basic functions which support complex arithmetic in R, in addition to the arithmetic operators +, -, *, /, and ^.
Im <- function(z) NULL

#' R possesses a simple generic function mechanism which can be used for an object-oriented style of programming. Method dispatch takes place based on the class of the first argument to the generic function.
inherits <- function(x, what, which = FALSE) NULL

#' Creates or tests for objects of type "integer".
integer <- function(length = 0) NULL

#' interaction computes a factor which represents the interaction of the given factors. The result of interaction is always unordered.
interaction <- function(..., drop = FALSE, sep = ".", lex.order = FALSE) NULL

#' Return TRUE when R is being used interactively and FALSE otherwise.
interactive <- function() NULL

#' Performs set union, intersection, (asymmetric!) difference, equality and membership on two vectors.
intersect <- function(x, y) NULL

#' Compute the lengths and values of runs of equal values in a vector – or the reverse operation.
inverse.rle <- function(x, ...) NULL

#' Return a (temporarily) invisible copy of an object.
invisible <- function(x = NULL) NULL

#' These functions provide a mechanism for handling unusual conditions, including errors and warnings.
invokeRestart <- function(r, ...) NULL

#' These functions provide a mechanism for handling unusual conditions, including errors and warnings.
invokeRestartInteractively <- function(r) NULL

#' Creates or tests for arrays.
is.array <- function(x) NULL

#' is.atomic returns TRUE if x is of an atomic type and FALSE otherwise. is.atomic(NULL) returns FALSE since R version 4.4.0.
is.atomic <- function(x) NULL

#' Create or test for objects of mode "call" (or "(", see Details).
is.call <- function(x) NULL

#' Create or test for objects of type "character".
is.character <- function(x) NULL

#' Basic functions which support complex arithmetic in R, in addition to the arithmetic operators +, -, *, /, and ^.
is.complex <- function(x) NULL

#' Functions to check if an object is a data frame, or coerce it if possible.
is.data.frame <- function(x) NULL

#' Create, coerce to or test for a double-precision vector.
is.double <- function(x) NULL

#' Performs set union, intersection, (asymmetric!) difference, equality and membership on two vectors.
is.element <- function(el, set) NULL

#' Get, set, test for and create environments.
is.environment <- function(x) NULL

#' Creates or tests for objects of mode and class "expression".
is.expression <- function(x) NULL

#' The function factor is used to encode a vector as a factor (the terms ‘category’ and ‘enumerated type’ are also used for factors). If argument ordered is TRUE, the factor levels are assumed to be ordered. For compatibility with S there is also a function ordered.
is.factor <- function(x) NULL

#' is.finite and is.infinite return a vector of the same length as x, indicating which elements are finite (not infinite and not missing) or infinite.
is.finite <- function(x) NULL

#' Checks whether its argument is a (primitive) function.
is.function <- function(x) NULL

#' is.finite and is.infinite return a vector of the same length as x, indicating which elements are finite (not infinite and not missing) or infinite.
is.infinite <- function(x) NULL

#' Creates or tests for objects of type "integer".
is.integer <- function(x) NULL

#' is.language returns TRUE if x is a variable name, a call, or an expression.
is.language <- function(x) NULL

#' Functions to construct, coerce and check for both kinds of R lists.
is.list <- function(x) NULL

#' Load or unload DLLs (also known as shared objects), and test whether a C function or Fortran subroutine is available.
is.loaded <- function(symbol, PACKAGE = "", type = "") NULL

#' Create or test for objects of type "logical", and the basic logical constants.
is.logical <- function(x) NULL

#' matrix creates a matrix from the given set of values.
is.matrix <- function(x) NULL

#' A ‘name’ (also known as a ‘symbol’) is a way to refer to R objects by name (rather than the value of the object, if any, bound to that name).
is.name <- function(x) NULL

#' is.finite and is.infinite return a vector of the same length as x, indicating which elements are finite (not infinite and not missing) or infinite.
is.nan <- function(x) NULL

#' Creates or coerces objects of type "numeric". is.numeric is a more general test of an object being interpretable as numbers.
is.numeric <- function(x) NULL

#' A simple S3 class for representing numeric versions including package versions, and associated methods.
is.numeric_version <- function(x) NULL

#' A function mostly for internal use. It returns TRUE if the object x has the R internal OBJECT bit set, and FALSE otherwise. The OBJECT bit is set when a "class" attribute is added and removed when that attribute is removed, so this is a very efficient way to check if an object has a class attribute. (S4 objects always should.)
is.object <- function(x) NULL

#' The function factor is used to encode a vector as a factor (the terms ‘category’ and ‘enumerated type’ are also used for factors). If argument ordered is TRUE, the factor levels are assumed to be ordered. For compatibility with S there is also a function ordered.
is.ordered <- function(x) NULL

#' A simple S3 class for representing numeric versions including package versions, and associated methods.
is.package_version <- function(x) NULL

#' Functions to construct, coerce and check for both kinds of R lists.
is.pairlist <- function(x) NULL

#' Checks whether its argument is a (primitive) function.
is.primitive <- function(x) NULL

#' qr computes the QR decomposition of a matrix.
is.qr <- function(x) NULL

#' Creates or tests for objects of type "raw".
is.raw <- function(x) NULL

#' is.atomic returns TRUE if x is of an atomic type and FALSE otherwise. is.atomic(NULL) returns FALSE since R version 4.4.0.
is.recursive <- function(x) NULL

#' is.single reports an error. There are no single precision values in R.
is.single <- function(x) NULL

#' A ‘name’ (also known as a ‘symbol’) is a way to refer to R objects by name (rather than the value of the object, if any, bound to that name).
is.symbol <- function(x) NULL

#' table uses cross-classifying factors to build a contingency table of the counts at each combination of factor levels.
is.table <- function(x) NULL

#' Test if an object is not sorted (in increasing order), without the cost of sorting it.
is.unsorted <- function(x, na.rm = FALSE, strictly = FALSE) NULL

#' A vector in R is either an atomic vector i.e., one of the atomic types, see ‘Details’, or of type (typeof) or mode list or expression.
is.vector <- function(x, mode = "any") NULL

#' R possesses a simple generic function mechanism which can be used for an object-oriented style of programming. Method dispatch takes place based on the class of the first argument to the generic function.
isa <- function(x, what) NULL

#' Set, unset or query the debugging flag on a function. The text and condition arguments are the same as those that can be supplied via a call to browser. They can be retrieved by the user once the browser has been entered, and provide a mechanism to allow users to identify which breakpoint has been activated.
isdebugged <- function(fun, signature = NULL) NULL

#' Functions to create, open and close connections, i.e., “generalized files”, such as possibly compressed files, URLs, pipes, etc.
isIncomplete <- function(con) NULL

#' Functions to load and unload name spaces.
isNamespaceLoaded <- function(name) NULL

#' Convenience wrappers to create date-times from numeric representations.
ISOdatetime <- function(year, month, day, hour, min, sec, tz = "") NULL

#' Functions to create, open and close connections, i.e., “generalized files”, such as possibly compressed files, URLs, pipes, etc.
isOpen <- function(con, rw = "") NULL

#' These functions provide a mechanism for handling unusual conditions, including errors and warnings.
isRestart <- function(x) NULL

#' Tests whether the object is an instance of an S4 class.
isS4 <- function(object) NULL

#' Functions to re-position connections.
isSeekable <- function(con) NULL

#' Generic function to test if object is symmetric or not. Currently only a matrix method is implemented, where a complex matrix Z must be “Hermitian” for isSymmetric(Z) to be true.
isSymmetric <- function(object, ...) NULL

#' Generic function to test if object is symmetric or not. Currently only a matrix method is implemented, where a complex matrix Z must be “Hermitian” for isSymmetric(Z) to be true.
isSymmetric <- function(object, tol = 100 * .Machine$double.eps, tol1 = 8 * tol, ...) NULL

#' Add a small amount of noise to a numeric vector.
jitter <- function(x, factor = 1, amount = NULL) NULL

#' The condition number of a regular (square) matrix is the product of the norm of the matrix and the norm of its inverse (or pseudo-inverse), and hence depends on the kind of matrix-norm.
kappa <- function(z, ...) NULL

#' The condition number of a regular (square) matrix is the product of the norm of the matrix and the norm of its inverse (or pseudo-inverse), and hence depends on the kind of matrix-norm.
kappa <- function(z, exact = FALSE, norm = NULL, method = c("qr", "direct"), inv_z = solve(z), triangular = FALSE, uplo = "U", ...) NULL

#' Computes the generalised Kronecker product of two arrays, X and Y.
kronecker <- function(X, Y, FUN = "*", make.dimnames = FALSE, ...) NULL

#' Report on localization information.
l10n_info <- function() NULL

#' Compute the singular-value decomposition of a rectangular matrix.
La.svd <- function(x, nu = min(n, p), nv = min(n, p)) NULL

#' Report the name of the shared object file with LAPACK implementation in use.
La_library <- function() NULL

#' Report the version of LAPACK in use.
La_version <- function() NULL

#' Find a suitable set of labels from an object for use in printing or plotting, for example. A generic function.
labels <- function(object, ...) NULL

#' lapply returns a list of the same length as X, each element of which is the result of applying FUN to the corresponding element of X.
lapply <- function(X, FUN, ...) NULL

#' Get or set the length of vectors (including lists) and factors, and of any other R object for which a method has been defined.
length <- function(x) NULL

#' Get the length of each element of a list or atomic vector (is.atomic) as an integer or numeric vector.
lengths <- function(x, use.names = TRUE) NULL

#' levels provides access to the levels attribute of a variable. The first form returns the value of the levels of its argument and the second sets the attribute.
levels <- function(x) NULL

#' Report version of libcurl in use.
libcurlVersion <- function() NULL

#' library and require load and attach add-on packages.
library <- function(package, help, pos = 2, lib.loc = NULL, character.only = FALSE, logical.return = FALSE, warn.conflicts, quietly = FALSE, verbose = getOption("verbose"), mask.ok, exclude, include.only, attach.required = missing(include.only)) NULL

#' Load the specified file of compiled code if it has not been loaded already, or unloads it.
library.dynam <- function(chname, package, lib.loc, verbose = getOption("verbose"), file.ext = .Platform$dynlib.ext, ...) NULL

#' Load the specified file of compiled code if it has not been loaded already, or unloads it.
library.dynam.unload <- function(chname, libpath, verbose = getOption("verbose"), file.ext = .Platform$dynlib.ext) NULL

#' The license terms under which R is distributed.
licence <- function() NULL

#' The license terms under which R is distributed.
license <- function() NULL

#' Functions to construct, coerce and check for both kinds of R lists.
list <- function(...) NULL

#' These functions produce a character vector of the names of files or directories in the named directory.
list.dirs <- function(path = ".", full.names = TRUE, recursive = TRUE) NULL

#' These functions produce a character vector of the names of files or directories in the named directory.
list.files <- function(path = ".", pattern = NULL, all.files = FALSE, full.names = FALSE, recursive = FALSE, ignore.case = FALSE, include.dirs = FALSE, no.. = FALSE) NULL

#' Create a data frame from a list of variables.
list2DF <- function(x = list(), nrow = 0) NULL

#' From a named list x, create an environment containing all list components as objects, or “multi-assign” from x into a pre-existing environment.
list2env <- function(x, envir = NULL, parent = parent.frame(), hash = (length(x) > 100), size = max(29L, length(x))) NULL

#' Reload datasets written with the function save.
load <- function(file, envir = parent.frame(), verbose = FALSE) NULL

#' Functions to load and unload name spaces.
loadedNamespaces <- function() NULL

#' Functions to load and unload name spaces.
loadNamespace <- function(package, lib.loc = NULL, keep.source = getOption("keep.source.pkgs"), partial = FALSE, versionCheck = NULL, keep.parse.data = getOption("keep.parse.data.pkgs")) NULL

#' Evaluate an R expression in a specified environment.
local <- function(expr, envir = new.env()) NULL

#' These functions represent an interface for adjustments to environments and bindings within environments. They allow for locking environments as well as individual bindings, and for linking a variable to a function.
lockBinding <- function(sym, env) NULL

#' These functions represent an interface for adjustments to environments and bindings within environments. They allow for locking environments as well as individual bindings, and for linking a variable to a function.
lockEnvironment <- function(env, bindings = FALSE) NULL

#' Create or test for objects of type "logical", and the basic logical constants.
logical <- function(length = 0) NULL

#' Returns a matrix of logicals the same size of a given matrix with entries TRUE in the lower or upper triangle.
lower.tri <- function(x, diag = FALSE) NULL

#' ls and objects return a vector of character strings giving the names of the objects in the specified environment. When invoked with no argument at the top level prompt, ls shows what data sets and functions a user has defined. When invoked with no argument inside a function, ls returns the names of the function's local variables: this is useful in conjunction with browser.
ls <- function(name, pos = -1L, envir = as.environment(pos), all.names = FALSE, pattern, sorted = TRUE) NULL

#' Make syntactically valid names out of character vectors.
make.names <- function(names, unique = FALSE, allow_ = TRUE) NULL

#' Makes the elements of a character vector unique by appending sequence numbers to duplicates.
make.unique <- function(names, sep = ".") NULL

#' These functions represent an interface for adjustments to environments and bindings within environments. They allow for locking environments as well as individual bindings, and for linking a variable to a function.
makeActiveBinding <- function(sym, fun, env) NULL

#' uses a binary function to successively combine the elements of a given vector and a possibly given initial value.
Map <- function(f, ...) NULL

#' mapply is a multivariate version of sapply. mapply applies FUN to the first elements of each ... argument, the second elements, the third elements, and so on. Arguments are recycled if necessary.
mapply <- function(FUN, ..., MoreArgs = NULL, SIMPLIFY = TRUE, USE.NAMES = TRUE) NULL

#' For a contingency table in array form, compute the sum of table entries for a given margin or set of margins.
marginSums <- function(x, margin = NULL) NULL

#' mat.or.vec creates an nr by nc zero matrix if nc is greater than 1, and a zero vector of length nr if nc equals 1.
mat.or.vec <- function(nr, nc) NULL

#' match returns a vector of the positions of (first) matches of its first argument in its second.
match <- function(x, table, nomatch = NA_integer_, incomparables = NULL) NULL

#' match.arg matches a character arg against a table of candidate values as specified by choices.
match.arg <- function(arg, choices, several.ok = FALSE) NULL

#' match.call returns a call in which all of the specified arguments are specified by their full names.
match.call <- function(definition = sys.function(sys.parent()), call = sys.call(sys.parent()), expand.dots = TRUE, envir = parent.frame(2L)) NULL

#' When called inside functions that take a function as argument, extract the desired function object while avoiding undesired matching to objects of other types.
match.fun <- function(FUN, descend = TRUE) NULL

#' matrix creates a matrix from the given set of values.
matrix <- function(data = NA, nrow = 1, ncol = 1, byrow = FALSE, dimnames = NULL) NULL

#' Generic function for the (trimmed) arithmetic mean.
mean <- function(x, ...) NULL

#' Generic function for the (trimmed) arithmetic mean.
mean <- function(x, trim = 0, na.rm = FALSE, ...) NULL

#' Query and set the maximal size of the vector heap and the maximal number of heap nodes for the current R process.
mem.maxVSize <- function(vsize = 0) NULL

#' In-memory compression or decompression for raw vectors.
memCompress <- function(from, type = c("gzip", "bzip2", "xz", "none")) NULL

#' Lists the usage of the cons cells by SEXPREC type.
memory.profile <- function() NULL

#' Merge two data frames by common columns or row names, or do other versions of database join operations.
merge <- function(x, y, ...) NULL

#' Merge two data frames by common columns or row names, or do other versions of database join operations.
merge <- function(x, y, by = intersect(names(x), names(y)), by.x = by, by.y = by, all = FALSE, all.x = all, all.y = all, sort = TRUE, suffixes = c(".x",".y"), no.dups = TRUE, incomparables = NULL, ...) NULL

#' Generate a diagnostic message from its arguments.
message <- function(..., domain = NULL, appendLF = TRUE) NULL

#' Search by name for an object (get) or zero or more objects (mget).
mget <- function(x, envir = as.environment(-1), mode = "any", ifnotfound, inherits = FALSE) NULL

#' missing can be used to test whether a value was specified as an argument to a function.
missing <- function(x) NULL

#' Basic functions which support complex arithmetic in R, in addition to the arithmetic operators +, -, *, /, and ^.
Mod <- function(z) NULL

#' Get or set the ‘mode’ (a kind of ‘type’), or the storage mode of an R object.
mode <- function(x) NULL

#' Transform objects for matching via match(), think “match form” -> "mtfrm". base provides the S3 generic and a default plus "POSIXct" and "POSIXlt" methods.
mtfrm <- function(x) NULL

#' R possesses a simple generic function mechanism which can be used for an object-oriented style of programming. Method dispatch takes place based on the class of the first argument to the generic function.
nameOfClass <- function(x) NULL

#' Functions to get or set the names of an object.
names <- function(x) NULL

#' When used inside a function body, nargs returns the number of arguments supplied to that function, including positional arguments left blank.
nargs <- function() NULL

#' nchar takes a character vector as an argument and returns a vector whose elements contain the sizes of the corresponding elements of x. Internally, it is a generic, for which methods can be defined (see InternalMethods).
nchar <- function(x, type = "chars", allowNA = FALSE, keepNA = NA) NULL

#' nrow and ncol return the number of rows or columns present in x. NCOL and NROW do the same treating a vector as 1-column matrix, even a 0-length vector, compatibly with as.matrix() or cbind(), see the example.
NCOL <- function(x) NULL

#' nrow and ncol return the number of rows or columns present in x. NCOL and NROW do the same treating a vector as 1-column matrix, even a 0-length vector, compatibly with as.matrix() or cbind(), see the example.
ncol <- function(x) NULL

#' uses a binary function to successively combine the elements of a given vector and a possibly given initial value.
Negate <- function(f) NULL

#' Get, set, test for and create environments.
new.env <- function(hash = TRUE, parent = parent.frame(), size = 29L) NULL

#' Translation of text messages typically from calls to stop(), warning(), or message() happens when Native Language Support (NLS) was enabled in this build of R as it is almost always, see also the bindtextdomain() example.
ngettext <- function(n, msg1, msg2, domain = NULL) NULL

#' Return the number of levels which its argument has.
nlevels <- function(x) NULL

#' Print character strings without quotes.
noquote <- function(obj, right = FALSE) NULL

#' Computes a matrix norm of x using LAPACK. The norm can be the one ("O") norm, the infinity ("I") norm, the Frobenius ("F") norm, the maximum modulus ("M") among elements of a matrix, or the “spectral” or "2"-norm, as determined by the value of type.
norm <- function(x, type = c("O", "I", "F", "M", "2")) NULL

#' Convert file paths to canonical form for the platform, to display them in a user-understandable form and so that relative and absolute paths can be compared.
normalizePath <- function(path, winslash = "\\", mustWork = NA) NULL

#' nrow and ncol return the number of rows or columns present in x. NCOL and NROW do the same treating a vector as 1-column matrix, even a 0-length vector, compatibly with as.matrix() or cbind(), see the example.
nrow <- function(x) NULL

#' nrow and ncol return the number of rows or columns present in x. NCOL and NROW do the same treating a vector as 1-column matrix, even a 0-length vector, compatibly with as.matrix() or cbind(), see the example.
NROW <- function(x) NULL

#' Creates or coerces objects of type "numeric". is.numeric is a more general test of an object being interpretable as numbers.
numeric <- function(length = 0) NULL

#' A simple S3 class for representing numeric versions including package versions, and associated methods.
numeric_version <- function(x, strict = TRUE) NULL

#' nchar takes a character vector as an argument and returns a vector whose elements contain the sizes of the corresponding elements of x. Internally, it is a generic, for which methods can be defined (see InternalMethods).
nzchar <- function(x, keepNA = FALSE) NULL

#' ls and objects return a vector of character strings giving the names of the objects in the specified environment. When invoked with no argument at the top level prompt, ls shows what data sets and functions a user has defined. When invoked with no argument inside a function, ls returns the names of the function's local variables: this is useful in conjunction with browser.
objects <- function(name, pos= -1L, envir = as.environment(pos), all.names = FALSE, pattern, sorted = TRUE) NULL

#' R possesses a simple generic function mechanism which can be used for an object-oriented style of programming. Method dispatch takes place based on the class of the first argument to the generic function.
oldClass <- function(x) NULL

#' Information about time zones in R. Sys.timezone returns the name of the current time zone.
OlsonNames <- function(tzdir = NULL) NULL

#' on.exit records the expression given as its argument as needing to be executed when the current function exits (either naturally or as the result of an error). This is useful for resetting graphical parameters or performing other cleanup actions.
on.exit <- function(expr = NULL, add = FALSE, after = TRUE) NULL

#' Functions to create, open and close connections, i.e., “generalized files”, such as possibly compressed files, URLs, pipes, etc.
open <- function(con, ...) NULL

#' Functions to create, open and close connections, i.e., “generalized files”, such as possibly compressed files, URLs, pipes, etc.
open <- function(con, open = "r", blocking = TRUE, ...) NULL

#' Allow the user to set and examine a variety of global options which affect the way in which R computes and displays its results.
options <- function(...) NULL

#' order returns a permutation which rearranges its first argument into ascending or descending order, breaking ties by further arguments. sort.list does the same, using only one argument. See the examples for how to use these functions to sort data frames, etc.
order <- function(..., na.last = TRUE, decreasing = FALSE, method = c("auto", "shell", "radix")) NULL

#' The function factor is used to encode a vector as a factor (the terms ‘category’ and ‘enumerated type’ are also used for factors). If argument ordered is TRUE, the factor levels are assumed to be ordered. For compatibility with S there is also a function ordered.
ordered <- function(x = character(), ...) NULL

#' The outer product of the arrays X and Y is the array A with dimension c(dim(X), dim(Y)) where element A[c(arrayindex.x, arrayindex.y)] = FUN(X[arrayindex.x], Y[arrayindex.y], ...).
outer <- function(X, Y, FUN = "*", ...) NULL

#' A simple S3 class for representing numeric versions including package versions, and associated methods.
package_version <- function(x, strict = TRUE) NULL

#' These functions allow users to set actions to be taken before packages are attached/detached and namespaces are (un)loaded.
packageEvent <- function(pkgname, event = c("onLoad", "attach", "detach", "onUnload")) NULL

#' Find the paths to one or more packages.
packageNotFoundError <- function(package, lib.loc, call = NULL) NULL

#' Generate a diagnostic message from its arguments.
packageStartupMessage <- function(..., domain = NULL, appendLF = TRUE) NULL

#' Functions to construct, coerce and check for both kinds of R lists.
pairlist <- function(...) NULL

#' Get, set, test for and create environments.
parent.env <- function(env) NULL

#' These functions provide access to environments (‘frames’ in S terminology) associated with functions further up the calling stack.
parent.frame <- function(n = 1) NULL

#' parse() returns the parsed but unevaluated expressions in an expression, a “list” of calls.
parse <- function(file = "", n = NULL, text = NULL, prompt = "?", keep.source = getOption("keep.source"), srcfile, encoding = "unknown") NULL

#' Concatenate vectors after converting to character. Concatenation happens in two basically different ways, determined by collapse being a string or not.
paste0 <- function(..., collapse = NULL, recycle0 = FALSE) NULL

#' Expand a path name, for example by replacing a leading tilde by the user's home directory (if defined on that platform).
path.expand <- function(path) NULL

#' Find the paths to one or more packages.
path.package <- function(package, quiet = FALSE) NULL

#' Report some of the configuration options of the version of PCRE in use in this R session.
pcre_config <- function() NULL

#' Functions to create, open and close connections, i.e., “generalized files”, such as possibly compressed files, URLs, pipes, etc.
pipe <- function(description, open = "", encoding = getOption("encoding")) NULL

#' Generic function for plotting of R objects.
plot <- function(x, y, ...) NULL

#' pmatch seeks matches for the elements of its first argument among those of its second.
pmatch <- function(x, table, nomatch = NA_integer_, duplicates.ok = FALSE) NULL

#' Find zeros of a real or complex polynomial.
polyroot <- function(z) NULL

#' Returns the environment at a specified position in the search path.
pos.to.env <- function(x) NULL

#' uses a binary function to successively combine the elements of a given vector and a possibly given initial value.
Position <- function(f, x, right = FALSE, nomatch = NA_integer_) NULL

#' Compute a sequence of about n+1 equally spaced ‘round’ values which cover the range of the values in x. The values are chosen so that they are 1, 2 or 5 times a power of 10.
pretty <- function(x, ...) NULL

#' Compute a sequence of about n+1 equally spaced ‘round’ values which cover the range of the values in x. The values are chosen so that they are 1, 2 or 5 times a power of 10.
pretty <- function(x, n = 5, min.n = n %/% 3, shrink.sml = 0.75, high.u.bias = 1.5, u5.bias = .5 + 1.5*high.u.bias, eps.correct = 0, f.min = 2^-20, ...) NULL

#' formatC() formats numbers individually and flexibly using C style format specifications.
prettyNum <- function(x, big.mark = "", big.interval = 3L, small.mark = "", small.interval = 5L, decimal.mark = getOption("OutDec"), input.d.mark = decimal.mark, preserve.width = c("common", "individual", "none"), zero.print = NULL, replace.zero = FALSE, drop0trailing = FALSE, is.cmplx = NA, ...) NULL

#' print prints its argument and returns it invisibly (via invisible(x)). It is a generic function which means that new printing methods can be easily added for new classes.
print <- function(x, ...) NULL

#' print prints its argument and returns it invisibly (via invisible(x)). It is a generic function which means that new printing methods can be easily added for new classes.
print <- function(x, quote = FALSE, max.levels = NULL, width = getOption("width"), ...) NULL

#' print prints its argument and returns it invisibly (via invisible(x)). It is a generic function which means that new printing methods can be easily added for new classes.
print <- function(x, digits = getOption("digits"), quote = FALSE, na.print = "", zero.print = "0", right = is.numeric(x) || is.complex(x), justify = "none", ...) NULL

#' print prints its argument and returns it invisibly (via invisible(x)). It is a generic function which means that new printing methods can be easily added for new classes.
print <- function(x, useSource = TRUE, ...) NULL

#' An earlier method for printing matrices, provided for S compatibility.
prmatrix <- function(x, rowlab =, collab =, quote = TRUE, right = FALSE, na.print = NULL, ...) NULL

#' proc.time determines how much real and CPU time (in seconds) the currently running R process has already taken.
proc.time <- function() NULL

#' prod returns the product of all the values present in its arguments.
prod <- function(..., na.rm = FALSE) NULL

#' Returns conditional proportions given margins, i.e., entries of x, divided by the appropriate marginal sums.
prop.table <- function(x, margin = NULL) NULL

#' Returns conditional proportions given margins, i.e., entries of x, divided by the appropriate marginal sums.
proportions <- function(x, margin = NULL) NULL

#' Retrieve or set the dimnames of an object.
provideDimnames <- function(x, sep = "", base = list(LETTERS), unique = TRUE) NULL

#' Functions to push back text lines onto a connection, and to enquire how many lines are currently pushed back.
pushBack <- function(data, connection, newLine = TRUE, encoding = c("", "bytes", "UTF-8")) NULL

#' The function quit or its alias q terminate the current R session.
q <- function(save = "default", status = 0, runLast = TRUE) NULL

#' qr computes the QR decomposition of a matrix.
qr <- function(x, ...) NULL

#' qr computes the QR decomposition of a matrix.
qr <- function(x, tol = 1e-07 , LAPACK = FALSE, ...) NULL

#' qr computes the QR decomposition of a matrix.
qr.coef <- function(qr, y) NULL

#' qr computes the QR decomposition of a matrix.
qr.fitted <- function(qr, y, k = qr$rank) NULL

#' Returns the original matrix from which the object was constructed or the components of the decomposition.
qr.Q <- function(qr, complete = FALSE, Dvec =) NULL

#' qr computes the QR decomposition of a matrix.
qr.qty <- function(qr, y) NULL

#' qr computes the QR decomposition of a matrix.
qr.qy <- function(qr, y) NULL

#' Returns the original matrix from which the object was constructed or the components of the decomposition.
qr.R <- function(qr, complete = FALSE) NULL

#' qr computes the QR decomposition of a matrix.
qr.resid <- function(qr, y) NULL

#' qr computes the QR decomposition of a matrix.
qr.solve <- function(a, b, tol = 1e-7) NULL

#' Returns the original matrix from which the object was constructed or the components of the decomposition.
qr.X <- function(qr, complete = FALSE, ncol =) NULL

#' The function quit or its alias q terminate the current R session.
quit <- function(save = "default", status = 0, runLast = TRUE) NULL

#' substitute returns the parse tree for the (unevaluated) expression expr, substituting any variables bound in env.
quote <- function(expr) NULL

#' A simple S3 class for representing numeric versions including package versions, and associated methods.
R_system_version <- function(x, strict = TRUE) NULL

#' range returns a vector containing the minimum and maximum of all the given arguments.
range <- function(..., na.rm = FALSE) NULL

#' range returns a vector containing the minimum and maximum of all the given arguments.
range <- function(..., na.rm = FALSE, finite = FALSE) NULL

#' Returns the sample ranks of the values in a vector. Ties (i.e., equal values) and missing values can be handled in several ways.
rank <- function(x, na.last = TRUE, ties.method = c("average", "first", "last", "random", "max", "min")) NULL

#' rapply is a recursive version of lapply with flexibility in how the result is structured (how = "..").
rapply <- function(object, f, classes = "ANY", deflt = NULL, how = c("unlist", "replace", "list"), ...) NULL

#' Creates or tests for objects of type "raw".
raw <- function(length = 0) NULL

#' Input and output raw connections.
rawConnection <- function(object, open = "r") NULL

#' Take a sequence of vector, matrix or data-frame arguments and combine by columns or rows, respectively. These are generic functions with methods for other R classes.
rbind <- function(..., deparse.level = 1) NULL

#' Take a sequence of vector, matrix or data-frame arguments and combine by columns or rows, respectively. These are generic functions with methods for other R classes.
rbind <- function(..., deparse.level = 1, make.row.names = TRUE, stringsAsFactors = FALSE, factor.exclude = TRUE) NULL

#' The condition number of a regular (square) matrix is the product of the norm of the matrix and the norm of its inverse (or pseudo-inverse), and hence depends on the kind of matrix-norm.
rcond <- function(x, norm = c("O","I","1"), triangular = FALSE, uplo = "U", ...) NULL

#' Basic functions which support complex arithmetic in R, in addition to the arithmetic operators +, -, *, /, and ^.
Re <- function(z) NULL

#' Reads or writes an R object from/to a file in Debian Control File format.
read.dcf <- function(file, fields = NULL, all = FALSE, keep.white = NULL) NULL

#' Read binary data from or write binary data to a connection or raw vector.
readBin <- function(con, what, n = 1L, size = NA_integer_, signed = TRUE, endian = .Platform$endian) NULL

#' Transfer character strings to and from connections, without assuming they are null-terminated on the connection.
readChar <- function(con, nchars, useBytes = FALSE) NULL

#' readline reads a line from the terminal (in interactive use).
readline <- function(prompt = "") NULL

#' Read some or all text lines from a connection.
readLines <- function(con = stdin(), n = -1L, ok = TRUE, warn = TRUE, encoding = "unknown", skipNul = FALSE) NULL

#' Functions to write a single R object to a file, and to restore it.
readRDS <- function(file, refhook = NULL) NULL

#' Read as file such as ‘.Renviron’ or ‘Renviron.site’ in the format described in the help for Startup, and set environment variables as defined in the file.
readRenviron <- function(path) NULL

#' Recall is used as a placeholder for the name of the function in which it is called. It allows the definition of recursive functions which still work after being renamed, see example below.
Recall <- function(...) NULL

#' uses a binary function to successively combine the elements of a given vector and a possibly given initial value.
Reduce <- function(f, x, init, right = FALSE, accumulate = FALSE, simplify = TRUE) NULL

#' Registers an R function to be called upon garbage collection of object or (optionally) at the end of an R session.
reg.finalizer <- function(e, f, onexit = FALSE) NULL

#' grep, grepl, regexpr, gregexpr, regexec and gregexec search for matches to argument pattern within each element of a character vector: they differ in the format of and amount of detail in the results.
regexec <- function(pattern, text, ignore.case = FALSE, perl = FALSE, fixed = FALSE, useBytes = FALSE) NULL

#' grep, grepl, regexpr, gregexpr, regexec and gregexec search for matches to argument pattern within each element of a character vector: they differ in the format of and amount of detail in the results.
regexpr <- function(pattern, text, ignore.case = FALSE, perl = FALSE, fixed = FALSE, useBytes = FALSE) NULL

#' Extract or replace matched substrings from match data obtained by regexpr, gregexpr, regexec or gregexec.
regmatches <- function(x, m, invert = FALSE) NULL

#' remove and rm are identical R functions that can be used to remove objects. These can be specified successively as character strings, or in the character vector list, or through a combination of both. All objects thus specified will be removed.
remove <- function(..., list = character(), pos = -1, envir = as.environment(pos), inherits = FALSE) NULL

#' rep replicates the values in x. It is a generic function, and the (internal) default method is described here.
rep <- function(x, ...) NULL

#' rep replicates the values in x. It is a generic function, and the (internal) default method is described here.
rep_len <- function(x, length.out) NULL

#' replace replaces the values in x with indices given in list by those given in values. If necessary, the values in values are recycled.
replace <- function(x, list, values) NULL

#' lapply returns a list of the same length as X, each element of which is the result of applying FUN to the corresponding element of X.
replicate <- function(n, expr, simplify = "array") NULL

#' library and require load and attach add-on packages.
require <- function(package, lib.loc = NULL, quietly = FALSE, warn.conflicts, character.only = FALSE, mask.ok, exclude, include.only, attach.required = missing(include.only)) NULL

#' Functions to load and unload name spaces.
requireNamespace <- function(package, ..., quietly = FALSE) NULL

#' These functions provide a mechanism for handling unusual conditions, including errors and warnings.
restartDescription <- function(r) NULL

#' These functions provide a mechanism for handling unusual conditions, including errors and warnings.
restartFormals <- function(r) NULL

#' This function marks an object so that a message is printed whenever the internal code copies the object. It is a major cause of hard-to-predict memory use in R.
retracemem <- function(x, previous = NULL) NULL

#' These functions provide the base mechanisms for defining new functions in the R language.
return <- function(value) NULL

#' A call to trace allows you to insert debugging code (e.g., a call to browser or recover) at chosen places in any function. A call to untrace cancels the tracing. Specified methods can be traced the same way, without tracing all calls to the generic function. Trace code (tracer) can be any R expression. Tracing can be temporarily turned on or off globally by calling tracingState.
returnValue <- function(default = NULL) NULL

#' rev provides a reversed version of its argument. It is generic function with a default method for vectors and one for dendrograms.
rev <- function(x) NULL

#' Compute the lengths and values of runs of equal values in a vector – or the reverse operation.
rle <- function(x) NULL

#' Returns a matrix of integers indicating their row number in a matrix-like object, or a factor indicating the row labels.
row <- function(x, as.factor = FALSE) NULL

#' All data frames have row names, a character vector of length the number of rows with no duplicates nor missing values.
row.names <- function(x) NULL

#' Retrieve or set the row or column names of a matrix-like object.
rownames <- function(x, do.NULL = TRUE, prefix = "row") NULL

#' Retrieve or set the row or column names of a matrix-like object.
rownames <- function(x) NULL

#' Compute column sums across rows of a numeric matrix-like object for each level of a grouping variable. rowsum is generic, with a method for data frames and a default method for vectors and matrices.
rowsum <- function(x, group, reorder = TRUE, ...) NULL

#' Compute column sums across rows of a numeric matrix-like object for each level of a grouping variable. rowsum is generic, with a method for data frames and a default method for vectors and matrices.
rowsum <- function(x, group, reorder = TRUE, na.rm = FALSE, ...) NULL

#' sample takes a sample of the specified size from the elements of x using either with or without replacement.
sample <- function(x, size, replace = FALSE, prob = NULL) NULL

#' lapply returns a list of the same length as X, each element of which is the result of applying FUN to the corresponding element of X.
sapply <- function(X, FUN, ..., simplify = TRUE, USE.NAMES = TRUE) NULL

#' save writes an external representation of R objects to the specified file. The objects can be read back from the file at a later date by using the function load or attach (or data in some cases).
save <- function(..., list = character(), file = stop("'file' must be specified"), ascii = FALSE, version = NULL, envir = parent.frame(), compress = isTRUE(!ascii), compression_level, eval.promises = TRUE, precheck = TRUE) NULL

#' scale is generic function whose default method centers and/or scales the columns of a numeric matrix.
scale <- function(x, center = TRUE, scale = TRUE) NULL

#' Read data into a vector or list from the console or file.
scan <- function(file = "", what = double(), nmax = -1, n = -1, sep = "", quote = if(identical(sep, "\n")) "" else "'\"", dec = ".", skip = 0, nlines = 0, na.strings = "NA", flush = FALSE, fill = FALSE, strip.white = FALSE, quiet = FALSE, blank.lines.skip = TRUE, multi.line = TRUE, comment.char = "", allowEscapes = FALSE, fileEncoding = "", encoding = "unknown", text, skipNul = FALSE) NULL

#' Gives a list of attached packages (see library), and R objects, usually data.frames.
search <- function() NULL

#' Gives a list of attached packages (see library), and R objects, usually data.frames.
searchpaths <- function() NULL

#' Functions to re-position connections.
seek <- function(con, ...) NULL

#' Functions to re-position connections.
seek <- function(con, where = NA, origin = "start", rw = "", ...) NULL

#' Generate regular sequences. seq is a standard generic with a default method. seq.int is a primitive which can be much faster but has a few restrictions. seq_along and seq_len are very fast primitives for two common cases.
seq <- function(...) NULL

#' Generate regular sequences. seq is a standard generic with a default method. seq.int is a primitive which can be much faster but has a few restrictions. seq_along and seq_len are very fast primitives for two common cases.
seq <- function(from = 1, to = 1, by = ((to - from)/(length.out - 1)), length.out = NULL, along.with = NULL, ...) NULL

#' Generate regular sequences. seq is a standard generic with a default method. seq.int is a primitive which can be much faster but has a few restrictions. seq_along and seq_len are very fast primitives for two common cases.
seq_along <- function(along.with) NULL

#' Generate regular sequences. seq is a standard generic with a default method. seq.int is a primitive which can be much faster but has a few restrictions. seq_along and seq_len are very fast primitives for two common cases.
seq_len <- function(length.out) NULL

#' The default method for sequence generates the sequence seq(from[i], by = by[i], length.out = nvec[i]) for each element i in the parallel (and recycled) vectors from, by and nvec. It then returns the result of concatenating those sequences.
sequence <- function(nvec, ...) NULL

#' The default method for sequence generates the sequence seq(from[i], by = by[i], length.out = nvec[i]) for each element i in the parallel (and recycled) vectors from, by and nvec. It then returns the result of concatenating those sequences.
sequence <- function(nvec, from = 1L, by = 1L, ...) NULL

#' A simple low-level interface for serializing to connections.
serialize <- function(object, connection, ascii, xdr = TRUE, version = NULL, refhook = NULL) NULL

#' Functions to create, open and close connections, i.e., “generalized files”, such as possibly compressed files, URLs, pipes, etc.
serverSocket <- function(port) NULL

#' Performs set union, intersection, (asymmetric!) difference, equality and membership on two vectors.
setdiff <- function(x, y) NULL

#' Performs set union, intersection, (asymmetric!) difference, equality and membership on two vectors.
setequal <- function(x, y) NULL

#' These functions allow users to set actions to be taken before packages are attached/detached and namespaces are (un)loaded.
setHook <- function(hookName, value, action = c("append", "prepend", "replace")) NULL

#' Functions to set CPU and/or elapsed time limits for top-level computations or the current session.
setTimeLimit <- function(cpu = Inf, elapsed = Inf, transient = FALSE) NULL

#' getwd returns an absolute filepath representing the current working directory of the R process; setwd(dir) is used to set the working directory to dir.
setwd <- function(dir) NULL

#' Display aspects of connections.
showConnections <- function(all = FALSE) NULL

#' Quote a string to be passed to an operating system shell.
shQuote <- function(string, type = c("sh", "csh", "cmd", "cmd2")) NULL

#' sign returns a vector with the signs of the corresponding elements of x (the sign of a real number is 1, 0, or -1 if the number is positive, zero, or negative, respectively).
sign <- function(x) NULL

#' These functions provide a mechanism for handling unusual conditions, including errors and warnings.
signalCondition <- function(cond) NULL

#' These functions provide a mechanism for handling unusual conditions, including errors and warnings.
simpleCondition <- function(message, call = NULL) NULL

#' lapply returns a list of the same length as X, each element of which is the result of applying FUN to the corresponding element of X.
simplify2array <- function(x, higher = TRUE, except = c(0L, 1L)) NULL

#' Create, coerce to or test for a double-precision vector.
single <- function(length = 0) NULL

#' sink diverts R output to a connection (and stops such diversions).
sink <- function(file = NULL, append = FALSE, type = c("output", "message"), split = FALSE) NULL

#' Returns a matrix of integers indicating the number of their slice in a given array.
slice.index <- function(x, MARGIN) NULL

#' Functions to create, open and close connections, i.e., “generalized files”, such as possibly compressed files, URLs, pipes, etc.
socketAccept <- function(socket, blocking = FALSE, open = "a+", encoding = getOption("encoding"), timeout = getOption("timeout"), options = getOption("socketOptions")) NULL

#' Functions to create, open and close connections, i.e., “generalized files”, such as possibly compressed files, URLs, pipes, etc.
socketConnection <- function(host = "localhost", port, server = FALSE, blocking = FALSE, open = "a+", encoding = getOption("encoding"), timeout = getOption("timeout"), options = getOption("socketOptions")) NULL

#' Waits for the first of several socket connections and server sockets to become available.
socketSelect <- function(socklist, write = FALSE, timeout = NULL) NULL

#' Functions to create, open and close connections, i.e., “generalized files”, such as possibly compressed files, URLs, pipes, etc.
socketTimeout <- function(socket, timeout = -1) NULL

#' This generic function solves the equation a %*% x = b for x, where b can be either a vector or a matrix.
solve <- function(a, b, ...) NULL

#' This generic function solves the equation a %*% x = b for x, where b can be either a vector or a matrix.
solve <- function(a, b, tol, LINPACK = FALSE, ...) NULL

#' Sort (or order) a vector or factor (partially) into ascending or descending order. For ordering along more than one variable, e.g., for sorting data frames, see order.
sort <- function(x, decreasing = FALSE, ...) NULL

#' Sort (or order) a vector or factor (partially) into ascending or descending order. For ordering along more than one variable, e.g., for sorting data frames, see order.
sort <- function(x, decreasing = FALSE, na.last = NA, ...) NULL

#' order returns a permutation which rearranges its first argument into ascending or descending order, breaking ties by further arguments. sort.list does the same, using only one argument. See the examples for how to use these functions to sort data frames, etc.
sort.list <- function(x, partial = NULL, na.last = TRUE, decreasing = FALSE, method = c("auto", "shell", "quick", "radix")) NULL

#' Generic function to sort an object in the order determined by one or more other objects, typically vectors. A method is defined for data frames to sort its rows (typically by one or more columns), and the default method handles vector-like objects.
sort_by <- function(x, y, ...) NULL

#' source causes R to accept its input from the named file or URL or connection or expressions directly. Input is read and parsed from that file until the end of the file is reached, then the parsed expressions are evaluated sequentially in the chosen environment.
source <- function(file, local = FALSE, echo = verbose, print.eval = echo, exprs, spaced = use_file, verbose = getOption("verbose"), prompt.echo = getOption("prompt"), max.deparse.length = 150, width.cutoff = 60L, deparseCtrl = "showAttributes", chdir = FALSE, catch.aborts = FALSE, encoding = getOption("encoding"), continue.echo = getOption("continue"), skip.echo = 0, keep.source = getOption("keep.source")) NULL

#' split divides the data in the vector x into the groups defined by f. The replacement forms replace values corresponding to such a division. unsplit reverses the effect of split.
split <- function(x, f, drop = FALSE, ...) NULL

#' split divides the data in the vector x into the groups defined by f. The replacement forms replace values corresponding to such a division. unsplit reverses the effect of split.
split <- function(x, f, drop = FALSE, sep = ".", lex.order = FALSE, ...) NULL

#' A wrapper for the C function sprintf, that returns a character vector containing a formatted combination of text and variable values.
sprintf <- function(fmt, ...) NULL

#' Single or double quote text by combining with appropriate single or double left and right quotation marks.
sQuote <- function(x, q = getOption("useFancyQuotes")) NULL

#' These functions are for working with source files and more generally with “source references” ("srcref"), i.e., references to source code. The resulting data is used for printing and source level debugging, and is typically available in interactive R sessions, namely when options(keep.source = TRUE).
srcfile <- function(filename, encoding = getOption("encoding"), Enc = "unknown") NULL

#' These functions are for working with source files and more generally with “source references” ("srcref"), i.e., references to source code. The resulting data is used for printing and source level debugging, and is typically available in interactive R sessions, namely when options(keep.source = TRUE).
srcfilealias <- function(filename, srcfile) NULL

#' These functions are for working with source files and more generally with “source references” ("srcref"), i.e., references to source code. The resulting data is used for printing and source level debugging, and is typically available in interactive R sessions, namely when options(keep.source = TRUE).
srcfilecopy <- function(filename, lines, timestamp = Sys.time(), isFile = FALSE) NULL

#' These functions are for working with source files and more generally with “source references” ("srcref"), i.e., references to source code. The resulting data is used for printing and source level debugging, and is typically available in interactive R sessions, namely when options(keep.source = TRUE).
srcref <- function(srcfile, lloc) NULL

#' The function standardGeneric initiates dispatch of S4 methods: see the references and the documentation of the methods package. Usually, calls to this function are generated automatically and not explicitly by the programmer.
standardGeneric <- function(f, fdef) NULL

#' Determines if entries of x start or end with string (entries of) prefix or suffix respectively, where strings are recycled to common lengths.
startsWith <- function(x, prefix) NULL

#' stop stops execution of the current expression and executes an error action.
stop <- function(..., call. = TRUE, domain = NULL) NULL

#' If any of the expressions (in ... or exprs) are not all TRUE, stop is called, producing an error message indicating the first expression which was not (all) true.
stopifnot <- function(..., exprs, exprObject, local = TRUE) NULL

#' Get or set the ‘mode’ (a kind of ‘type’), or the storage mode of an R object.
storage.mode <- function(x) NULL

#' parse() returns the parsed but unevaluated expressions in an expression, a “list” of calls.
str2expression <- function(text) NULL

#' parse() returns the parsed but unevaluated expressions in an expression, a “list” of calls.
str2lang <- function(s) NULL

#' Functions to convert between character representations and objects of classes "POSIXlt" and "POSIXct" representing calendar dates and times.
strftime <- function(x, format = "", tz = "", usetz = FALSE, ...) NULL

#' Functions to convert between character representations and objects of classes "POSIXlt" and "POSIXct" representing calendar dates and times.
strptime <- function(x, format, tz = "") NULL

#' Repeat the character strings in a character vector a given number of times (i.e., concatenate the respective numbers of copies of the strings).
strrep <- function(x, times) NULL

#' Split the elements of a character vector x into substrings according to the matches to substring split within them.
strsplit <- function(x, split, fixed = FALSE, perl = FALSE, useBytes = FALSE) NULL

#' Convert strings to integers according to the given base using the C function strtol, or choose a suitable base following the C rules.
strtoi <- function(x, base = 0L) NULL

#' Trim character strings to specified display widths.
strtrim <- function(x, width) NULL

#' structure returns the given object with further attributes set.
structure <- function(.Data, ...) NULL

#' Each character string in the input is first split into paragraphs (or lines containing whitespace only). The paragraphs are then formatted by breaking lines at word boundaries. The target columns for wrapping lines and the indentation of the first and all subsequent lines of a paragraph can be controlled independently.
strwrap <- function(x, width = 0.9 * getOption("width"), indent = 0, exdent = 0, prefix = "", simplify = TRUE, initial = prefix) NULL

#' grep, grepl, regexpr, gregexpr, regexec and gregexec search for matches to argument pattern within each element of a character vector: they differ in the format of and amount of detail in the results.
sub <- function(pattern, replacement, x, ignore.case = FALSE, perl = FALSE, fixed = FALSE, useBytes = FALSE) NULL

#' Return subsets of vectors, matrices or data frames which meet conditions.
subset <- function(x, ...) NULL

#' Return subsets of vectors, matrices or data frames which meet conditions.
subset <- function(x, subset, ...) NULL

#' Return subsets of vectors, matrices or data frames which meet conditions.
subset <- function(x, subset, select, drop = FALSE, ...) NULL

#' substitute returns the parse tree for the (unevaluated) expression expr, substituting any variables bound in env.
substitute <- function(expr, env) NULL

#' Extract or replace substrings in a character vector.
substr <- function(x, start, stop) NULL

#' Extract or replace substrings in a character vector.
substring <- function(text, first, last = 1000000L) NULL

#' sum returns the sum of all the values present in its arguments.
sum <- function(..., na.rm = FALSE) NULL

#' summary is a generic function used to produce result summaries of the results of various model fitting functions. The function invokes particular methods which depend on the class of the first argument.
summary <- function(object, ...) NULL

#' summary is a generic function used to produce result summaries of the results of various model fitting functions. The function invokes particular methods which depend on the class of the first argument.
summary <- function(object, ..., digits, quantile.type = 7) NULL

#' summary is a generic function used to produce result summaries of the results of various model fitting functions. The function invokes particular methods which depend on the class of the first argument.
summary <- function(object, maxsum = 7, digits = max(3, getOption("digits")-3), ...) NULL

#' summary is a generic function used to produce result summaries of the results of various model fitting functions. The function invokes particular methods which depend on the class of the first argument.
summary <- function(object, maxsum = 100, ...) NULL

#' Generate a diagnostic message from its arguments.
suppressMessages <- function(expr, classes = "message") NULL

#' Generate a diagnostic message from its arguments.
suppressPackageStartupMessages <- function(expr) NULL

#' Generates a warning message that corresponds to its argument(s) and (optionally) the expression or function from which it was called.
suppressWarnings <- function(expr, classes = "warning") NULL

#' These functions provide a mechanism for handling unusual conditions, including errors and warnings.
suspendInterrupts <- function(expr) NULL

#' Compute the singular-value decomposition of a rectangular matrix.
svd <- function(x, nu = min(n, p), nv = min(n, p), LINPACK = FALSE) NULL

#' Return an array obtained from an input array by sweeping out a summary statistic.
sweep <- function(x, MARGIN, STATS, FUN = "-", check.margin = TRUE, ...) NULL

#' switch evaluates EXPR and accordingly chooses one of the further arguments (in ...).
switch <- function(EXPR, ...) NULL

#' These functions provide a low-level interface to the computer's file system.
Sys.chmod <- function(paths, mode = "0777", use_umask = TRUE) NULL

#' Sys.getenv obtains the values of the environment variables.
Sys.getenv <- function(x = NULL, unset = "", names = NA) NULL

#' Get the process ID of the R Session. It is guaranteed by the operating system that two R sessions running simultaneously will have different IDs, but it is possible that R sessions running at different times will have the same ID.
Sys.getpid <- function() NULL

#' Function to do wildcard expansion (also known as ‘globbing’) on file paths.
Sys.glob <- function(paths, dirmark = FALSE) NULL

#' Reports system and user information.
Sys.info <- function() NULL

#' Get details of the numerical and monetary representations in the current locale.
Sys.localeconv <- function() NULL

#' These functions provide access to environments (‘frames’ in S terminology) associated with functions further up the calling stack.
sys.on.exit <- function() NULL

#' These functions provide access to environments (‘frames’ in S terminology) associated with functions further up the calling stack.
sys.parent <- function(n = 1) NULL

#' Find out if a file path is a symbolic link, and if so what it is linked to, via the system call readlink.
Sys.readlink <- function(paths) NULL

#' Sys.setenv sets environment variables (for other processes called from within R or future calls to Sys.getenv from this R process).
Sys.setenv <- function(...) NULL

#' Uses system calls to set the times on a file or directory.
Sys.setFileTime <- function(path, time) NULL

#' Translation of text messages typically from calls to stop(), warning(), or message() happens when Native Language Support (NLS) was enabled in this build of R as it is almost always, see also the bindtextdomain() example.
Sys.setLanguage <- function(lang, unset = "en") NULL

#' Suspend execution of R expressions for a specified time interval.
Sys.sleep <- function(time) NULL

#' Parses expressions in the given file, and then successively evaluates them in the specified environment.
sys.source <- function(file, envir = baseenv(), chdir = FALSE, keep.source = getOption("keep.source.pkgs"), keep.parse.data = getOption("keep.parse.data.pkgs"), toplevel.env = as.environment(envir)) NULL

#' These functions provide access to environments (‘frames’ in S terminology) associated with functions further up the calling stack.
sys.status <- function() NULL

#' Sys.time and Sys.Date returns the system's idea of the current date with and without time.
Sys.time <- function() NULL

#' Information about time zones in R. Sys.timezone returns the name of the current time zone.
Sys.timezone <- function(location = TRUE) NULL

#' These functions provide a low-level interface to the computer's file system.
Sys.umask <- function(mode = NA) NULL

#' This is an interface to the system command which, or to an emulation on Windows.
Sys.which <- function(names) NULL

#' system invokes the OS command specified by command.
system <- function(command, intern = FALSE, ignore.stdout = FALSE, ignore.stderr = FALSE, wait = TRUE, input = NULL, show.output.on.console = TRUE, minimized = FALSE, invisible = TRUE, timeout = 0, receive.console.signals = wait) NULL

#' Finds the full file names of files in packages etc.
system.file <- function(..., package = "base", lib.loc = NULL, mustWork = FALSE) NULL

#' Return CPU (and other) times that expr used.
system.time <- function(expr, gcFirst = TRUE) NULL

#' system2 invokes the OS command specified by command.
system2 <- function(command, args = character(), stdout = "", stderr = "", stdin = "", input = NULL, env = character(), wait = TRUE, minimized = FALSE, invisible = TRUE, timeout = 0, receive.console.signals = wait) NULL

#' Given a matrix or data.frame x, t returns the transpose of x.
t <- function(x) NULL

#' table uses cross-classifying factors to build a contingency table of the counts at each combination of factor levels.
table <- function(..., exclude = if (useNA == "no") c(NA, NaN), useNA = c("no", "ifany", "always"), dnn = list.names(...), deparse.level = 1) NULL

#' tabulate takes the integer-valued vector bin and counts the number of times each integer occurs in it.
tabulate <- function(bin, nbins = max(1, bin, na.rm = TRUE)) NULL

#' Tailcall and Exec allow writing more stack-space-efficient recursive functions in R.
Tailcall <- function(FUN, ...) NULL

#' Apply a function to each cell of a ragged array, that is to each (non-empty) group of values or data rows given by a unique combination of the levels of certain factors.
tapply <- function(X, INDEX, FUN = NULL, ..., default = NA, simplify = TRUE) NULL

#' This provides an entirely R-language mechanism for managing callbacks or actions that are invoked at the conclusion of each top-level task. Essentially, we register a single R function from this manager with the underlying, native task-callback mechanism and this function handles invoking the other R callbacks under the control of the manager. The manager consists of a collection of functions that access shared variables to manage the list of user-level callbacks.
taskCallbackManager <- function(handlers = list(), registered = FALSE, verbose = FALSE) NULL

#' Given matrices x and y as arguments, return a matrix cross-product. This is formally equivalent to (but faster than) the call t(x) %*% y (crossprod) or x %*% t(y) (tcrossprod).
tcrossprod <- function(x, y = NULL, ...) NULL

#' tempfile returns a vector of character strings which can be used as names for temporary files.
tempdir <- function(check = FALSE) NULL

#' tempfile returns a vector of character strings which can be used as names for temporary files.
tempfile <- function(pattern = "file", tmpdir = tempdir(), fileext = "") NULL

#' Input and output text connections.
textConnection <- function(object, open = "r", local = FALSE, name = deparse1(substitute(object)), encoding = c("", "bytes", "UTF-8")) NULL

#' Input and output text connections.
textConnectionValue <- function(con) NULL

#' Translate characters in character vectors, in particular from upper to lower case or vice versa.
tolower <- function(x) NULL

#' Finding the top level environment from an environment envir and its enclosing environments.
topenv <- function(envir = parent.frame(), matchThisEnv = getOption("topLevelEnvironment")) NULL

#' This is a helper function for format to produce a single character string describing an R object.
toString <- function(x, ...) NULL

#' This is a helper function for format to produce a single character string describing an R object.
toString <- function(x, width = NULL, ...) NULL

#' Translate characters in character vectors, in particular from upper to lower case or vice versa.
toupper <- function(x) NULL

#' A call to trace allows you to insert debugging code (e.g., a call to browser or recover) at chosen places in any function. A call to untrace cancels the tracing. Specified methods can be traced the same way, without tracing all calls to the generic function. Trace code (tracer) can be any R expression. Tracing can be temporarily turned on or off globally by calling tracingState.
trace <- function(what, tracer, exit, at, print, signature, where = topenv(parent.frame()), edit = FALSE) NULL

#' By default traceback() prints the call stack of the last uncaught error, i.e., the sequence of calls that lead to the error. This is useful when an error occurs with an unidentifiable error message. It can also be used to print the current stack or arbitrary lists of calls.
traceback <- function(x = NULL, max.lines = getOption("traceback.max.lines", getOption("deparse.max.lines", -1L))) NULL

#' This function marks an object so that a message is printed whenever the internal code copies the object. It is a major cause of hard-to-predict memory use in R.
tracemem <- function(x) NULL

#' A call to trace allows you to insert debugging code (e.g., a call to browser or recover) at chosen places in any function. A call to untrace cancels the tracing. Specified methods can be traced the same way, without tracing all calls to the generic function. Trace code (tracer) can be any R expression. Tracing can be temporarily turned on or off globally by calling tracingState.
tracingState <- function(on = NULL) NULL

#' transform is a generic function, which—at least currently—only does anything useful with data frames. transform.default converts its first argument to a data frame if possible and calls transform.data.frame.
transform <- function(`_data`, ...) NULL

#' Remove leading and/or trailing whitespace from character strings.
trimws <- function(x, which = c("both", "left", "right"), whitespace = "[ \t\r\n]") NULL

#' Functions to re-position connections.
truncate <- function(con, ...) NULL

#' try is a wrapper to run an expression that might fail and allow the user's code to handle error-recovery.
try <- function(expr, silent = FALSE, outFile = getOption("try.outFile", default = stderr())) NULL

#' These functions provide a mechanism for handling unusual conditions, including errors and warnings.
tryCatch <- function(expr, ..., finally) NULL

#' These functions provide a mechanism for handling unusual conditions, including errors and warnings.
tryInvokeRestart <- function(r, ...) NULL

#' typeof determines the (R internal) type or storage mode of any object
typeof <- function(x) NULL

#' R possesses a simple generic function mechanism which can be used for an object-oriented style of programming. Method dispatch takes place based on the class of the first argument to the generic function.
unclass <- function(x) NULL

#' Set, unset or query the debugging flag on a function. The text and condition arguments are the same as those that can be supplied via a call to browser. They can be retrieved by the user once the browser has been entered, and provide a mechanism to allow users to identify which breakpoint has been activated.
undebug <- function(fun, signature = NULL) NULL

#' Performs set union, intersection, (asymmetric!) difference, equality and membership on two vectors.
union <- function(x, y) NULL

#' unique returns a vector, data frame or array like x but with duplicate elements/rows removed.
unique <- function(x, incomparables = FALSE, ...) NULL

#' unique returns a vector, data frame or array like x but with duplicate elements/rows removed.
unique <- function(x, incomparables = FALSE, fromLast = FALSE, nmax = NA, ...) NULL

#' unique returns a vector, data frame or array like x but with duplicate elements/rows removed.
unique <- function(x, incomparables = FALSE, MARGIN = 1, fromLast = FALSE, ...) NULL

#' Get or set units.
units <- function(x) NULL

#' unlink deletes the file(s) or directories specified by x.
unlink <- function(x, recursive = FALSE, force = FALSE, expand = TRUE) NULL

#' Given a list structure x, unlist simplifies it to produce a vector which contains all the atomic components which occur in x.
unlist <- function(x, recursive = TRUE, use.names = TRUE) NULL

#' Functions to load and unload name spaces.
unloadNamespace <- function(ns) NULL

#' These functions represent an interface for adjustments to environments and bindings within environments. They allow for locking environments as well as individual bindings, and for linking a variable to a function.
unlockBinding <- function(sym, env) NULL

#' Remove the names or dimnames attribute of an R object.
unname <- function(obj, force = FALSE) NULL

#' A simple low-level interface for serializing to connections.
unserialize <- function(connection, refhook = NULL) NULL

#' split divides the data in the vector x into the groups defined by f. The replacement forms replace values corresponding to such a division. unsplit reverses the effect of split.
unsplit <- function(value, f, drop = FALSE) NULL

#' A call to trace allows you to insert debugging code (e.g., a call to browser or recover) at chosen places in any function. A call to untrace cancels the tracing. Specified methods can be traced the same way, without tracing all calls to the generic function. Trace code (tracer) can be any R expression. Tracing can be temporarily turned on or off globally by calling tracingState.
untrace <- function(what, signature = NULL, where = topenv(parent.frame())) NULL

#' This function marks an object so that a message is printed whenever the internal code copies the object. It is a major cause of hard-to-predict memory use in R.
untracemem <- function(x) NULL

#' Functions to create, open and close connections, i.e., “generalized files”, such as possibly compressed files, URLs, pipes, etc.
unz <- function(description, filename, open = "", encoding = getOption("encoding")) NULL

#' Returns a matrix of logicals the same size of a given matrix with entries TRUE in the lower or upper triangle.
upper.tri <- function(x, diag = FALSE) NULL

#' Functions to create, open and close connections, i.e., “generalized files”, such as possibly compressed files, URLs, pipes, etc.
url <- function(description, open = "", blocking = TRUE, encoding = getOption("encoding"), method = getOption("url.method", "default"), headers = NULL) NULL

#' Use packages in R scripts by loading their namespace and attaching a package environment including (a subset of) their exports to the search path.
use <- function(package, include.only) NULL

#' R possesses a simple generic function mechanism which can be used for an object-oriented style of programming. Method dispatch takes place based on the class(es) of the first argument to the generic function or of the object supplied as an argument to UseMethod or NextMethod.
UseMethod <- function(generic, object) NULL

#' Check if each element of a character vector is valid in its implied encoding.
validUTF8 <- function(x) NULL

#' lapply returns a list of the same length as X, each element of which is the result of applying FUN to the corresponding element of X.
vapply <- function(X, FUN, FUN.VALUE, ..., USE.NAMES = TRUE) NULL

#' A vector in R is either an atomic vector i.e., one of the atomic types, see ‘Details’, or of type (typeof) or mode list or expression.
vector <- function(mode = "logical", length = 0) NULL

#' Vectorize creates a function wrapper that vectorizes the action of its argument FUN.
Vectorize <- function(FUN, vectorize.args = arg.names, SIMPLIFY = TRUE, USE.NAMES = TRUE) NULL

#' Generates a warning message that corresponds to its argument(s) and (optionally) the expression or function from which it was called.
warning <- function(..., call. = TRUE, immediate. = FALSE, noBreaks. = FALSE, domain = NULL) NULL

#' These functions provide a mechanism for handling unusual conditions, including errors and warnings.
warningCondition <- function(message, ..., class = NULL, call = NULL) NULL

#' warnings and its print method print the variable last.warning in a pleasing form.
warnings <- function(...) NULL

#' Give the TRUE indices of a logical object, allowing for array indices.
which <- function(x, arr.ind = FALSE, useNames = TRUE) NULL

#' Determines the location, i.e., index of the (first) minimum or maximum of a numeric (or logical) vector.
which.max <- function(x) NULL

#' Determines the location, i.e., index of the (first) minimum or maximum of a numeric (or logical) vector.
which.min <- function(x) NULL

#' Evaluate an R expression in an environment constructed from data, possibly modifying (a copy of) the original data.
with <- function(data, expr, ...) NULL

#' source causes R to accept its input from the named file or URL or connection or expressions directly. Input is read and parsed from that file until the end of the file is reached, then the parsed expressions are evaluated sequentially in the chosen environment.
withAutoprint <- function(exprs, evaluated = FALSE, local = parent.frame(), print. = TRUE, echo = TRUE, max.deparse.length = Inf, width.cutoff = max(20, getOption("width")), deparseCtrl = c("keepInteger", "showAttributes", "keepNA"), skip.echo = 0, ...) NULL

#' These functions provide a mechanism for handling unusual conditions, including errors and warnings.
withCallingHandlers <- function(expr, ...) NULL

#' Evaluate an R expression in an environment constructed from data, possibly modifying (a copy of) the original data.
within <- function(data, expr, ...) NULL

#' Evaluate an R expression in an environment constructed from data, possibly modifying (a copy of) the original data.
within <- function(data, expr, keepAttrs = TRUE, ...) NULL

#' These functions provide a mechanism for handling unusual conditions, including errors and warnings.
withRestarts <- function(expr, ...) NULL

#' This function evaluates an expression, returning it in a two element list containing its value and a flag showing whether it would automatically print.
withVisible <- function(x) NULL

#' Write data x to a file or other connection. As it simply calls cat(), less formatting happens than with print()ing. If x is a matrix you need to transpose it (and typically set ncolumns) to get the columns in file the same as those in the internal representation.
write <- function(x, file = "data", ncolumns = if(is.character(x)) 1 else 5, append = FALSE, sep = " ") NULL

#' Reads or writes an R object from/to a file in Debian Control File format.
write.dcf <- function(x, file = "", append = FALSE, useBytes = FALSE, indent = 0.1 * getOption("width"), width = 0.9 * getOption("width"), keep.white = NULL) NULL

#' Write text lines to a connection.
writeLines <- function(text, con = stdout(), sep = "\n", useBytes = FALSE) NULL

#' A generic auxiliary function that produces a numeric vector which will sort in the same order as x.
xtfrm <- function(x) NULL

#' Functions to create, open and close connections, i.e., “generalized files”, such as possibly compressed files, URLs, pipes, etc.
xzfile <- function(description, open = "", encoding = getOption("encoding"), compression = 6) NULL

#' zapsmall determines a digits argument dr for calling round(x, digits = dr) such that values close to zero (compared with the maximal absolute value in the vector) are ‘zapped’, i.e., replaced by 0.
zapsmall <- function(x, digits = getOption("digits"), mFUN = function(x, ina) max(abs(x[!ina])), min.d = 0L) NULL
