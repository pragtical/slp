"""
The machinery of importlib: finders, loaders, hooks, etc.
"""

def all_suffixes() -> list[str]:
  """
  Returns a list of all recognized module suffixes for this process
  """
  ...

class BuiltinImporter:
  """
  An `importer` for built-in modules. All known built-in modules are listed in `sys.builtin_module_names`. This class implements the
  """

  def find_module(self, fullname: str, path: Sequence[str] | None=None) -> importlib.abc.Loader | None:
    """
    Call `obj.find_module(fullname, path)` on a `BuiltinImporter` instance. Check for `None` before using the result.
    """
    ...

  def find_spec(self, fullname: str, path: Sequence[str] | None=None, target: types.ModuleType | None=None) -> ModuleSpec | None:
    """
    Call `obj.find_spec(fullname, path, target)` on a `BuiltinImporter` instance. Check for `None` before using the result.
    """
    ...

  def is_package(self, fullname: str) -> bool:
    """
    Call `obj.is_package(fullname)` on a `BuiltinImporter` instance. The annotated result is `bool`.
    """
    ...

  def load_module(self, fullname: str) -> types.ModuleType:
    """
    Call `obj.load_module(fullname)` on a `BuiltinImporter` instance. The annotated result is `types.ModuleType`.
    """
    ...

  def get_code(self, fullname: str) -> None:
    """
    Call `obj.get_code(fullname)` on a `BuiltinImporter` instance. The operation returns no value.
    """
    ...

  def get_source(self, fullname: str) -> None:
    """
    Call `obj.get_source(fullname)` on a `BuiltinImporter` instance. The operation returns no value.
    """
    ...

  def module_repr(self, module: types.ModuleType) -> str:
    """
    Call `obj.module_repr(module)` on a `BuiltinImporter` instance. The annotated result is `str`.
    """
    ...

  def create_module(self, spec: ModuleSpec) -> types.ModuleType | None:
    """
    Call `obj.create_module(spec)` on a `BuiltinImporter` instance. Check for `None` before using the result.
    """
    ...

  def exec_module(self, module: types.ModuleType) -> None:
    """
    Call `obj.exec_module(module)` on a `BuiltinImporter` instance. The operation returns no value.
    """
    ...

class FrozenImporter:
  """
  An `importer` for frozen modules. This class implements the
  """

  def find_module(self, fullname: str, path: Sequence[str] | None=None) -> importlib.abc.Loader | None:
    """
    Call `obj.find_module(fullname, path)` on a `FrozenImporter` instance. Check for `None` before using the result.
    """
    ...

  def find_spec(self, fullname: str, path: Sequence[str] | None=None, target: types.ModuleType | None=None) -> ModuleSpec | None:
    """
    Call `obj.find_spec(fullname, path, target)` on a `FrozenImporter` instance. Check for `None` before using the result.
    """
    ...

  def is_package(self, fullname: str) -> bool:
    """
    Call `obj.is_package(fullname)` on a `FrozenImporter` instance. The annotated result is `bool`.
    """
    ...

  def load_module(self, fullname: str) -> types.ModuleType:
    """
    Call `obj.load_module(fullname)` on a `FrozenImporter` instance. The annotated result is `types.ModuleType`.
    """
    ...

  def get_code(self, fullname: str) -> None:
    """
    Call `obj.get_code(fullname)` on a `FrozenImporter` instance. The operation returns no value.
    """
    ...

  def get_source(self, fullname: str) -> None:
    """
    Call `obj.get_source(fullname)` on a `FrozenImporter` instance. The operation returns no value.
    """
    ...

  def module_repr(self, m: types.ModuleType) -> str:
    """
    Call `obj.module_repr(m)` on a `FrozenImporter` instance. The annotated result is `str`.
    """
    ...

  def create_module(self, spec: ModuleSpec) -> types.ModuleType | None:
    """
    Call `obj.create_module(spec)` on a `FrozenImporter` instance. Check for `None` before using the result.
    """
    ...

  def exec_module(self, module: types.ModuleType) -> None:
    """
    Call `obj.exec_module(module)` on a `FrozenImporter` instance. The operation returns no value.
    """
    ...

