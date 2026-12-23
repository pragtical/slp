import std/editdistance

## This module implements an algorithm to compute the `edit distance`:idx: between two Unicode strings.
module editdistance

  ## Returns the **unicode-rune** edit distance between `a` and `b`.
  proc editDistance*(a, b: string): int

  ## Returns the edit distance between `a` and `b`.
  proc editDistanceAscii*(a, b: string): int
