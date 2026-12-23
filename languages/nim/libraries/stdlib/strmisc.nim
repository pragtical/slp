import std/strmisc

## This module contains various string utility routines that are uncommonly used in comparison to the ones in `strutils <strutils.html>`_.
module strmisc

  ## Expands tab characters in `s`, replacing them by spaces.
  func expandTabs*(s: string, tabSize: int = 8): string

  ## Splits the string at the last occurrence of `sep` into a 3-tuple.
  func rpartition*(s: string, sep: string): (string, string, string)