class ModuleSpec:
  """
  A specification for a module's import-system-related state.  This is typically exposed as the module's `module.__spec__` attribute.  Many of these attributes are also available directly on a module: for example, `module.__spec__.origin == module.__file__`.  Note, however, that while the *values* are usually equivalent, they can differ since there is no synchronization between the two objects.
  """

  name: str
  """
  The module's fully qualified name (see `module.__name__`). The `finder` should always set this attribute to a non-empty string.
  """

  loader: importlib.abc.Loader | None
  """
  The `loader` used to load the module (see `module.__loader__`). The `finder` should always set this attribute.
  """

  origin: str | None
  """
  The location the `loader` should use to load the module (see `module.__file__`). For example, for modules loaded from a `.py` file this is the filename. The `finder` should always set this attribute to a meaningful value for the `loader` to use.  In the uncommon case that there is not one (like for namespace packages), it should be set to `None`.
  """

  submodule_search_locations: list[str] | None
  """
  A (possibly empty) `sequence` of strings enumerating the locations in which a package's submodules will be found (see `module.__path__`). Most of the time there will only be a single directory in this list.
  """

  loader_state: Any
  """
  The `finder` may set this attribute to an object containing additional, module-specific data to use when loading the module.  Otherwise it should be set to `None`.
  """

  cached: str | None
  """
  The filename of a compiled version of the module's code (see `module.__cached__`). The `finder` should always set this attribute but it may be `None` for modules that do not need compiled code stored.
  """

  parent: str | None
  """
  (Read-only) The fully qualified name of the package the module is in (or the empty string for a top-level module). See `module.__package__`. If the module is a package then this is the same as `name`.
  """

  has_location: bool
  """
  `True` if the spec's `origin` refers to a loadable location, `False` otherwise.  This value impacts how `!origin` is interpreted and how the module's `module.__file__` is populated.
  """

BYTECODE_SUFFIXES: Any
"""
Declared as `BYTECODE_SUFFIXES = ['.pyc']`. Use the symbolic name because values can differ between platforms or releases.
"""

DEBUG_BYTECODE_SUFFIXES: Any
"""
Declared as `DEBUG_BYTECODE_SUFFIXES = ['.pyc']`. Use the symbolic name because values can differ between platforms or releases.
"""

EXTENSION_SUFFIXES: list[str]
"""
A list of strings representing the recognized file suffixes for extension modules.
"""

OPTIMIZED_BYTECODE_SUFFIXES: Any
"""
Declared as `OPTIMIZED_BYTECODE_SUFFIXES = ['.pyc']`. Use the symbolic name because values can differ between platforms or releases.
"""

SOURCE_SUFFIXES: list[str]
"""
A list of strings representing the recognized file suffixes for source modules.
"""

class ExtensionFileLoader(FileLoader):
  """
  A concrete implementation of `importlib.abc.ExecutionLoader` for extension modules.
  """

  def get_filename(self, fullname: str | None=None) -> str:
    """
    Returns `path`.
    """
    ...

  def get_source(self, fullname: str) -> None:
    """
    Returns `None` as extension modules do not have source code.
    """
    ...

  def create_module(self, spec: ModuleSpec) -> types.ModuleType:
    """
    Creates the module object from the given specification in accordance with `489`.
    """
    ...

  def exec_module(self, module: types.ModuleType) -> None:
    """
    Initializes the given module object in accordance with `489`.
    """
    ...

  def get_code(self, fullname: str) -> None:
    """
    Returns `None` as extension modules lack a code object.
    """
    ...

  def is_package(self, fullname: str) -> bool:
    """
    Returns `True` if the file path points to a package's `__init__` module based on `EXTENSION_SUFFIXES`.
    """
    ...

  def load_module(self, fullname: str) -> types.ModuleType:
    """
    Call `obj.load_module(fullname)` on a `ExtensionFileLoader` instance. The annotated result is `types.ModuleType`.
    """
    ...

class FileFinder:
  """
  A concrete implementation of `importlib.abc.PathEntryFinder` which caches results from the file system.
  """

  path: str
  """
  The path the finder will search in.
  """

  def path_hook(self, *loader_details: tuple[type[importlib.abc.Loader], list[str]]) -> Callable[[str], importlib.abc.PathEntryFinder]:
    """
    A class method which returns a closure for use on `sys.path_hooks`. An instance of `FileFinder` is returned by the closure using the path argument given to the closure directly and *loader_details* indirectly.
    """
    ...

class PathFinder:
  """
  A Finder for `sys.path` and package `__path__` attributes. This class implements the `importlib.abc.MetaPathFinder` ABC.
  """

  def invalidate_caches(self) -> None:
    """
    Calls `importlib.abc.PathEntryFinder.invalidate_caches` on all finders stored in `sys.path_importer_cache` that define the method. Otherwise entries in `sys.path_importer_cache` set to `None` are deleted.
    """
    ...

  def find_distributions(self, context: DistributionFinder.Context=...) -> Iterable[PathDistribution]:
    """
    Call `obj.find_distributions(context)` on a `PathFinder` instance. The annotated result is `Iterable[PathDistribution]`.
    """
    ...

  def find_spec(self, fullname: str, path: Sequence[str] | None=None, target: types.ModuleType | None=None) -> ModuleSpec | None:
    """
    Class method that attempts to find a spec for the module specified by *fullname* on `sys.path` or, if defined, on *path*. For each path entry that is searched,
    """
    ...

  def find_module(self, fullname: str, path: Sequence[str] | None=None) -> importlib.abc.Loader | None:
    """
    Call `obj.find_module(fullname, path)` on a `PathFinder` instance. Check for `None` before using the result.
    """
    ...

