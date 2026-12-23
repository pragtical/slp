import std/staticos

## This module implements path handling like os module but works at only compile-time. This module works even when cross compiling to OS that is not supported by os module.
module staticos

  ## Returns true if `filename` exists and is a regular file or symlink.
  proc staticFileExists*(filename: string): bool

  ## Returns true if the directory `dir` exists. If `dir` is a file, false is returned. Follows symlinks.
  proc staticDirExists*(dir: string): bool
  ## Walks over the directory `dir` and returns a seq with each directory or file in `dir`. The component type and full path for each item are returned.
  proc staticWalkDir*(dir: string; relative = false): seq[
