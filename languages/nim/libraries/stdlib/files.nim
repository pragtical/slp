import std/files

## This module implements file handling.
module files

  ## Retrieves file permissions for `filename`.
  proc getFilePermissions*(filename: Path): set[FilePermission]

  ## Returns true if `filename` exists and is a regular file or symlink.
  proc fileExists*(filename: Path): bool

  ## Removes the `file`.
  proc tryRemoveFile*(file: Path): bool

  ## Removes the `file`.
  proc removeFile*(file: Path)
  ## Moves a file from `source` to `dest`.
  proc moveFile*(source, dest: Path)

  ## Copies a file from `source` to `dest`, where `dest.parentDir` must exist.
  proc copyFile*(source, dest: Path; options = cfSymlinkFollow; bufferSize = 16_384)

  ## Copies a file `source` into directory `dir`, which must exist.
  proc copyFileToDir*(source, dir: Path, options = cfSymlinkFollow; bufferSize = 16_384)