class SourceFileLoader(FileLoader, SourceLoader):
  """
  A concrete implementation of `importlib.abc.SourceLoader` by subclassing `importlib.abc.FileLoader` and providing some concrete implementations of other methods.
  """

  def set_data(self, path: str, data: ReadableBuffer, *, _mode: int=438) -> None:
    """
    Concrete implementation of `importlib.abc.SourceLoader.set_data`.
    """
    ...

  def path_stats(self, path: str) -> Mapping[str, Any]:
    """
    Concrete implementation of `importlib.abc.SourceLoader.path_stats`.
    """
    ...

  def source_to_code(self, data: ReadableBuffer | str | _ast.Module | _ast.Expression | _ast.Interactive, path: bytes | StrPath, *, _optimize: int=-1) -> types.CodeType:
    """
    Call `obj.source_to_code(data, path, _optimize)` on a `SourceFileLoader` instance. The annotated result is `types.CodeType`.
    """
    ...

class SourcelessFileLoader(FileLoader):
  """
  A concrete implementation of `importlib.abc.FileLoader` which can import bytecode files (i.e. no source code files exist).
  """

  def get_code(self, fullname: str) -> types.CodeType | None:
    """
    Returns the code object for `name` created from `path`.
    """
    ...

  def get_source(self, fullname: str) -> None:
    """
    Returns `None` as bytecode files have no source when this loader is used.
    """
    ...

  def is_package(self, fullname: str) -> bool:
    """
    Determines if the module is a package based on `path`.
    """
    ...

  def create_module(self, spec: ModuleSpec) -> types.ModuleType | None:
    """
    Call `obj.create_module(spec)` on a `SourcelessFileLoader` instance. Check for `None` before using the result.
    """
    ...

  def exec_module(self, module: types.ModuleType) -> None:
    """
    Call `obj.exec_module(module)` on a `SourcelessFileLoader` instance. The operation returns no value.
    """
    ...

  def load_module(self, fullname: str) -> types.ModuleType:
    """
    Call `obj.load_module(fullname)` on a `SourcelessFileLoader` instance. The annotated result is `types.ModuleType`.
    """
    ...

class WindowsRegistryFinder:
  """
  Use `importlib.machinery.WindowsRegistryFinder` in annotations or in `isinstance(value, importlib.machinery.WindowsRegistryFinder)` for runtime classes.
  """

  def find_module(self, fullname: str, path: Sequence[str] | None=None) -> importlib.abc.Loader | None:
    """
    Call `obj.find_module(fullname, path)` on a `WindowsRegistryFinder` instance. Check for `None` before using the result.
    """
    ...

  def find_spec(self, fullname: str, path: Sequence[str] | None=None, target: types.ModuleType | None=None) -> ModuleSpec | None:
    """
    Call `obj.find_spec(fullname, path, target)` on a `WindowsRegistryFinder` instance. Check for `None` before using the result.
    """
    ...

class NamespaceLoader:
  """
  Use `importlib.machinery.NamespaceLoader` in annotations or in `isinstance(value, importlib.machinery.NamespaceLoader)` for runtime classes.
  """

  def is_package(self, fullname: str) -> Literal[True]:
    """
    Call `obj.is_package(fullname)` on a `NamespaceLoader` instance. The annotated result is `Literal[True]`.
    """
    ...

  def get_source(self, fullname: str) -> Literal['']:
    """
    Call `obj.get_source(fullname)` on a `NamespaceLoader` instance. The annotated result is `Literal['']`.
    """
    ...

  def get_code(self, fullname: str) -> types.CodeType:
    """
    Call `obj.get_code(fullname)` on a `NamespaceLoader` instance. The annotated result is `types.CodeType`.
    """
    ...

  def create_module(self, spec: ModuleSpec) -> None:
    """
    Call `obj.create_module(spec)` on a `NamespaceLoader` instance. The operation returns no value.
    """
    ...

  def exec_module(self, module: types.ModuleType) -> None:
    """
    Call `obj.exec_module(module)` on a `NamespaceLoader` instance. The operation returns no value.
    """
    ...

  def load_module(self, fullname: str) -> types.ModuleType:
    """
    Call `obj.load_module(fullname)` on a `NamespaceLoader` instance. The annotated result is `types.ModuleType`.
    """
    ...

  def get_resource_reader(self, module: types.ModuleType) -> importlib.readers.NamespaceReader:
    """
    Call `obj.get_resource_reader(module)` on a `NamespaceLoader` instance. The annotated result is `importlib.readers.NamespaceReader`.
    """
    ...

  def module_repr(self, module: types.ModuleType) -> str:
    """
    Call `obj.module_repr(module)` on a `NamespaceLoader` instance. The annotated result is `str`.
    """
    ...

class AppleFrameworkLoader(ExtensionFileLoader):
  """
  A specialization of `importlib.machinery.ExtensionFileLoader` that is able to load extension modules in Framework format.
  """
