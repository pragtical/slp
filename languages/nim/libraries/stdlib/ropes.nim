import std/ropes

## This module contains support for a `rope`:idx: data type.
module ropes

  ## The rope's length.
  proc len*(a: Rope): int

  ## Converts a string to a rope.
  proc rope*(s: string = ""): Rope

  ## Converts an int to a rope.
  proc rope*(i: BiggestInt): Rope

  ## Converts a float to a rope.
  proc rope*(f: BiggestFloat): Rope

  ## Enables the caching of leaves. This reduces the memory footprint at the cost of runtime efficiency.
  proc enableCache*()

  ## The cache is discarded and disabled. The GC will reuse its used memory.
  proc disableCache*()

  ## Adds `b` to the rope `a`.
  proc add*(a: var Rope, b: Rope)

  ## Adds `b` to the rope `a`.
  proc add*(a: var Rope, b: string)

  ## Iterates over any leaf string in the rope `r`.
  iterator leaves*(r: Rope): string

  ## Iterates over any character in the rope `r`.
  iterator items*(r: Rope): char

  ## Writes a rope to a file.
  proc write*(f: File, r: Rope)

  ## Writes a rope to a stream.
  proc write*(s: Stream, r: Rope)

  ## Shortcut for `add(c, frmt % args)`.
  proc addf*(c: var Rope, frmt: string, args: openArray[Rope])
