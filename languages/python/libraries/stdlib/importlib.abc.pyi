"""
Abstract base classes related to import.
"""

class Finder:
  """
  Legacy abstract base class for import finders.
  """

class ResourceLoader(Loader):
  """
  Abstract base class for loaders which can return data from their back-end storage to facilitate reading data to perform an import.
  """

  def get_data(self, path: str) -> bytes:
    """
    Abstract method which when implemented should return the bytes for the specified path. The path must be a str.
    """
    ...

class InspectLoader(Loader):
  """
  Abstract base class for loaders which support inspection about the modules they can load.
  """

  def is_package(self, fullname: str) -> bool:
    """
    Optional method which when implemented should return whether the module is a package. The fullname is a str. Returns a bool.
    """
    ...

  def get_code(self, fullname: str) -> types.CodeType | None:
    """
    Method which returns the code object for the module.
    """
    ...

  def get_source(self, fullname: str) -> str | None:
    """
    Abstract method which should return the source code for the module. The fullname is a str. Returns a str.
    """
    ...

  def exec_module(self, module: types.ModuleType) -> None:
    """
    Implementation of `Loader.exec_module`.
    """
    ...

  def source_to_code(self, data: ReadableBuffer | str | _ast.Module | _ast.Expression | _ast.Interactive, path: bytes | StrPath='<string>') -> types.CodeType:
    """
    Compile 'data' into a code object.
    """
    ...

class ExecutionLoader(InspectLoader):
  """
  Abstract base class for loaders that wish to support the execution of modules as scripts.
  """

  def get_filename(self, fullname: str) -> str:
    """
    Abstract method which should return the value that __file__ is to be set to.
    """
    ...

class SourceLoader(ResourceLoader, ExecutionLoader):
  """
  Abstract base class for loading source code (and optionally any corresponding bytecode).
  """

  def path_mtime(self, path: str) -> float:
    """
    Return the (int) modification time for the path (str).
    """
    ...

  def set_data(self, path: str, data: bytes) -> None:
    """
    Write the bytes to the path (if possible).
    """
    ...

  def get_source(self, fullname: str) -> str | None:
    """
    Concrete implementation of `InspectLoader.get_source`.
    """
    ...

  def path_stats(self, path: str) -> Mapping[str, Any]:
    """
    Return a metadata dict for the source pointed to by the path (str). Possible keys: - 'mtime' (mandatory) is the numeric timestamp of last source code modification; - 'size' (optional) is the size in bytes of the source code.
    """
    ...

class MetaPathFinder:
  """
  Abstract base class for import finders on sys.meta_path.
  """

  def find_module(self, fullname: str, path: Sequence[str] | None) -> Loader | None:
    """
    Return a loader for the module.
    """
    ...

  def invalidate_caches(self) -> None:
    """
    An optional method for clearing the finder's cache, if any. This method is used by importlib.invalidate_caches().
    """
    ...

  def find_spec(self, fullname: str, path: Sequence[str] | None, target: types.ModuleType | None=..., /) -> ModuleSpec | None:
    """
    An abstract method for finding a spec for the specified module.  If this is a top-level import, *path* will be `None`.  Otherwise, this is a search for a subpackage or module and *path* will be the value of `module.__path__` from the parent package. If a spec cannot be found, `None` is returned. When passed in, `target` is a module object that the finder may use to make a more educated guess about what spec to return.
    """
    ...

class PathEntryFinder:
  """
  Abstract base class for path entry finders used by PathFinder.
  """

  def find_module(self, fullname: str) -> Loader | None:
    """
    Locate module for `PathEntryFinder`.
    """
    ...

  def find_loader(self, fullname: str) -> tuple[Loader | None, Sequence[str]]:
    """
    Return (loader, namespace portion) for the path entry.
    """
    ...

  def invalidate_caches(self) -> None:
    """
    An optional method for clearing the finder's cache, if any. This method is used by PathFinder.invalidate_caches().
    """
    ...

  def find_spec(self, fullname: str, target: types.ModuleType | None=...) -> ModuleSpec | None:
    """
    An abstract method for finding a spec for the specified module.  The finder will search for the module only within the `path entry` to which it is assigned.  If a spec cannot be found, `None` is returned.  When passed in, `target` is a module object that the finder may use to make a more educated guess about what spec to return. `importlib.util.spec_from_loader` may be useful for implementing concrete `PathEntryFinders`.
    """
    ...

