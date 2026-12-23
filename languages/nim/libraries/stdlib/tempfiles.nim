import std/tempfiles

## This module creates temporary files and directories.
module tempfiles

  ## Generates a path name in `dir`.
  proc genTempPath*(prefix, suffix: string, dir = ""): string

  ## Creates a new temporary file in the directory `dir`.
  proc createTempFile*(prefix, suffix: string, dir = ""): tuple[cfile: File, path: string]

  ## Creates a new temporary directory in the directory `dir`.
  proc createTempDir*(prefix, suffix: string, dir = ""): string
