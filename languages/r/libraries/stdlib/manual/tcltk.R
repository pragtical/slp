#' R standard package `tcltk`. Qualify exported names with `tcltk::`.
`tcltk` <- new.env()

  #' This function controls or reports on the Tcl service mode, i.e., whether Tcl will respond to events.
  tclServiceMode <- function(on = NULL) NULL

  #' Use a Tk widget to choose a directory interactively.
  tk_choose.dir <- function(default = "", caption = "Select directory") NULL

  #' Use a Tk file dialog to choose a list of zero or more files interactively.
  tk_choose.files <- function(default = "", caption = "Select files", multi = TRUE, filters = NULL, index = 1) NULL

  #' An implementation of a generic message box using Tk.
  tk_messageBox <- function(type = c("ok", "okcancel", "yesno", "yesnocancel", "retrycancel", "abortretryignore"), message, caption = "", default = "", ...) NULL

  #' Select item(s) from a character vector using a Tk listbox.
  tk_select.list <- function(choices, preselect = NULL, multiple = FALSE, title = NULL) NULL

  #' This plugs into file.show, showing files in separate windows.
  tkpager <- function(file, header, title, delete.file) NULL

  #' Put up a Tk progress bar widget.
  tkProgressBar <- function(title = "R progress bar", label = "", min = 0, max = 1, initial = 0, width = 300) NULL

  #' Starts up the Tcl/Tk GUI
  tkStartGUI <- function() NULL
