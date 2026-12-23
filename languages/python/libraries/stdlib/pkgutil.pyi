"""
Utilities to support packages.
"""

class ModuleInfo(NamedTuple):
  """
  A namedtuple that holds a brief summary of a module's info.
  """

  module_finder: MetaPathFinderProtocol | PathEntryFinderProtocol
  """
  Read `value.module_finder` on a `ModuleInfo` instance. The annotated type is `MetaPathFinderProtocol | PathEntryFinderProtocol`.
  """

  name: str
  """
  Read `value.name` on a `ModuleInfo` instance. The annotated type is `str`.
  """

  ispkg: bool
  """
  Read `value.ispkg` on a `ModuleInfo` instance. The annotated type is `bool`.
  """

def extend_path(path: _PathT, name: str) -> _PathT:
  """
  Extend a package's path.
  """
  ...

class ImpImporter:
  """
  PEP 302 Finder that wraps Python's "classic" import algorithm
  """

class ImpLoader:
  """
  PEP 302 Loader that wraps Python's "classic" import algorithm
  """

def find_loader(fullname: str) -> LoaderProtocol | None:
  """
  Find a "loader" object for fullname
  """
  ...

def get_loader(module_or_name: str) -> LoaderProtocol | None:
  """
  Get a "loader" object for module_or_name
  """
  ...

def get_importer(path_item: StrOrBytesPath) -> PathEntryFinderProtocol | None:
  """
  Retrieve a finder for the given path item
  """
  ...

def iter_importers(fullname: str='') -> Iterator[MetaPathFinderProtocol | PathEntryFinderProtocol]:
  """
  Yield finders for the given module name
  """
  ...

def iter_modules(path: Iterable[StrOrBytesPath] | None=None, prefix: str='') -> Iterator[ModuleInfo]:
  """
  Yields ModuleInfo for all submodules on path, or, if path is None, all top-level modules on sys.path.
  """
  ...

def read_code(stream: SupportsRead[bytes]) -> Any:
  """
  Read code from `pkgutil`.
  """
  ...

def walk_packages(path: Iterable[StrOrBytesPath] | None=None, prefix: str='', onerror: Callable[[str], object] | None=None) -> Iterator[ModuleInfo]:
  """
  Yields ModuleInfo for all modules recursively on path, or, if path is None, all accessible modules.
  """
  ...

def get_data(package: str, resource: str) -> bytes | None:
  """
  Get a resource from a package.
  """
  ...

def resolve_name(name: str, *, strict: bool=False) -> Any:
  """
  Resolve a name to an object.
  """
  ...

def resolve_name(name: str) -> Any:
  """
  Resolve a name to an object.
  """
  ...
