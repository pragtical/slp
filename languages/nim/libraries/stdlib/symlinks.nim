import std/symlinks

## This module implements symlink (symbolic link) handling.
module symlinks

  ## Returns true if the symlink `link` exists. Will return true regardless of whether the link points to a directory or file.
  proc symlinkExists*(link: Path): bool

  ## Create a symbolic link at `dest` which points to the item specified by `src`. On most operating systems, will fail if a link already exists.
  proc createSymlink*(src, dest: Path)

  ## Returns the stored target of the symbolic link `symlinkPath`.
  proc expandSymlink*(symlinkPath: Path): Path
