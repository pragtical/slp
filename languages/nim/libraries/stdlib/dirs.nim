import std/dirs

## This module implements directory handling.
module dirs

  ## Returns true if the directory `dir` exists. If `dir` is a file, false is returned. Follows symlinks.
  proc dirExists*(dir: Path): bool

  ## Creates the `directory`:idx: `dir`.
  proc createDir*(dir: Path)

  ## Checks if a `directory`:idx: `dir` exists, and creates it otherwise.
  proc existsOrCreateDir*(dir: Path): bool

  ## Moves a directory from `source` to `dest`.
  proc moveDir*(source, dest: Path)

  ## Sets the `current working directory`:idx:; `OSError` is raised if `newDir` cannot been set.
  proc setCurrentDir*(newDir: Path)
  ## Copies a directory from `source` to `dest`.
  proc copyDir*(source, dest: Path; skipSpecial = false)
