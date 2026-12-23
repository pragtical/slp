"""
Removed in Python 3.12. This module provides the components needed to build your own __import__ function. Undocumented functions are obsolete.
"""

SEARCH_ERROR: int
"""
Declared as `SEARCH_ERROR = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

PY_SOURCE: int
"""
Declared as `PY_SOURCE = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

PY_COMPILED: int
"""
Declared as `PY_COMPILED = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

C_EXTENSION: int
"""
Declared as `C_EXTENSION = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

PY_RESOURCE: int
"""
Declared as `PY_RESOURCE = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

PKG_DIRECTORY: int
"""
Declared as `PKG_DIRECTORY = 5`. Use the symbolic name because values can differ between platforms or releases.
"""

C_BUILTIN: int
"""
Declared as `C_BUILTIN = 6`. Use the symbolic name because values can differ between platforms or releases.
"""

PY_FROZEN: int
"""
Declared as `PY_FROZEN = 7`. Use the symbolic name because values can differ between platforms or releases.
"""

PY_CODERESOURCE: int
"""
Declared as `PY_CODERESOURCE = 8`. Use the symbolic name because values can differ between platforms or releases.
"""

IMP_HOOK: int
"""
Declared as `IMP_HOOK = 9`. Use the symbolic name because values can differ between platforms or releases.
"""

def new_module(name: str) -> types.ModuleType:
  """
  Return a new empty module object called *name*. This object is *not* inserted in `sys.modules`.
  """
  ...

def get_magic() -> bytes:
  """
  Return the magic string value used to recognize byte-compiled code files (`.pyc` files). (This value may be different for each Python version.)
  """
  ...

def get_tag() -> str:
  """
  Return the magic tag for .pyc files.
  """
  ...

def cache_from_source(path: StrPath, debug_override: bool | None=None) -> str:
  """
  Return the `3147` path to the byte-compiled file associated with the source *path*. For example, if *path* is `/foo/bar/baz.py` the return value would be `/foo/bar/__pycache__/baz.cpython-32.pyc` for Python 3.2. The `cpython-32` string comes from the current magic tag (see `get_tag`; if `sys.implementation.cache_tag` is not defined then `NotImplementedError` will be raised).
  """
  ...

def source_from_cache(path: StrPath) -> str:
  """
  Given the *path* to a `3147` file name, return the associated source code file path. For example, if *path* is `/foo/bar/__pycache__/baz.cpython-32.pyc` the returned path would be `/foo/bar/baz.py`. *path* need not exist, however if it does not conform to `3147` format, a `ValueError` is raised. If `sys.implementation.cache_tag` is not defined, `NotImplementedError` is raised.
  """
  ...

def get_suffixes() -> list[tuple[str, str, int]]:
  """
  Return a list of 3-element tuples, each describing a particular type of module.
  """
  ...

class NullImporter:
  """
  The `NullImporter` type is a `302` import hook that handles non-directory path strings by failing to find any modules. Calling this type with an existing directory or empty string raises `ImportError`. Otherwise, a `NullImporter` instance is returned.
  """

  def find_module(self, fullname: Any) -> None:
    """
    Always returns None.
    """
    ...

def load_source(name: str, pathname: str, file: _FileLike | None=None) -> types.ModuleType:
  """
  Load source for `imp`.
  """
  ...

def load_compiled(name: str, pathname: str, file: _FileLike | None=None) -> types.ModuleType:
  """
  Load compiled for `imp`.
  """
  ...

def load_package(name: str, path: StrPath) -> types.ModuleType:
  """
  Load package for `imp`.
  """
  ...

def load_module(name: str, file: _FileLike | None, filename: str, details: tuple[str, str, int]) -> types.ModuleType:
  """
  Load a module that was previously found by `find_module` (or by an otherwise conducted search yielding compatible results). This function does more than importing the module: if the module was already imported, it will reload the module! The *name* argument indicates the full module name (including the package name, if this is a submodule of a package).
  """
  ...

def find_module(name: str, path: None | list[str] | list[PathLike[str]] | list[StrPath]=None) -> tuple[IO[Any], str, tuple[str, str, int]]:
  """
  Try to find the module *name*. If *path* is omitted or `None`, the list of directory names given by `sys.path` is searched, but first a few special places are searched: the function tries to find a built-in module with the given name (`C_BUILTIN`), then a frozen module (`PY_FROZEN`), and on some systems some other places are looked in as well (on Windows, it looks in the registry which may point to a specific file).
  """
  ...

def reload(module: types.ModuleType) -> types.ModuleType:
  """
  Reload a previously imported *module*. The argument must be a module object, so it must have been successfully imported before. This is useful if you have edited the module source file using an external editor and want to try out the new version without leaving the Python interpreter. The return value is the module object (the same as the *module* argument).
  """
  ...

def init_builtin(name: str) -> types.ModuleType | None:
  """
  Init builtin for `imp`. Call `imp.init_builtin(name)`.
  """
  ...

def load_dynamic(name: str, path: str, file: Any=None) -> types.ModuleType:
  """
  Load dynamic for `imp`.
  """
  ...

def acquire_lock() -> None:
  """
  Call `imp.acquire_lock()`. The operation returns no value.
  """
  ...

def create_dynamic(spec: ModuleSpec, file: Any=None, /) -> types.ModuleType:
  """
  Call `imp.create_dynamic(spec, file)`. The annotated result is `types.ModuleType`.
  """
  ...

def get_frozen_object(name: str, data: ReadableBuffer | None=None, /) -> types.CodeType:
  """
  Call `imp.get_frozen_object(name, data)`. The annotated result is `types.CodeType`.
  """
  ...

def get_frozen_object(name: str, /) -> types.CodeType:
  """
  Call `imp.get_frozen_object(name)`. The annotated result is `types.CodeType`.
  """
  ...

def init_frozen(name: str, /) -> types.ModuleType:
  """
  Call `imp.init_frozen(name)`. The annotated result is `types.ModuleType`.
  """
  ...

def is_builtin(name: str, /) -> int:
  """
  Call `imp.is_builtin(name)`. The annotated result is `int`.
  """
  ...

def is_frozen(name: str, /) -> bool:
  """
  Call `imp.is_frozen(name)`. The annotated result is `bool`.
  """
  ...

def is_frozen_package(name: str, /) -> bool:
  """
  Call `imp.is_frozen_package(name)`. The annotated result is `bool`.
  """
  ...

def lock_held() -> bool:
  """
  Call `imp.lock_held()`. The annotated result is `bool`.
  """
  ...

def release_lock() -> None:
  """
  Call `imp.release_lock()`. The operation returns no value.
  """
  ...
