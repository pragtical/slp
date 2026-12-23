import std/pathnorm

## OS-Path normalization. Used by `os.nim` but also generally useful for dealing with paths.
module pathnorm
  ## Test whether another result is available before advancing the iterator.
  proc hasNext*(it: PathIter; x: string): bool
  ## Return the boundaries of the next component as the path normalizer advances through the input.
  proc next*(it: var PathIter; x: string): (int, int)
  ## Normalize path syntax according to the target platform. This does not check that the target exists.
  proc normalizePath*(path: string; dirSep = DirSep): string
