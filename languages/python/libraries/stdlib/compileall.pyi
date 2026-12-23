"""
Module/script to byte-compile all .py files to .pyc files.
"""

def compile_dir(dir: StrPath, maxlevels: int | None=None, ddir: StrPath | None=None, force: bool=False, rx: _SupportsSearch | None=None, quiet: int=0, legacy: bool=False, optimize: int=-1, workers: int=1, invalidation_mode: PycInvalidationMode | None=None, *, stripdir: StrPath | None=None, prependdir: StrPath | None=None, limit_sl_dest: StrPath | None=None, hardlink_dupes: bool=False) -> bool:
  """
  Byte-compile all modules in the given directory tree.
  """
  ...

def compile_file(fullname: StrPath, ddir: StrPath | None=None, force: bool=False, rx: _SupportsSearch | None=None, quiet: int=0, legacy: bool=False, optimize: int=-1, invalidation_mode: PycInvalidationMode | None=None, *, stripdir: StrPath | None=None, prependdir: StrPath | None=None, limit_sl_dest: StrPath | None=None, hardlink_dupes: bool=False) -> bool:
  """
  Byte-compile one file.
  """
  ...

def compile_path(skip_curdir: bool=..., maxlevels: int=0, force: bool=False, quiet: int=0, legacy: bool=False, optimize: int=-1, invalidation_mode: PycInvalidationMode | None=None) -> bool:
  """
  Byte-compile all module on sys.path.
  """
  ...
