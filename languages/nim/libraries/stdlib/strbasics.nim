import std/strbasics

## This module provides some high performance string operations.
module strbasics

  ## Concatenates `x` and `y` in place. `y` must not overlap with `x` to allow future `memcpy` optimizations.
  proc add*(x: var string, y: openArray[char])

  ## Inplace version of `substr`.
  func setSlice*(s: var string, slice: Slice[int])

  ## Inplace version of `strip`. Strips leading or trailing `chars` (default: whitespace characters).
  func strip*(a: var string, leading = true, trailing = true, chars: set[char] = whitespaces)