class FileLoader(ResourceLoader, ExecutionLoader):
  """
  Abstract base class partially implementing the ResourceLoader and ExecutionLoader ABCs.
  """

  name: str
  """
  The name of the module the loader can handle.
  """

  path: str
  """
  Path to the file of the module.
  """

  def get_data(self, path: str) -> bytes:
    """
    Reads *path* as a binary file and returns the bytes from it.
    """
    ...

  def get_filename(self, fullname: str | None=None) -> str:
    """
    Returns `path`.
    """
    ...

  def load_module(self, fullname: str | None=None) -> types.ModuleType:
    """
    Calls super's `load_module()`.
    """
    ...

class ResourceReader:
  """
  Represents resource reader in `importlib.abc`. Use `open_resource`, `resource_path`, `is_resource` and `contents` to work with an instance.
  """

  def open_resource(self, resource: str) -> IO[bytes]:
    """
    Open the named package resource as a binary stream. Close it after reading, preferably with a context manager.
    """
    ...

  def resource_path(self, resource: str) -> str:
    """
    Return a filesystem path for the resource if the loader provides one. A resource inside an archive may lack a permanent path.
    """
    ...

  def is_resource(self, path: str) -> bool:
    """
    Return whether `ResourceReader` is resource.
    """
    ...

  def contents(self) -> Iterator[str]:
    """
    Iterate the resource names known to this package reader. Prefer `files().iterdir()` in new code.
    """
    ...

class Traversable(Protocol):
  """
  Extends `Protocol` for traversable. Pass to `resources.as_file()`.
  """

  def is_dir(self) -> bool:
    """
    Return whether `Traversable` is directory.
    """
    ...

  def is_file(self) -> bool:
    """
    Return whether `Traversable` is file.
    """
    ...

  def iterdir(self) -> Iterator[Traversable]:
    """
    Iterate direct children of this resource directory without recursively visiting subdirectories.
    """
    ...

  def joinpath(self, *descendants: str) -> Traversable:
    """
    Build a child resource path from one or more relative components without opening it.
    """
    ...

  def joinpath(self, child: str, /) -> Traversable:
    """
    Build a child resource path from one or more relative components without opening it.
    """
    ...

  def open(self, mode: Literal['r']='r', *, encoding: str | None=None, errors: str | None=None) -> IO[str]:
    """
    Open a resource for use with `Traversable`.
    """
    ...

  def open(self, mode: Literal['rb']) -> IO[bytes]:
    """
    Open a resource for use with `Traversable`.
    """
    ...

  name: str
  """
  Name exposed by `Traversable`. Read it from the instance as `obj.name`.
  """

  def read_bytes(self) -> bytes:
    """
    Read bytes from `Traversable`.
    """
    ...

  def read_text(self, encoding: str | None=None) -> str:
    """
    Read text from `Traversable`.
    """
    ...

class TraversableResources(ResourceReader):
  """
  Extends `ResourceReader` for traversable resources. Use `files`, `open_resource`, `resource_path` and `is_resource` to work with an instance.
  """

  def files(self) -> Traversable:
    """
    Return a traversable root for package resources. Append a resource name with `joinpath()` before reading.
    """
    ...

  def open_resource(self, resource: str) -> BufferedReader:
    """
    Open the named package resource as a binary stream. Close it after reading, preferably with a context manager.
    """
    ...

  def resource_path(self, resource: Any) -> str:
    """
    Return a filesystem path for the resource if the loader provides one. A resource inside an archive may lack a permanent path.
    """
    ...

  def is_resource(self, path: str) -> bool:
    """
    Return whether `TraversableResources` is resource.
    """
    ...

  def contents(self) -> Iterator[str]:
    """
    Iterate the resource names known to this package reader. Prefer `files().iterdir()` in new code.
    """
    ...

class Loader:
  """
  An abstract base class for a `loader`. See `302` for the exact definition for a loader.
  """

  def load_module(self, fullname: str) -> types.ModuleType:
    """
    A legacy method for loading a module.  If the module cannot be loaded, `ImportError` is raised, otherwise the loaded module is returned.
    """
    ...

  def module_repr(self, module: types.ModuleType) -> str:
    """
    Call `obj.module_repr(module)` on a `Loader` instance. The annotated result is `str`.
    """
    ...

  def create_module(self, spec: ModuleSpec) -> types.ModuleType | None:
    """
    A method that returns the module object to use when importing a module.  This method may return `None`, indicating that default module creation semantics should take place.
    """
    ...

  def exec_module(self, module: types.ModuleType) -> None:
    """
    An abstract method that executes the module in its own namespace when a module is imported or reloaded.  The module should already be initialized when `exec_module` is called.  When this method exists,
    """
    ...
