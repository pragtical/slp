"""
Removed in Python 3.12. Import `distutils.dir_util` for directory util support. Its public interface includes `mkpath`, `create_tree`, `copy_tree` and `remove_tree`.
"""

def mkpath(name: str, mode: int=511, verbose: bool | Literal[0, 1]=1, dry_run: bool | Literal[0, 1]=0) -> list[str]:
  """
  Create a directory and any missing ancestor directories.
  """
  ...

def create_tree(base_dir: StrPath, files: Iterable[StrPath], mode: int=511, verbose: bool | Literal[0, 1]=1, dry_run: bool | Literal[0, 1]=0) -> None:
  """
  Create all the empty directories under 'base_dir' needed to put 'files' there.
  """
  ...

def copy_tree(src: StrPath, dst: str, preserve_mode: bool | Literal[0, 1]=1, preserve_times: bool | Literal[0, 1]=1, preserve_symlinks: bool | Literal[0, 1]=0, update: bool | Literal[0, 1]=0, verbose: bool | Literal[0, 1]=1, dry_run: bool | Literal[0, 1]=0) -> list[str]:
  """
  Copy an entire directory tree 'src' to a new location 'dst'.
  """
  ...

def remove_tree(directory: StrOrBytesPath, verbose: bool | Literal[0, 1]=1, dry_run: bool | Literal[0, 1]=0) -> None:
  """
  Recursively remove an entire directory tree.
  """
  ...
