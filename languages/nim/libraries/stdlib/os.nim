import std/os

## This module contains basic operating system facilities like retrieving environment variables, working with directories, running shell commands, etc.
module os
  ## Expands `~` or a path starting with `~/` to a full path, replacing `~` with `getHomeDir()`_ (otherwise returns `path` unmodified). `expandTilde("~" / "appname.cfg") == getHomeDir() / "appname.cfg"`.
  proc expandTilde*(path: string): string

  ## Quote `s`, so it can be safely passed to Windows API.
  proc quoteShellWindows*(s: string): string

  ## Quote ``s``, so it can be safely passed to POSIX shell.
  proc quoteShellPosix*(s: string): string
  ## Returns the path of the currently running Nim compiler or nimble executable.
  proc getCurrentCompilerExe*(): string

  ## Determines whether ``path`` is hidden or not, using `this reference <https://en.wikipedia.org/wiki/Hidden_file_and_hidden_directory>`_.
  proc isHidden*(path: string): bool

  ## Returns `true` if `filename` is valid for crossplatform use.
  func isValidFilename*(filename: string, maxLen = 259.Positive): bool
