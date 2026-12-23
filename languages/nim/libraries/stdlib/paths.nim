import std/paths

## This module implements path handling.
module paths
  ## Compute a hash value for use in tables or sets. Equal keys must produce equal hashes.
  func hash*(x: Path): Hash
  ## Append a value after the last occupied position, growing the logical length.
  func add*(x: var Path, y: Path)

  ## Splits a directory into `(head, tail)` tuple, so that ``head / tail == path`` (except for edge cases like "/usr").
  func splitPath*(path: Path): tuple[head, tail: Path]

  ## Splits a filename into `(dir, name, extension)` tuple.
  func splitFile*(path: Path): tuple[dir, name: Path, ext: string]

  ## Checks whether a given `path` is absolute.
  func isAbsolute*(path: Path): bool

  ## Converts `path` to a path relative to `base`.
  proc relativePath*(path, base: Path, sep = DirSep): Path

  ## Returns true if `path` is relative to `base`.
  proc isRelativeTo*(path: Path, base: Path): bool

  ## Returns the parent directory of `path`.
  func parentDir*(path: Path): Path

  ## Returns the tail part of `path`.
  func tailDir*(path: Path): Path

  ## Checks whether a given `path` is a root directory.
  func isRootDir*(path: Path): bool

  ## Walks over all parent directories of a given `path`.
  iterator parentDirs*(path: Path, fromRoot=false, inclusive=true): Path

  ## Extracts the filename of a given `path`.
  func extractFilename*(path: Path): Path

  ## Like `extractFilename proc`_, but ignores trailing dir separator; aka: `baseName`:idx: in some other languages.
  func lastPathPart*(path: Path): Path

  ## Changes the file extension to `ext`.
  func changeFileExt*(filename: Path, ext: string): Path

  ## Adds the file extension `ext` to `filename`, unless `filename` already has an extension.
  func addFileExt*(filename: Path, ext: string): Path

  ## Converts an UNIX-like path to a native one.
  func unixToNativePath*(path: Path, drive=Path("")): Path

  ## Returns the `current working directory`:idx: i.e. where the built binary is run.
  proc getCurrentDir*(): Path
  ## Normalize path syntax according to the target platform. This does not check that the target exists.
  proc normalizeExe*(file: var Path)
  ## Normalize path syntax according to the target platform. This does not check that the target exists.
  proc normalizePath*(path: var Path)
  ## Normalize path syntax according to the target platform. This does not check that the target exists.
  proc normalizePathEnd*(path: var Path, trailingSep = false)

  ## Returns the absolute path of `path`, rooted at `root` (which must be absolute; default: current directory). If `path` is absolute, return it, ignoring `root`.
  proc absolutePath*(path: Path, root = getCurrentDir()): Path
  ## Expands `~` or a path starting with `~/` to a full path, replacing `~` with `getHomeDir() <appdirs.html#getHomeDir>`_ (otherwise returns `path` unmodified). `expandTilde(Path("~") / Path("appname.cfg")) == getHomeDir() / Path("appname.cfg")`.
  proc expandTilde*(path: Path): Path
