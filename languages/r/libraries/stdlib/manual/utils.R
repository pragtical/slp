#' R standard package `utils`. Qualify exported names with `utils::`.
`utils` <- new.env()

  #' This page documents a mechanism to generate relevant completions from a partially completed command line. It is not intended to be useful by itself, but rather in conjunction with other mechanisms that use it as a backend. The functions listed in the usage section provide a simple control and query mechanism. The actual interface consists of a few unexported functions described further down.
  .AtNames <- function(x, pattern) NULL

  #' This page documents a mechanism to generate relevant completions from a partially completed command line. It is not intended to be useful by itself, but rather in conjunction with other mechanisms that use it as a backend. The functions listed in the usage section provide a simple control and query mechanism. The actual interface consists of a few unexported functions described further down.
  .AtNames <- function(x, pattern = "") NULL

  #' This page documents a mechanism to generate relevant completions from a partially completed command line. It is not intended to be useful by itself, but rather in conjunction with other mechanisms that use it as a backend. The functions listed in the usage section provide a simple control and query mechanism. The actual interface consists of a few unexported functions described further down.
  .DollarNames <- function(x, pattern) NULL

  #' This page documents a mechanism to generate relevant completions from a partially completed command line. It is not intended to be useful by itself, but rather in conjunction with other mechanisms that use it as a backend. The functions listed in the usage section provide a simple control and query mechanism. The actual interface consists of a few unexported functions described further down.
  .DollarNames <- function(x, pattern = "") NULL

  #' List all available methods for a S3 and S4 generic function, or all methods for an S3 or S4 class.
  .S3methods <- function(generic.function, class, envir = parent.frame(), all.names = FALSE, dropPath = FALSE) NULL

  #' Compute the approximate string distance between character vectors. The distance is a generalized Levenshtein (edit) distance, giving the minimal possibly weighted number of insertions, deletions and substitutions needed to transform one string into another.
  adist <- function(x, y = NULL, costs = NULL, counts = FALSE, fixed = TRUE, partial = !fixed, ignore.case = FALSE, useBytes = FALSE) NULL

  #' Gives an audible or visual signal to the user.
  alarm <- function() NULL

  #' apropos() returns a character vector giving the names of objects in the search list matching (as a regular expression) what.
  apropos <- function(what, where = FALSE, ignore.case = TRUE, dot_internals = FALSE, mode = "any") NULL

  #' Determine positions of approximate string matches.
  aregexec <- function(pattern, text, max.distance = 0.1, costs = NULL, ignore.case = FALSE, fixed = FALSE, useBytes = FALSE) NULL

  #' This function allows you to tile or cascade windows, or to minimize or restore them (on Windows, i.e. when (.Platform$OS.type == "windows")). This may include windows not “belonging” to R.
  arrangeWindows <- function(action, windows, preserve = TRUE, outer = FALSE) NULL

  #' A class and utility methods for holding information about persons like name and email address.
  as.person <- function(x) NULL

  #' relist() is an S3 generic function with a few methods in order to allow easy inversion of unlist(obj) when that is used with an object obj of (S3) class "relistable".
  as.relistable <- function(x) NULL

  #' Simple manipulation of (a small set of) integer numbers as roman numerals.
  as.roman <- function(x) NULL

  #' askYesNo provides a standard way to ask the user a yes/no question. It provides a way for front-ends to substitute their own dialogs.
  askYesNo <- function(msg, default = TRUE, prompts = getOption("askYesNo", gettext(c("Yes", "No", "Cancel"))), ...) NULL

  #' Spell check given files via Aspell, Hunspell or Ispell.
  aspell <- function(files, filter, control = list(), encoding = "unknown", program = NULL, dictionaries = character()) NULL

  #' Utilities for spell checking packages via Aspell, Hunspell or Ispell.
  aspell_package_C_files <- function(dir, ignore = character(), control = list(), program = NULL, dictionaries = character()) NULL

  #' Utilities for spell checking packages via Aspell, Hunspell or Ispell.
  aspell_package_R_files <- function(dir, ignore = character(), control = list(), program = NULL, dictionaries = character()) NULL

  #' Utilities for spell checking packages via Aspell, Hunspell or Ispell.
  aspell_package_Rd_files <- function(dir, drop = c("\\abbr", "\\acronym", "\\author", "\\references"), control = list(), program = NULL, dictionaries = character()) NULL

  #' Utilities for spell checking packages via Aspell, Hunspell or Ispell.
  aspell_package_vignettes <- function(dir, control = list(), program = NULL, dictionaries = character()) NULL

  #' Utilities for spell checking packages via Aspell, Hunspell or Ispell.
  aspell_write_personal_dictionary_file <- function(x, out, language = "en", program = NULL) NULL

  #' available.packages returns a matrix of details corresponding to packages currently available at one or more repositories. The current list of packages is downloaded over the internet (or copied from a local mirror).
  available.packages <- function(contriburl = contrib.url(repos, type), method, fields = NULL, type = getOption("pkgType"), filters = NULL, repos = getOption("repos"), ignore_repo_cache = FALSE, max_repo_cache_age, quiet = TRUE, ...) NULL

  #' Functionality for representing and manipulating bibliographic information in enhanced BibTeX style.
  bibentry <- function(bibtype, textVersion = NULL, header = NULL, footer = NULL, key = NULL, ..., other = list(), mheader = NULL, mfooter = NULL) NULL

  #' The browseEnv function opens a browser with list of objects currently in sys.frame() environment.
  browseEnv <- function(envir = .GlobalEnv, pattern, excludepatt = "^last\\.warning", html = .Platform$GUI != "AQUA", expanded = TRUE, properties = NULL, main = NULL, debugMe = FALSE) NULL

  #' Load a given URL into an HTML browser.
  browseURL <- function(url, browser = getOption("browser"), encodeIfNeeded = FALSE) NULL

  #' List available vignettes in an HTML browser with links to PDF, LaTeX/Noweb source, and (tangled) R code (if available).
  browseVignettes <- function(package = NULL, lib.loc = NULL, all = TRUE) NULL

  #' Invokes an editor or email program to write a bug report or opens a web page for bug submission. Some standard information on the current version and configuration of R are included automatically.
  bug.report <- function(subject = "", address, file = "R.bug.report", package = NULL, lib.loc = NULL, ...) NULL

  #' Evaluates its arguments with the output being returned as a character string or sent to a file. Related to sink similarly to how with is related to attach.
  capture.output <- function(..., file = NULL, append = FALSE, type = c("output", "message"), split = FALSE) NULL

  #' fileSnapshot takes a snapshot of a selection of files, recording summary information about each. changedFiles compares two snapshots, or compares one snapshot to the current state of the file system. The snapshots need not be the same directory; this could be used to compare two directories.
  changedFiles <- function(before, after, path = before$path, timestamp = before$timestamp, check.file.info = c("size", "isdir", "mode", "mtime"), md5sum = before$md5sum, digest = before$digest, full.names = before$full.names, ...) NULL

  #' An interface to the (C99) wide character classification functions in use.
  charClass <- function(x, class) NULL

  #' Use a Windows shell folder widget to choose a folder interactively.
  choose.dir <- function(default = "", caption = "Select folder") NULL

  #' Use a Windows file dialog to choose a list of zero or more files interactively.
  choose.files <- function(default = "", caption = "Select files", multi = TRUE, filters = Filters, index = nrow(Filters)) NULL

  #' Interact with the user to choose a Bioconductor mirror.
  chooseBioCmirror <- function(graphics = getOption("menu.graphics"), ind = NULL, local.only = FALSE) NULL

  #' Interact with the user to choose a CRAN mirror.
  chooseCRANmirror <- function(graphics = getOption("menu.graphics"), ind = NULL, local.only = FALSE) NULL

  #' How to cite R and R packages in publications.
  citation <- function(package = "base", lib.loc = NULL, auto = NULL) NULL

  #' Cite a bibentry object in text. The cite() function uses the cite() function from the default bibstyle if present, or citeNatbib() if not. citeNatbib() uses a style similar to that used by the LaTeX package natbib.
  cite <- function(keys, bib, ...) NULL

  #' Cite a bibentry object in text. The cite() function uses the cite() function from the default bibstyle if present, or citeNatbib() if not. citeNatbib() uses a style similar to that used by the LaTeX package natbib.
  citeNatbib <- function(keys, bib, textual = FALSE, before = NULL, after = NULL, mode = c("authoryear", "numbers", "super"), abbreviate = TRUE, longnamesfirst = TRUE, bibpunct = c("(", ")", ";", "a", "", ","), previous) NULL

  #' Old interface providing functionality for specifying bibliographic information in enhanced BibTeX style. Since R 2.14.0 this has been superseded by bibentry.
  citEntry <- function(entry, textVersion = NULL, header = NULL, footer = NULL, ...) NULL

  #' How to cite R and R packages in publications.
  citFooter <- function(...) NULL

  #' How to cite R and R packages in publications.
  citHeader <- function(...) NULL

  #' Closes the socket and frees the space in the file descriptor table. The port may not be freed immediately.
  close.socket <- function(socket, ...) NULL

  #' Create and manipulate mutable hash tables.
  clrhash <- function(h) NULL

  #' Generate all combinations of the elements of x taken m at a time. If x is a positive integer, returns all combinations of the elements of seq(x) taken m at a time. If argument FUN is not NULL, applies a function given by the argument to each point. If simplify is FALSE, returns a list; otherwise returns an array, typically a matrix. ... are passed unchanged to the FUN function, if specified.
  combn <- function(x, m, FUN = NULL, simplify = TRUE, ...) NULL

  #' Compare two package version numbers to see which is later.
  compareVersion <- function(a, b) NULL

  #' contrib.url adds the appropriate type-specific path within a repository to each URL in repos.
  contrib.url <- function(repos, type = getOption("pkgType")) NULL

  #' count.fields counts the number of fields, as separated by sep, in each of the lines of file read.
  count.fields <- function(file, sep = "", quote = "\"'", skip = 0, blank.lines.skip = TRUE, comment.char = "#") NULL

  #' An ancillary function used by bug.report and help.request to prepare emails for submission to package maintainers or to R mailing lists.
  create.post <- function(instructions = character(), description = "post", subject = "", method = getOption("mailer"), address = "the relevant mailing list", ccaddress = getOption("ccaddress", ""), filename = "R.post", info = character()) NULL

  #' Loads specified data sets, or list the available data sets.
  data <- function(..., list = character(), package = NULL, lib.loc = NULL, verbose = getOption("verbose"), envir = .GlobalEnv, overwrite = TRUE) NULL

  #' A spreadsheet-like editor for entering or editing data.
  data.entry <- function(..., Modes = NULL, Names = NULL) NULL

  #' A spreadsheet-like editor for entering or editing data.
  dataentry <- function(data, modes) NULL

  #' A spreadsheet-like editor for entering or editing data.
  de <- function(..., Modes = list(), Names = NULL) NULL

  #' Set or unset debugging flags based on a call to a function. Takes into account S3/S4 method dispatch based on the classes of the arguments in the call.
  debugcall <- function(call, once = FALSE) NULL

  #' Functions to dump the evaluation environments (frames) and to examine dumped frames.
  debugger <- function(dump = last.dump) NULL

  #' demo is a user-friendly interface to running some demonstration R scripts. demo() gives the list of available topics.
  demo <- function(topic, package = NULL, lib.loc = NULL, character.only = FALSE, verbose = getOption("verbose"), type = c("console", "html"), echo = TRUE, ask = getOption("demo.ask"), encoding = getOption("encoding")) NULL

  #' On MS Windows only, return the version of the package and the version of R used to build the DLL, if available.
  DLL.version <- function(path) NULL

  #' This function can be used to download a file from the Internet.
  download.file <- function(url, destfile, method, quiet = FALSE, mode = "w", cacheOK = TRUE, extra = getOption("download.file.extra"), headers = NULL, ...) NULL

  #' These functions can be used to automatically compare the version numbers of installed packages with the newest available version on the repositories and update outdated packages on the fly.
  download.packages <- function(pkgs, destdir, available = NULL, repos = getOption("repos"), contriburl = contrib.url(repos, type), method, type = getOption("pkgType"), ...) NULL

  #' Functions to dump the evaluation environments (frames) and to examine dumped frames.
  dump.frames <- function(dumpto = "last.dump", to.file = FALSE, include.GlobalEnv = FALSE) NULL

  #' Invoke a text editor on an R object.
  edit <- function(name, ...) NULL

  #' Invoke a text editor on an R object.
  edit <- function(name = NULL, file = "", title = NULL, editor = getOption("editor"), ...) NULL

  #' Invoke a text editor on an R object.
  emacs <- function(name = NULL, file = "") NULL

  #' Run all the R code from the Examples part of R's online help topic topic, with possible exceptions due to ⁠\dontrun⁠, ⁠\dontshow⁠, and ⁠\donttest⁠ tags, see ‘Details’ below.
  example <- function(topic, package = NULL, lib.loc = NULL, character.only = FALSE, give.lines = FALSE, local = FALSE, type = c("console", "html"), echo = TRUE, verbose = getOption("verbose"), setRNG = FALSE, ask = getOption("example.ask"), prompt.prefix = abbreviate(topic, 6), catch.aborts = FALSE, run.dontrun = FALSE, run.donttest = interactive()) NULL

  #' Edit one or more files in a text editor.
  file.edit <- function(..., title = file, editor = getOption("editor"), fileEncoding = "") NULL

  #' Utility for shell-style file tests.
  file_test <- function(op, x, y) NULL

  #' apropos() returns a character vector giving the names of objects in the search list matching (as a regular expression) what.
  find <- function(what, mode = "any", numeric = FALSE, simple.words = TRUE) NULL

  #' Find out if a CRAN mirror has been selected for the current session.
  findCRANmirror <- function(type = c("src", "web")) NULL

  #' These functions locate objects containing particular lines of source code, using the information saved when the code was parsed with keep.source = TRUE.
  findLineNum <- function(srcfile, line, nameonly = TRUE, envir = parent.frame(), lastenv) NULL

  #' This page documents a mechanism to generate relevant completions from a partially completed command line. It is not intended to be useful by itself, but rather in conjunction with other mechanisms that use it as a backend. The functions listed in the usage section provide a simple control and query mechanism. The actual interface consists of a few unexported functions described further down.
  findMatches <- function(pattern, values, fuzzy, backtick) NULL

  #' fix invokes edit on x and then assigns the new (edited) version of x in the user's workspace.
  fix <- function(x, ...) NULL

  #' This does nothing except on console-based versions of R. On the macOS and Windows GUIs, it ensures that the display of output in the console is current, even if output buffering is on.
  flush.console <- function() NULL

  #' Format unordered (itemize) and ordered (enumerate) lists.
  formatOL <- function(x, type = "arabic", offset = 0, start = 1, width = 0.9 * getOption("width")) NULL

  #' Format unordered (itemize) and ordered (enumerate) lists.
  formatUL <- function(x, label = "*", offset = 0, width = 0.9 * getOption("width")) NULL

  #' These functions locate all objects with name matching their argument, whether visible on the search path, registered as an S3 method or in a namespace but not exported. getAnywhere() returns the objects and argsAnywhere() returns the arguments of any objects that are functions.
  getAnywhere <- function(x) NULL

  #' Transfer text between a character vector and the Windows clipboard in MS Windows (only).
  getClipboardFormats <- function(numeric = FALSE) NULL

  #' Utility functions to access and replace the non-exported functions in a namespace, for use in developing packages with namespaces.
  getFromNamespace <- function(x, ns, pos = -1, envir = as.environment(pos)) NULL

  #' Create and manipulate mutable hash tables.
  gethash <- function(h, key, nomatch = NULL) NULL

  #' If the "keep.source" option is TRUE, R's parser will attach detailed information on the object it has parsed. These functions retrieve that information.
  getParseData <- function(x, includeText = NA) NULL

  #' Get a method for an S3 generic, possibly from a namespace or the generic's registry.
  getS3method <- function(f, class, optional = FALSE, envir = parent.frame()) NULL

  #' These functions extract information from source references.
  getSrcDirectory <- function(x, unique = TRUE) NULL

  #' These functions extract information from source references.
  getSrcFilename <- function(x, full.names = FALSE, unique = TRUE) NULL

  #' These functions extract information from source references.
  getSrcLocation <- function(x, which = c("line", "column", "byte", "parse"), first = TRUE) NULL

  #' These functions extract information from source references.
  getSrcref <- function(x) NULL

  #' Get the Windows handle of a window or of the R process in MS Windows.
  getWindowsHandle <- function(which = "Console") NULL

  #' This function gets the Windows handles of visible top level windows or windows within the R MDI frame (when using the Rgui).
  getWindowsHandles <- function(which = "R", pattern = "", minimized = FALSE) NULL

  #' Change wildcard aka globbing patterns into the corresponding regular expressions (regexp).
  glob2rx <- function(pattern, trim.head = FALSE, trim.tail = TRUE) NULL

  #' For globalVariables, the names supplied are of functions or other objects that should be regarded as defined globally when the check tool is applied to this package. The call to globalVariables will be included in the package's source. Repeated calls in the same package accumulate the names of the global variables.
  globalVariables <- function(names, package, add = TRUE) NULL

  #' Create and manipulate mutable hash tables.
  hashtab <- function(type = c("identical", "address"), size) NULL

  #' hasName is a convenient way to test for one or more names in an R object.
  hasName <- function(x, name) NULL

  #' Returns the first or last parts of a vector, matrix, table, data frame or function. Since head() and tail() are generic functions, they may also have been extended to other classes.
  head <- function(x, ...) NULL

  #' Returns the first or last parts of a vector, matrix, table, data frame or function. Since head() and tail() are generic functions, they may also have been extended to other classes.
  head <- function(x, n = 6L, ...) NULL

  #' help is the primary interface to the help systems.
  help <- function(topic, package = NULL, lib.loc = NULL, verbose = getOption("verbose"), try.all.packages = getOption("help.try.all.packages"), help_type = getOption("help_type")) NULL

  #' Prompts the user to check they have done all that is expected of them before sending a post to the R-help mailing list, provides a template for the post with session information included and optionally sends the email (on Unix systems).
  help.request <- function(subject = "", address = "r-help@R-project.org", file = "R.help.request", ...) NULL

  #' Allows for searching the help system for documentation matching a given character string in the (file) name, alias, title, concept or keyword entries (or any combination thereof), using either fuzzy matching or regular expression matching. Names and titles of the matched help entries are displayed nicely formatted.
  help.search <- function(pattern, fields = c("alias", "concept", "title"), apropos, keyword, whatis, ignore.case = TRUE, package = NULL, lib.loc = NULL, help.db = getOption("help.db"), verbose = getOption("verbose"), rebuild = FALSE, agrep = NULL, use_UTF8 = FALSE, types = getOption("help.search.types")) NULL

  #' Start the hypertext (currently HTML) version of R's online documentation.
  help.start <- function(update = FALSE, gui = "irrelevant", browser = getOption("browser"), remote = NULL) NULL

  #' Load or save or display the commands history.
  history <- function(max.show = 25, reverse = FALSE, pattern, ...) NULL

  #' Utilities for searching the help system.
  hsearch_db <- function(package = NULL, lib.loc = NULL, types = getOption("help.search.types"), verbose = getOption("verbose"), rebuild = FALSE, use_UTF8 = FALSE) NULL

  #' Utilities for searching the help system.
  hsearch_db_concepts <- function(db = hsearch_db()) NULL

  #' Utilities for searching the help system.
  hsearch_db_keywords <- function(db = hsearch_db()) NULL

  #' Download and install packages from CRAN-like repositories or from local files.
  install.packages <- function(pkgs, lib, repos = getOption("repos"), contriburl = contrib.url(repos, type), method, available = NULL, destdir = NULL, dependencies = NA, type = getOption("pkgType"), configure.args = getOption("configure.args"), configure.vars = getOption("configure.vars"), clean = FALSE, Ncpus = getOption("Ncpus", 1L), verbose = getOption("verbose"), libs_only = FALSE, INSTALL_opts, quiet = FALSE, keep_outputs = FALSE, ...) NULL

  #' Find (or retrieve) details of all packages installed in the specified libraries.
  installed.packages <- function(lib.loc = NULL, priority = NULL, noCache = FALSE, fields = NULL, subarch = .Platform$r_arch, ...) NULL

  #' Create and manipulate mutable hash tables.
  is.hashtab <- function(x) NULL

  #' relist() is an S3 generic function with a few methods in order to allow easy inversion of unlist(obj) when that is used with an object obj of (S3) class "relistable".
  is.relistable <- function(x) NULL

  #' Checks if method is the name of a valid / registered S3 method. Alternatively, when f and class are specified, it is checked if f is the name of an S3 generic function and paste(f, class, sep=".") is a valid S3 method.
  isS3method <- function(method, f, class, envir = parent.frame()) NULL

  #' Functions to dump the evaluation environments (frames) and to examine dumped frames.
  limitedLabels <- function(value, maxwidth = getOption("width") - 5L) NULL

  #' Load or save or display the commands history.
  loadhistory <- function(file = ".Rhistory") NULL

  #' This functions aims to find a suitable coding for the locale named, by default the current locale, and if it is a UTF-8 locale a suitable single-byte encoding.
  localeToCharset <- function(locale = Sys.getlocale("LC_CTYPE")) NULL

  #' ls.str and lsf.str are variations of ls applying str() to each matched name: see section Value.
  ls.str <- function(pos = -1, name, envir, all.names = FALSE, pattern, mode = "any") NULL

  #' ls.str and lsf.str are variations of ls applying str() to each matched name: see section Value.
  lsf.str <- function(pos = -1, envir, ...) NULL

  #' Show the name and email address of the maintainer of an installed package.
  maintainer <- function(pkg) NULL

  #' Re-create the HTML list of packages.
  make.packages.html <- function(lib.loc = .libPaths(), temp = FALSE, verbose = TRUE, docdir = R.home("doc")) NULL

  #' With server = FALSE attempts to open a client socket to the specified port and host. With server = TRUE the R process listens on the specified port for a connection and then returns a server socket. It is a good idea to use on.exit to ensure that a socket is closed, as you only get 64 of them.
  make.socket <- function(host = "localhost", port, fail = TRUE, server = FALSE) NULL

  #' Create and manipulate mutable hash tables.
  maphash <- function(h, FUN) NULL

  #' These functions are currently stubs which report infinity (Inf) with a warning on all platforms. OS's own facilities can be used on some systems to limit memory allocation.
  memory.size <- function(max = FALSE) NULL

  #' menu presents the user with a menu of choices labelled from 1 to the number of choices. To exit without choosing an item one can select ‘⁠0⁠’.
  menu <- function(choices, graphics = FALSE, title = NULL) NULL

  #' List all available methods for a S3 and S4 generic function, or all methods for an S3 or S4 class.
  methods <- function(generic.function, class, all.names = FALSE, dropPath = FALSE) NULL

  #' Modifies a possibly nested list recursively by changing a subset of elements at each level to match a second list.
  modifyList <- function(x, val, keep.null = FALSE) NULL

  #' old.packages indicates packages which have a (suitable) later version on the repositories whereas update.packages offers to download and install such packages.
  new.packages <- function(lib.loc = NULL, repos = getOption("repos"), contriburl = contrib.url(repos, type), instPkgs = installed.packages(lib.loc = lib.loc, ...), method, available = NULL, ask = FALSE, ..., type = getOption("pkgType")) NULL

  #' Build and query the news data base for R or add-on packages.
  news <- function(query, package = "R", lib.loc = NULL, format = NULL, reader = NULL, db = NULL) NULL

  #' Interface to the system gethostbyname, currently available only on unix-alikes, i.e., not on Windows.
  nsl <- function(hostname) NULL

  #' Create and manipulate mutable hash tables.
  numhash <- function(h) NULL

  #' Provides an estimate of the memory that is being used to store an R object.
  object.size <- function(x) NULL

  #' old.packages indicates packages which have a (suitable) later version on the repositories whereas update.packages offers to download and install such packages.
  old.packages <- function(lib.loc = NULL, repos = getOption("repos"), contriburl = contrib.url(repos, type), instPkgs = installed.packages(lib.loc = lib.loc, ...), method, available = NULL, checkBuilt = FALSE, ..., type = getOption("pkgType")) NULL

  #' package.skeleton automates some of the setup for a new source package. It creates directories, saves functions, data, and R code files to appropriate places, and creates skeleton help files and a ‘Read-and-delete-me’ file describing further steps in packaging.
  package.skeleton <- function(name = "anRpackage", list, environment = .GlobalEnv, path = ".", force = FALSE, code_files = character(), encoding = "unknown") NULL

  #' Parses and returns the ‘DESCRIPTION’ file of a package as a "packageDescription".
  packageDescription <- function(pkg, lib.loc = NULL, fields = NULL, drop = TRUE, encoding = "") NULL

  #' Many environments are associated with a package; this function attempts to determine that package.
  packageName <- function(env = parent.frame()) NULL

  #' Summarize information about installed packages and packages available at various repositories, and automatically upgrade outdated packages.
  packageStatus <- function(lib.loc = NULL, repositories = NULL, method, type = getOption("pkgType"), ...) NULL

  #' Displays a representation of the object named by x in a pager via file.show.
  page <- function(x, method = c("dput", "print"), ...) NULL

  #' A class and utility methods for holding information about persons like name and email address.
  person <- function(given = NULL, family = NULL, middle = NULL, email = NULL, role = NULL, comment = NULL, first = NULL, last = NULL) NULL

  #' Old interface providing functionality for information about collections of persons. Since R 2.14.0 person objects can be combined with the corresponding c method which supersedes the personList function.
  personList <- function(...) NULL

  #' Invoke a text editor on an R object.
  pico <- function(name = NULL, file = "") NULL

  #' R front ends like the Windows GUI handle key presses and mouse clicks through “events” generated by the OS. These are processed automatically by R at intervals during computations, but in some cases it may be desirable to trigger immediate event handling. The process.events function does that.
  process.events <- function() NULL

  #' Facilitate the constructing of files documenting R objects.
  prompt <- function(object, filename = NULL, name = NULL, ...) NULL

  #' Facilitate the constructing of files documenting R objects.
  prompt <- function(object, filename = NULL, name = NULL, force.function = FALSE, ...) NULL

  #' Generates a shell of documentation for a data set.
  promptData <- function(object, filename = NULL, name = NULL) NULL

  #' Facilitate the constructing of files documenting R objects.
  promptImport <- function(object, filename = NULL, name = NULL, importedFrom = NULL, importPage = name, ...) NULL

  #' Generates a prototype of a package overview help page using Rd macros that dynamically extract information from package metadata when building the package.
  promptPackage <- function(package, lib.loc = NULL, filename = NULL, name = NULL, final = FALSE) NULL

  #' This page documents a mechanism to generate relevant completions from a partially completed command line. It is not intended to be useful by itself, but rather in conjunction with other mechanisms that use it as a backend. The functions listed in the usage section provide a simple control and query mechanism. The actual interface consists of a few unexported functions described further down.
  rc.settings <- function(ops, ns, args, dots, func, ipck, S3, data, help, argdb, fuzzy, quotes, files, backtick) NULL

  #' Reads a file in Data Interchange Format (DIF) and creates a data frame from it. DIF is a format for data matrices such as single spreadsheets.
  read.DIF <- function(file, header = FALSE, dec = ".", numerals = c("allow.loss", "warn.loss", "no.loss"), row.names, col.names, as.is = !stringsAsFactors, na.strings = "NA", colClasses = NA, nrows = -1, skip = 0, check.names = TRUE, blank.lines.skip = TRUE, stringsAsFactors = FALSE, transpose = FALSE, fileEncoding = "") NULL

  #' Read fixed-format data files using Fortran-style format specifications.
  read.fortran <- function(file, format, ..., as.is = TRUE, colClasses = NA) NULL

  #' Read a table of fixed width formatted data into a data.frame.
  read.fwf <- function(file, widths, header = FALSE, sep = "\t", skip = 0, row.names, col.names, n = -1, buffersize = 2000, fileEncoding = "", ...) NULL

  #' read.socket reads a string from the specified socket, write.socket writes to the specified socket. There is very little error checking done by either.
  read.socket <- function(socket, maxlen = 256L, loop = FALSE) NULL

  #' Reads a file in table format and creates a data frame from it, with cases corresponding to lines and variables to fields in the file.
  read.table <- function(file, header = FALSE, sep = "", quote = "\"'", dec = ".", numerals = c("allow.loss", "warn.loss", "no.loss"), row.names, col.names, as.is = !stringsAsFactors, tryLogical = TRUE, na.strings = "NA", colClasses = NA, nrows = -1, skip = 0, check.names = TRUE, fill = !blank.lines.skip, strip.white = FALSE, blank.lines.skip = TRUE, comment.char = "#", allowEscapes = FALSE, flush = FALSE, stringsAsFactors = FALSE, fileEncoding = "", encoding = "unknown", text, skipNul = FALSE) NULL

  #' How to cite R and R packages in publications.
  readCitationFile <- function(file, meta = NULL) NULL

  #' Transfer text between a character vector and the Windows clipboard in MS Windows (only).
  readClipboard <- function(format = 13, raw = FALSE) NULL

  #' On Windows, read values of keys in the Windows Registry, and optionally whole hives.
  readRegistry <- function(key, hive = c("HLM", "HCR", "HCU", "HU", "HCC", "HPD"), maxdepth = 1, view = c("default", "32-bit", "64-bit")) NULL

  #' This function allows the user to browse directly on any of the currently active function calls, and is suitable as an error option. The expression options(error = recover) will make this the error option.
  recover <- function() NULL

  #' relist() is an S3 generic function with a few methods in order to allow easy inversion of unlist(obj) when that is used with an object obj of (S3) class "relistable".
  relist <- function(flesh, skeleton) NULL

  #' relist() is an S3 generic function with a few methods in order to allow easy inversion of unlist(obj) when that is used with an object obj of (S3) class "relistable".
  relist <- function(flesh, skeleton = attr(flesh, "skeleton")) NULL

  #' Create and manipulate mutable hash tables.
  remhash <- function(h, key) NULL

  #' Removes installed packages/bundles and updates index information as necessary.
  remove.packages <- function(pkgs, lib) NULL

  #' When options("keep.source") is TRUE, a copy of the original source code to a function is stored with it. Similarly, parse() may keep formatted source for an expression. Such source reference attributes are removed from the object by removeSource().
  removeSource <- function(fn) NULL

  #' Enable or disable profiling of the execution of R expressions.
  Rprof <- function(filename = "Rprof.out", append = FALSE, interval = 0.02, memory.profiling = FALSE, gc.profiling = FALSE, line.profiling = FALSE, filter.callframes = FALSE, numfiles = 100L, bufsize = 10000L, event = c("default", "cpu", "elapsed")) NULL

  #' Enable or disable reporting of memory allocation in R.
  Rprofmem <- function(filename = "Rprofmem.out", append = FALSE, threshold = 0) NULL

  #' Utility function to find and display R documentation.
  RShowDoc <- function(what, type = c("pdf", "html", "txt"), package) NULL

  #' Search for key words or phrases in various documentation, such as R manuals, help pages of base and CRAN packages, vignettes, task views and others, using the search engine at https://search.r-project.org and view them in a web browser.
  RSiteSearch <- function(string, restrict = c("functions", "descriptions", "news", "Rfunctions", "Rmanuals", "READMEs", "views", "vignettes"), format, sortby = c("score", "date:late", "date:early", "subject", "subject:descending", "size", "size:descending"), matchesPerPage = 20, words = c("all", "any")) NULL

  #' rtags provides etags-like indexing capabilities for R code, using R's own parser.
  rtags <- function(path = ".", pattern = "\\.[RrSs]$", recursive = FALSE, src = list.files(path = path, pattern = pattern, full.names = TRUE, recursive = recursive), keep.re = NULL, ofile = "", append = FALSE, verbose = getOption("verbose"), type = c("etags", "ctags")) NULL

  #' A driver for Stangle that extracts R code chunks. Notably all RtangleSetup() arguments may be used as arguments in the Stangle() call.
  Rtangle <- function() NULL

  #' A driver for Sweave that translates R code chunks in LaTeX files by “running them”, i.e., parse() and eval() each.
  RweaveLatex <- function() NULL

  #' Load or save or display the commands history.
  savehistory <- function(file = ".Rhistory") NULL

  #' Select item(s) from a character vector.
  select.list <- function(choices, preselect = NULL, multiple = FALSE, title = NULL, graphics = getOption("menu.graphics")) NULL

  #' Get and report version information about R, the OS and attached or loaded packages.
  sessionInfo <- function(package = NULL) NULL

  #' Create and manipulate mutable hash tables.
  sethash <- function(h, key, value) NULL

  #' Interact with the user to choose the package repositories to be used.
  setRepositories <- function(graphics = getOption("menu.graphics"), ind = NULL, addURLs = character(), name = NULL) NULL

  #' Set or get the title of the R (i.e. RGui) window which will appear in the task bar, or set the status bar (if in use).
  setWindowTitle <- function(suffix, title = paste(getIdentification(), suffix)) NULL

  #' Convert file paths to the short form. This is an interface to the Windows API call GetShortPathNameW.
  shortPathName <- function(path) NULL

  #' Stacking vectors concatenates multiple vectors into a single vector along with a factor indicating where each observation originated. Unstacking reverses this operation.
  stack <- function(x, ...) NULL

  #' Stacking vectors concatenates multiple vectors into a single vector along with a factor indicating where each observation originated. Unstacking reverses this operation.
  stack <- function(x, drop=FALSE, ...) NULL

  #' Stacking vectors concatenates multiple vectors into a single vector along with a factor indicating where each observation originated. Unstacking reverses this operation.
  stack <- function(x, select, drop=FALSE, ...) NULL

  #' Compactly display the internal structure of an R object, a diagnostic function and an alternative to summary (and to some extent, dput). Ideally, only one line for each ‘basic’ structure is displayed. It is especially well suited to compactly display the (abbreviated) contents of (possibly nested) lists. The idea is to give reasonable output for any R object. It calls args for (non-primitive) function objects.
  str <- function(object, ...) NULL

  #' Compactly display the internal structure of an R object, a diagnostic function and an alternative to summary (and to some extent, dput). Ideally, only one line for each ‘basic’ structure is displayed. It is especially well suited to compactly display the (abbreviated) contents of (possibly nested) lists. The idea is to give reasonable output for any R object. It calls args for (non-primitive) function objects.
  str <- function(object, max.level = NA, vec.len = strO$vec.len, digits.d = strO$digits.d, nchar.max = 128, give.attr = TRUE, drop.deparse.attr = strO$drop.deparse.attr, give.head = TRUE, give.length = give.head, width = getOption("width"), nest.lev = 0, indent.str = paste(rep.int(" ", max(0, nest.lev + 1)), collapse = ".."), comp.str = "$ ", no.list = FALSE, envir = baseenv(), strict.width = strO$strict.width, formatNum = strO$formatNum, list.len = strO$list.len, deparse.lines = strO$deparse.lines, ...) NULL

  #' Given a character vector and a regular expression containing capture expressions, strcapture will extract the captured tokens into a tabular data structure, such as a data.frame, the type and structure of which is specified by a prototype object. The assumption is that the same number of tokens are captured from every input string.
  strcapture <- function(pattern, x, proto, perl = FALSE, useBytes = FALSE) NULL

  #' Compactly display the internal structure of an R object, a diagnostic function and an alternative to summary (and to some extent, dput). Ideally, only one line for each ‘basic’ structure is displayed. It is especially well suited to compactly display the (abbreviated) contents of (possibly nested) lists. The idea is to give reasonable output for any R object. It calls args for (non-primitive) function objects.
  strOptions <- function(strict.width = "no", digits.d = 3, vec.len = 4, list.len = 99, deparse.lines = NULL, drop.deparse.attr = TRUE, formatNum = function(x, ...) format(x, trim = TRUE, drop0trailing = TRUE, ...)) NULL

  #' Summarise the output of the Rprof function to show the amount of time used by different R functions.
  summaryRprof <- function(filename = "Rprof.out", chunksize = 5000, memory = c("none", "both", "tseries", "stats"), lines = c("hide", "show", "both"), index = 2, diff = TRUE, exclude = NULL, basenames = 1) NULL

  #' Sweave provides a flexible framework for mixing text and R/S code for automatic report generation. The basic idea is to replace the code with its output, such that the final document only contains the text and the output of the statistical analysis: however, the source code can also be included.
  Sweave <- function(file, driver = RweaveLatex(), syntax = getOption("SweaveSyntax"), encoding = "", ...) NULL

  #' This function converts the syntax of files in Sweave format to another Sweave syntax definition.
  SweaveSyntConv <- function(file, syntax, output = NULL) NULL

  #' Returns the first or last parts of a vector, matrix, table, data frame or function. Since head() and tail() are generic functions, they may also have been extended to other classes.
  tail <- function(x, ...) NULL

  #' Returns the first or last parts of a vector, matrix, table, data frame or function. Since head() and tail() are generic functions, they may also have been extended to other classes.
  tail <- function(x, n = 6L, keepnums = FALSE, addrownums, ...) NULL

  #' Returns the first or last parts of a vector, matrix, table, data frame or function. Since head() and tail() are generic functions, they may also have been extended to other classes.
  tail <- function(x, n = 6L, keepnums = TRUE, addrownums, ...) NULL

  #' Returns the first or last parts of a vector, matrix, table, data frame or function. Since head() and tail() are generic functions, they may also have been extended to other classes.
  tail <- function(x, n = 6L, ...) NULL

  #' Create a tar archive.
  tar <- function(tarfile, files = NULL, compression = c("none", "gzip", "bzip2", "xz"), compression_level = 6, tar = Sys.getenv("tar"), extra_flags = "") NULL

  #' Load or save or display the commands history.
  timestamp <- function(stamp = date(), prefix = " quiet = FALSE) NULL

  #' These methods convert R objects to character vectors with BibTeX or LaTeX markup.
  toLatex <- function(object, ...) NULL

  #' Text progress bar in the R console.
  txtProgressBar <- function(min = 0, max = 1, initial = 0, char = "=", width = NA, title, label, style = 1, file = "") NULL

  #' Convert a data object to logical, integer, numeric, complex, character or factor as appropriate.
  type.convert <- function(x, ...) NULL

  #' Convert a data object to logical, integer, numeric, complex, character or factor as appropriate.
  type.convert <- function(x, na.strings = "NA", as.is, dec = ".", numerals = c("allow.loss", "warn.loss", "no.loss"), tryLogical = TRUE, ...) NULL

  #' Create and manipulate mutable hash tables.
  typhash <- function(h) NULL

  #' Set or unset debugging flags based on a call to a function. Takes into account S3/S4 method dispatch based on the classes of the arguments in the call.
  undebugcall <- function(call) NULL

  #' Stacking vectors concatenates multiple vectors into a single vector along with a factor indicating where each observation originated. Unstacking reverses this operation.
  unstack <- function(x, ...) NULL

  #' Stacking vectors concatenates multiple vectors into a single vector along with a factor indicating where each observation originated. Unstacking reverses this operation.
  unstack <- function(x, form, ...) NULL

  #' Extract files from or list the contents of a tar archive.
  untar <- function(tarfile, files = NULL, list = FALSE, exdir = ".", compressed = NA, extras = NULL, verbose = FALSE, restore_times = TRUE, support_old_tars = Sys.getenv("R_SUPPORT_OLD_TARS", FALSE), tar = Sys.getenv("TAR")) NULL

  #' Extract files from or list a zip archive.
  unzip <- function(zipfile, files = NULL, list = FALSE, overwrite = TRUE, junkpaths = FALSE, exdir = ".", unzip = "internal", setTimes = FALSE) NULL

  #' old.packages indicates packages which have a (suitable) later version on the repositories whereas update.packages offers to download and install such packages.
  update.packages <- function(lib.loc = NULL, repos = getOption("repos"), contriburl = contrib.url(repos, type), method, instlib = NULL, ask = TRUE, available = NULL, oldPkgs = NULL, ..., checkBuilt = FALSE, type = getOption("pkgType")) NULL

  #' Upgrade objects.
  upgrade <- function(object, ...) NULL

  #' Extension of file.show to display text files from a remote server.
  url.show <- function(url, title = url, file = tempfile(), delete.file = TRUE, method, ...) NULL

  #' Functions to percent-encode or decode characters in URLs.
  URLencode <- function(URL, reserved = FALSE, repeated = FALSE) NULL

  #' Invoke a text editor on an R object.
  vi <- function(name = NULL, file = "") NULL

  #' Invoke a spreadsheet-style data viewer on a matrix-like R object.
  View <- function(x, title) NULL

  #' View a specified package vignette, or list the available ones; display it rendered in a viewer, and get or edit its R source file.
  vignette <- function(topic, package = NULL, lib.loc = NULL, all = TRUE) NULL

  #' Collect errors (class "error", typically from tryCatch) from a list x into a “summary warning”, by default produce a warning and keep that message as "warningMsg" attribute.
  warnErrList <- function(x, warn = TRUE, errValue = NULL) NULL

  #' Get the self-reported Microsoft Windows version number.
  win.version <- function() NULL

  #' On MS Windows only, put up a dialog box to communicate with the user. There are various types, either for the user to select from a set of buttons or to edit a string.
  winDialog <- function(type = c("ok", "okcancel", "yesno", "yesnocancel"), message) NULL

  #' Put up a Windows progress bar widget, update and access it.
  winProgressBar <- function(title = "R progress bar", label = "", min = 0, max = 1, initial = 0, width = 300) NULL

  #' read.socket reads a string from the specified socket, write.socket writes to the specified socket. There is very little error checking done by either.
  write.socket <- function(socket, string) NULL

  #' write.table prints its required argument x (after converting it to a data frame if it is not one nor a matrix) to a file or connection.
  write.table <- function(x, file = "", append = FALSE, quote = TRUE, sep = " ", eol = "\n", na = "NA", dec = ".", row.names = TRUE, col.names = TRUE, qmethod = c("escape", "double"), fileEncoding = "") NULL

  #' Transfer text between a character vector and the Windows clipboard in MS Windows (only).
  writeClipboard <- function(str, format = 13) NULL

  #' Invoke a text editor on an R object.
  xedit <- function(name = NULL, file = "") NULL

  #' Invoke a text editor on an R object.
  xemacs <- function(name = NULL, file = "") NULL

  #' A wrapper for an external zip command to create zip archives.
  zip <- function(zipfile, files, flags = "-r9X", extras = "", zip = Sys.getenv("R_ZIPCMD", "zip")) NULL
