"""
Utility code for constructing importers, etc.
"""

def module_for_loader(fxn: Callable[_P, types.ModuleType]) -> Callable[_P, types.ModuleType]:
  """
  Decorator to handle selecting the proper module for loaders.
  """
  ...

def set_loader(fxn: Callable[_P, types.ModuleType]) -> Callable[_P, types.ModuleType]:
  """
  Set __loader__ on the returned module.
  """
  ...

def set_package(fxn: Callable[_P, types.ModuleType]) -> Callable[_P, types.ModuleType]:
  """
  Set __package__ on the returned module.
  """
  ...

def resolve_name(name: str, package: str | None) -> str:
  """
  Resolve a relative module name to an absolute one.
  """
  ...

def find_spec(name: str, package: str | None=None) -> importlib.machinery.ModuleSpec | None:
  """
  Return the spec for the specified module.
  """
  ...

class LazyLoader(Loader):
  """
  A loader that creates a module which defers loading until attribute access.
  """

  def factory(self, loader: Loader) -> Callable[..., LazyLoader]:
    """
    Construct a callable which returns the eager loader made lazy.
    """
    ...

  def exec_module(self, module: types.ModuleType) -> None:
    """
    Make the module load lazily.
    """
    ...

def source_hash(source_bytes: ReadableBuffer) -> bytes:
  """
  Return the hash of *source_bytes* as used in hash-based pyc files.
  """
  ...

def module_from_spec(spec: importlib.machinery.ModuleSpec) -> types.ModuleType:
  """
  Create a new module based on **spec** and
  """
  ...

def spec_from_loader(name: str, loader: LoaderProtocol | None, *, origin: str | None=None, is_package: bool | None=None) -> importlib.machinery.ModuleSpec | None:
  """
  A factory function for creating a `importlib.machinery.ModuleSpec` instance based on a loader.  The parameters have the same meaning as they do for ModuleSpec.  The function uses available `loader` APIs, such as
  """
  ...

MAGIC_NUMBER: bytes
"""
The bytes which represent the bytecode version number. If you need help with loading/writing bytecode then consider `importlib.abc.SourceLoader`.
"""

def cache_from_source(path: StrPath, debug_override: bool, *, optimization: None=None) -> str:
  """
  Return the `3147`/`488` path to the byte-compiled file associated with the source *path*.  For example, if *path* is `/foo/bar/baz.py` the return value would be `/foo/bar/__pycache__/baz.cpython-32.pyc` for Python 3.2. The `cpython-32` string comes from the current magic tag (see
  """
  ...

def cache_from_source(path: StrPath, debug_override: None=None, *, optimization: Any | None=None) -> str:
  """
  Return the `3147`/`488` path to the byte-compiled file associated with the source *path*.  For example, if *path* is `/foo/bar/baz.py` the return value would be `/foo/bar/__pycache__/baz.cpython-32.pyc` for Python 3.2. The `cpython-32` string comes from the current magic tag (see
  """
  ...

def decode_source(source_bytes: ReadableBuffer) -> str:
  """
  Decode the given bytes representing source code and return it as a string with universal newlines (as required by
  """
  ...

def source_from_cache(path: StrPath) -> str:
  """
  Given the *path* to a `3147` file name, return the associated source code file path.  For example, if *path* is `/foo/bar/__pycache__/baz.cpython-32.pyc` the returned path would be `/foo/bar/baz.py`.  *path* need not exist, however if it does not conform to `3147` or `488` format, a `ValueError` is raised. If
  """
  ...

def spec_from_file_location(name: str, location: StrOrBytesPath | None=None, *, loader: LoaderProtocol | None=None, submodule_search_locations: list[str] | None=...) -> importlib.machinery.ModuleSpec | None:
  """
  A factory function for creating a `importlib.machinery.ModuleSpec` instance based on the path to a file.  Missing information will be filled in on the spec by making use of loader APIs and by the implication that the module will be file-based.
  """
  ...
