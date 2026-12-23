#' R standard package `tools`. Qualify exported names with `tools::`.
`tools` <- new.env()

  #' .print.via.format is a “prototype” print() method, useful, at least as a start, by a simple
  .print.via.format <- function(x, ...) NULL

  #' The data() command with no arguments lists all the datasets available via data in attached packages, and to do so a per-package list is installed. Creating that list at install time can be slow for packages with huge datasets, and can be expedited by a supplying ‘data/datalist’ file.
  add_datalist <- function(pkgpath, force = FALSE, small.size = 1024^2) NULL

  #' When testing code, it is not sufficient to check that results are correct, but also that errors or warnings are signalled in appropriate situations. The functions described here provide a convenient facility for doing so. The three functions check that evaluating the supplied expression produces an error, a warning or one of a specified list of conditions, respectively. If the assertion fails, an error is signalled.
  assertCondition <- function(expr, ..., .exprString = , verbose = FALSE) NULL

  #' This function defines and registers styles for rendering bibentry objects into ‘Rd’ format, for later conversion to text, HTML, etc.
  bibstyle <- function(style, envir, ..., .init = FALSE, .default = TRUE) NULL

  #' Run Sweave (or other custom weave function), texi2pdf, and/or Stangle (or other custom tangle function) on one vignette.
  buildVignette <- function(file, dir = ".", weave = TRUE, latex = TRUE, tangle = TRUE, quiet = TRUE, clean = TRUE, keep = character(), engine = NULL, buildPkg = NULL, encoding, ...) NULL

  #' Run Sweave (or other custom weave function) and texi2pdf on all vignettes of a package, or list the vignettes.
  buildVignettes <- function(package, dir, lib.loc = NULL, quiet = TRUE, clean = TRUE, tangle = FALSE, skip = NULL, ser_elibs = NULL) NULL

  #' Check source packages in a given directory, optionally with their reverse dependencies.
  check_packages_in_dir <- function(dir, pfiles = Sys.glob("*.tar.gz"), check_args = character(), check_args_db = list(), reverse = NULL, check_env = character(), xvfb = FALSE, Ncpus = getOption("Ncpus", 1L), clean = TRUE, install_args = list(), parallel_args = list(), ...) NULL

  #' Check source packages in a given directory, optionally with their reverse dependencies.
  check_packages_in_dir_changes <- function(dir, old, outputs = FALSE, sources = FALSE, ...) NULL

  #' Check source packages in a given directory, optionally with their reverse dependencies.
  check_packages_in_dir_details <- function(dir, logs = NULL, drop_ok = TRUE, ...) NULL

  #' Performs checks on calls to compiled code from R code. Currently only checks whether the interface functions such as .C and .Fortran are called with a "NativeSymbolInfo" first argument or with argument PACKAGE specified, which is highly recommended to avoid name clashes in foreign function calls.
  checkFF <- function(package, dir, file, lib.loc = NULL, registration = FALSE, check_DUP = FALSE, verbose = getOption("verbose")) NULL

  #' checkMD5sums checks the files against a file ‘MD5’.
  checkMD5sums <- function(package, dir) NULL

  #' These functions compare formats embedded in English messages with translated strings to check for consistency. checkPoFile checks one file, while checkPoFiles checks all files for specified or all languages.
  checkPoFiles <- function(language, dir = ".") NULL

  #' Check an help file or the output of the parse_Rd function.
  checkRd <- function(Rd, defines = .Platform$OS.type, stages = "render", unknownOK = TRUE, listOK = TRUE, ..., def_enc = FALSE) NULL

  #' This reports for each of the files produced by save the size, if it was saved in ASCII or XDR binary format, and if it was compressed (and if so in what format).
  checkRdaFiles <- function(paths) NULL

  #' Checks the specified R package or code file for occurrences of T or F, and gathers the expression containing these. This is useful as in R T and F are just variables which are set to the logicals TRUE and FALSE by default, but are not reserved words and hence can be overwritten by the user. Hence, one should always use TRUE and FALSE for the logicals.
  checkTnF <- function(package, dir, file, lib.loc = NULL) NULL

  #' Check all vignettes of a package by running Sweave (or other custom weave function) and/or Stangle (or other custom tangle function) on them. All R source code files found after the tangling step are sourceed to check whether all code can be executed without errors.
  checkVignettes <- function(package, dir, lib.loc = NULL, tangle = TRUE, weave = TRUE, latex = FALSE, workdir = c("tmp", "src", "cur"), keepfiles = FALSE) NULL

  #' Find inconsistencies between actual and documented ‘structure’ of R objects in a package. codoc compares names and optionally also corresponding positions and default values of the arguments of functions. codocClasses and codocData compare slot names of S4 classes and variable names of data sets, respectively.
  codoc <- function(package, dir, lib.loc = NULL, use.values = NULL, verbose = getOption("verbose")) NULL

  #' Find inconsistencies between actual and documented ‘structure’ of R objects in a package. codoc compares names and optionally also corresponding positions and default values of the arguments of functions. codocClasses and codocData compare slot names of S4 classes and variable names of data sets, respectively.
  codocClasses <- function(package, lib.loc = NULL) NULL

  #' Find inconsistencies between actual and documented ‘structure’ of R objects in a package. codoc compares names and optionally also corresponding positions and default values of the arguments of functions. codocClasses and codocData compare slot names of S4 classes and variable names of data sets, respectively.
  codocData <- function(package, lib.loc = NULL) NULL

  #' Re-save PDF files (especially vignettes) more compactly. Support function for R CMD build --compact-vignettes.
  compactPDF <- function(paths, qpdf = Sys.which(Sys.getenv("R_QPDF", "qpdf")), gs_cmd = Sys.getenv("R_GSCMD", ""), gs_quality = Sys.getenv("GS_QUALITY", "none"), gs_extras = character(), verbose = FALSE) NULL

  #' Match delimited substrings in a character vector, with proper nesting.
  delimMatch <- function(x, delim = c("{", "}"), syntax = "Rd") NULL

  #' Find ‘reverse’ dependencies of packages, that is those packages which depend on this one, and (optionally) so on recursively.
  dependsOnPkgs <- function(pkgs, dependencies = "strong", recursive = TRUE, lib.loc = NULL, installed = utils::installed.packages(lib.loc, fields = "Enhances")) NULL

  #' Translate non-ASCII characters in text to LaTeX escape sequences.
  encoded_text_to_latex <- function(x, encoding = c("latin1", "latin2", "latin9", "UTF-8", "utf8")) NULL

  #' Utilities for listing files, and manipulating file paths.
  file_ext <- function(x) NULL

  #' Utilities for listing files, and manipulating file paths.
  file_path_as_absolute <- function(x) NULL

  #' Utilities for listing files, and manipulating file paths.
  file_path_sans_ext <- function(x, compression = FALSE) NULL

  #' Find a GhostScript executable in a cross-platform way.
  find_gs_cmd <- function(gs_cmd = "") NULL

  #' This function defines and registers styles for rendering bibentry objects into ‘Rd’ format, for later conversion to text, HTML, etc.
  getBibstyle <- function(all = FALSE) NULL

  #' This function gets information on installed vignettes.
  getVignetteInfo <- function(package = NULL, lib.loc = NULL, all = TRUE) NULL

  #' This function generates the standard HTML header used on R help pages.
  HTMLheader <- function(title = "R", logo = TRUE, up = NULL, top = file.path(Rhome, "doc/html/index.html"), Rhome = "", css = file.path(Rhome, "doc/html/R.css"), headerTitle = paste("R:", title), outputEncoding = "UTF-8") NULL

  #' Utilities for listing files, and manipulating file paths.
  list_files_with_exts <- function(dir, exts, all.files = FALSE, full.names = TRUE) NULL

  #' Utilities for listing files, and manipulating file paths.
  list_files_with_type <- function(dir, type, all.files = FALSE, full.names = TRUE, OS_subdirs = .OStype()) NULL

  #' Loads macros from an ‘.Rd’ file, or from several ‘.Rd’ files contained in a package.
  loadRdMacros <- function(file, macros = TRUE) NULL

  #' A utility for R Core members to prepare a package of updated translations.
  make_translations_pkg <- function(srcdir, outDir = ".", append = "-1") NULL

  #' Determine the location of the user and site specific ‘Makevars’ files for customizing package compilation.
  makevars_site <- function() NULL

  #' Determine the location of the user and site specific ‘Makevars’ files for customizing package compilation.
  makevars_user <- function() NULL

  #' The Rd parser records locations in ‘.Rd’ files from which components of the file are read. Output generators Rd2HTML and Rd2latex can output information about these locations as “concordances” between source and output lines.
  matchConcordance <- function(linenum, concordance) NULL

  #' Compute the 32-byte MD5 hashes of one or more files.
  md5sum <- function(files) NULL

  #' Find (recursively) dependencies or reverse dependencies of packages.
  package_dependencies <- function(packages = NULL, db = NULL, which = "strong", recursive = FALSE, reverse = FALSE, verbose = getOption("verbose")) NULL

  #' Write a skeleton for adding native routine registration to a package.
  package_native_routine_registration_skeleton <- function(dir, con = stdout(), align = TRUE, character_only = TRUE, include_declarations = TRUE) NULL

  #' This function reads an R documentation (Rd) file and parses it, for processing by other functions.
  parse_Rd <- function(file, srcfile = NULL, encoding = "unknown", verbose = FALSE, fragment = FALSE, warningCalls = TRUE, macros = file.path(R.home("share"), "Rd", "macros", "system.Rd"), permissive = FALSE) NULL

  #' The parseLatex function parses LaTeX source, producing a structured object; deparseLatex reverses the process. The latexToUtf8 function takes a LaTeX object, and processes a number of different macros to convert them into the corresponding UTF-8 characters.
  parseLatex <- function(text, filename = deparse1(substitute(text)), verbose = FALSE, verbatim = c("verbatim", "verbatim*", "Sinput", "Soutput"), verb = "\\Sexpr") NULL

  #' Generate a single-page HTML reference manual from the Rd sources contained in an installed or source R package.
  pkg2HTML <- function(package, dir = NULL, lib.loc = NULL, outputEncoding = "UTF-8", stylesheet = file.path(R.home("doc"), "html", "R-nav.css"), hooks = list(pkg_href = function(pkg) sprintf("%s.html", pkg)), texmath = getOption("help.htmlmath"), prism = TRUE, out = NULL, toc_entry = c("title", "name"), ..., Rhtml = FALSE, mathjax_config = file.path(R.home("doc"), "html", "mathjax-config.js"), include_description = TRUE) NULL

  #' pskill sends a signal to a process, usually to terminate it.
  pskill <- function(pid, signal = SIGTERM) NULL

  #' Get or set the ‘niceness’ of the current process, or one or more other processes.
  psnice <- function(pid = Sys.getpid(), value = NA_integer_) NULL

  #' Directories for storing R-related user-specific data, configuration and cache files.
  R_user_dir <- function(package, which = c("data", "config", "cache")) NULL

  #' Invoke R CMD tools from within R.
  Rcmd <- function(args, ...) NULL

  #' These functions take the output of parse_Rd(), an Rd object, and produce a help page from it. As they are mainly intended for internal use, their interfaces are subject to change.
  Rd2HTML <- function(Rd, out = "", package = "", defines = .Platform$OS.type, Links = NULL, Links2 = NULL, stages = "render", outputEncoding = "UTF-8", dynamic = FALSE, no_links = FALSE, fragment = FALSE, stylesheet = if (dynamic) "/doc/html/R.css" else "R.css", texmath = getOption("help.htmlmath"), concordance = FALSE, standalone = TRUE, hooks = list(), toc = isTRUE(getOption("help.htmltoc")), Rhtml = FALSE, ...) NULL

  #' This function sets various options for displaying text help.
  Rd2txt_options <- function(...) NULL

  #' Given two R output files, compute differences ignoring headers, footers and some other differences.
  Rdiff <- function(from, to, useDiff = FALSE, forEx = FALSE, nullPointers = TRUE, Log = FALSE) NULL

  #' Print a 2-column index table with names and titles from given R documentation files to a given output file or connection. The titles are nicely formatted between two column positions (typically 25 and 72, respectively).
  Rdindex <- function(RdFiles, outFile = "", type = NULL, width = 0.9 * getOption("width"), indent = NULL) NULL

  #' This function blanks out all non-text in an Rd file, for spell checking or other uses.
  RdTextFilter <- function(ifile, encoding = "unknown", keepSpacing = TRUE, drop = character(), keep = character(), macros = file.path(R.home("share"), "Rd", "macros", "system.Rd")) NULL

  #' Read item/description information from ‘00Index’-like files. Such files are description lists rendered in tabular form, and currently used for the ‘INDEX’ and ‘demo/00Index’ files of add-on packages.
  read.00Index <- function(file) NULL

  #' This function prints elements of a character vector which contain non-ASCII bytes, printing such bytes as a escape like ‘⁠<fc>⁠’.
  showNonASCII <- function(x) NULL

  #' This function starts the internal help server, so that HTML help pages are rendered when requested.
  startDynamicHelp <- function(start = TRUE) NULL

  #' Check source packages in a given directory, optionally with their reverse dependencies.
  summarize_check_packages_in_dir_depends <- function(dir, all = FALSE, which = c("Depends", "Imports", "LinkingTo")) NULL

  #' Check source packages in a given directory, optionally with their reverse dependencies.
  summarize_check_packages_in_dir_results <- function(dir, all = TRUE, full = FALSE, ...) NULL

  #' Check source packages in a given directory, optionally with their reverse dependencies.
  summarize_check_packages_in_dir_timings <- function(dir, all = FALSE, full = FALSE) NULL

  #' This function blanks out code chunks and Noweb markup in an Sweave input file, for spell checking or other uses.
  SweaveTeXFilter <- function(ifile, encoding = "unknown") NULL

  #' These functions allow an installed package to be tested, or all base and recommended packages.
  testInstalledPackage <- function(pkg, lib.loc = NULL, outDir = ".", types = c("examples", "tests", "vignettes"), srcdir = NULL, Ropts = "", ...) NULL

  #' Run latex/pdflatex, makeindex and bibtex until all cross-references are resolved to create a DVI or a PDF file.
  texi2dvi <- function(file, pdf = FALSE, clean = FALSE, quiet = TRUE, texi2dvi = getOption("texi2dvi"), texinputs = NULL, index = TRUE) NULL

  #' Run latex/pdflatex, makeindex and bibtex until all cross-references are resolved to create a DVI or a PDF file.
  texi2pdf <- function(file, clean = FALSE, quiet = TRUE, texi2dvi = getOption("texi2dvi"), texinputs = NULL, index = TRUE) NULL

  #' This generic function generates a complete HTML page from an object.
  toHTML <- function(x, ...) NULL

  #' Methods for this function render their associated classes as a fragment of Rd code, which can then be rendered into text, HTML, or LaTeX.
  toRd <- function(obj, ...) NULL

  #' Methods for this function render their associated classes as a fragment of Rd code, which can then be rendered into text, HTML, or LaTeX.
  toRd <- function(obj, style = NULL, ...) NULL

  #' Convert a character vector to title case, especially package titles.
  toTitleCase <- function(text) NULL

  #' Finds the objects in a package which are undocumented, in the sense that they are visible to the user (or data objects or S4 classes provided by the package), but no documentation entry exists.
  undoc <- function(package, dir, lib.loc = NULL) NULL

  #' Prepare the ‘po’ directory of a package and optionally compile and install the translations.
  update_pkg_po <- function(pkgdir, pkg = NULL, version = NULL, pot_make = TRUE, mo_make = TRUE, verbose = getOption("verbose"), mergeOpts = "", copyright, bugs) NULL

  #' Vignettes are normally processed by Sweave, but package writers may choose to use a different engine (e.g., one provided by the knitr, noweb or R.rsp packages). This function is used by those packages to register their engines, and internally by R to retrieve them.
  vignetteEngine <- function(name, weave, tangle, pattern = NULL, package = NULL, aspell = list()) NULL

  #' Extract metadata from a vignette source file.
  vignetteInfo <- function(file) NULL

  #' For each file in the ‘R’ directory (including system-specific subdirectories) of a source package, extract the unique arguments passed to these “message generating” calls;
  xgettext <- function(dir, verbose = FALSE, asCall = TRUE) NULL

  #' For each file in the ‘R’ directory (including system-specific subdirectories) of a source package, extract the unique arguments passed to these “message generating” calls;
  xgettext2pot <- function(dir, potFile, name = "R", version, bugs) NULL

  #' For each file in the ‘R’ directory (including system-specific subdirectories) of a source package, extract the unique arguments passed to these “message generating” calls;
  xngettext <- function(dir, verbose = FALSE) NULL
