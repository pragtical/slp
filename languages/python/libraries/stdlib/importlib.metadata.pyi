"""
---------.
"""

def packages_distributions() -> Mapping[str, list[str]]:
  """
  Return a mapping of top-level packages to their distributions.
  """
  ...

class PackageNotFoundError(ModuleNotFoundError):
  """
  The package was not found.
  """

  name: str
  """
  Name exposed by `PackageNotFoundError`. Read it from the instance as `obj.name`.
  """

class MetadataNotFound(FileNotFoundError):
  """
  Extends `FileNotFoundError` for metadata not found. Refer to it as `importlib.metadata.MetadataNotFound` in annotations and type checks.
  """

class DeprecatedTuple:
  """
  Provide subscript item access for backward compatibility.
  """

class EntryPoint:
  """
  Details of an installed entry point.
  """

  pattern: ClassVar[Pattern[str]]
  """
  Class attribute. Access it on the class with `importlib.metadata.EntryPoint.pattern`.
  """

  name: str
  """
  Read `value.name` on a `EntryPoint` instance. The annotated type is `str`.
  """

  value: str
  """
  Read `value.value` on a `EntryPoint` instance. The annotated type is `str`.
  """

  group: str
  """
  Read `value.group` on a `EntryPoint` instance. The annotated type is `str`.
  """

  def load(self) -> Any:
    """
    Load the entry point from its definition. If only a module is indicated by the value, return that module. Otherwise, return the named object.
    """
    ...

  extras: list[str]
  """
  Extras exposed by `EntryPoint`. Read it from the instance as `obj.extras`.
  """

  module: str
  """
  Module exposed by `EntryPoint`. Read it from the instance as `obj.module`.
  """

  attr: str
  """
  Attribute exposed by `EntryPoint`. Read it from the instance as `obj.attr`.
  """

  dist: ClassVar[Distribution | None]
  """
  Read `value.dist` on a `EntryPoint` instance. Handle `None` before using the value.
  """

  def matches(self, *, name: str=..., value: str=..., group: str=..., module: str=..., attr: str=..., extras: list[str]=...) -> bool:
    """
    EntryPoint matches the given parameters.
    """
    ...

class EntryPoint:
  """
  Details of an installed entry point.
  """

  pattern: ClassVar[Pattern[str]]
  """
  Class attribute. Access it on the class with `importlib.metadata.EntryPoint.pattern`.
  """

  def load(self) -> Any:
    """
    Load the entry point from its definition. If only a module is indicated by the value, return that module. Otherwise, return the named object.
    """
    ...

  extras: list[str]
  """
  Extras exposed by `EntryPoint`. Read it from the instance as `obj.extras`.
  """

  module: str
  """
  Module exposed by `EntryPoint`. Read it from the instance as `obj.module`.
  """

  attr: str
  """
  Attribute exposed by `EntryPoint`. Read it from the instance as `obj.attr`.
  """

  dist: ClassVar[Distribution | None]
  """
  Read `value.dist` on a `EntryPoint` instance. Handle `None` before using the value.
  """

  def matches(self, *, name: str=..., value: str=..., group: str=..., module: str=..., attr: str=..., extras: list[str]=...) -> bool:
    """
    EntryPoint matches the given parameters.
    """
    ...

  name: str
  """
  Read `value.name` on a `EntryPoint` instance. The annotated type is `str`.
  """

  value: str
  """
  Read `value.value` on a `EntryPoint` instance. The annotated type is `str`.
  """

  group: str
  """
  Read `value.group` on a `EntryPoint` instance. The annotated type is `str`.
  """

class EntryPoints:
  """
  An immutable collection of selectable EntryPoint objects.
  """

  def select(self, *, name: str=..., value: str=..., group: str=..., module: str=..., attr: str=..., extras: list[str]=...) -> EntryPoints:
    """
    Select entry points from self that match the given parameters (typically group and/or name).
    """
    ...

  names: set[str]
  """
  Return the set of all names of all entry points.
  """

  groups: set[str]
  """
  Return the set of all groups of all entry points.
  """

class DeprecatedList:
  """
  Allow an otherwise immutable object to implement mutability for compatibility.
  """

class EntryPoints:
  """
  An immutable collection of selectable EntryPoint objects.
  """

  def select(self, *, name: str=..., value: str=..., group: str=..., module: str=..., attr: str=..., extras: list[str]=...) -> EntryPoints:
    """
    Select entry points from self that match the given parameters (typically group and/or name).
    """
    ...

  names: set[str]
  """
  Return the set of all names of all entry points.
  """

  groups: set[str]
  """
  Return the set of all groups of all entry points.
  """

class Deprecated:
  """
  Compatibility add-in for mapping to indicate that mapping behavior is deprecated.
  """

  def get(self, name: _KT, default: None=None) -> _VT | None:
    """
    Retrieve the current value from `Deprecated`.
    """
    ...

  def get(self, name: _KT, default: _VT) -> _VT:
    """
    Retrieve the current value from `Deprecated`.
    """
    ...

  def get(self, name: _KT, default: _T) -> _VT | _T:
    """
    Retrieve the current value from `Deprecated`.
    """
    ...

  def keys(self) -> dict_keys[_KT, _VT]:
    """
    Keys using `Deprecated`. The result is returned as `dict_keys[_KT, _VT]`.
    """
    ...

  def values(self) -> dict_values[_KT, _VT]:
    """
    Values using `Deprecated`. The result is returned as `dict_values[_KT, _VT]`.
    """
    ...

class SelectableGroups:
  """
  A backward- and forward-compatible result from entry_points that fully implements the dict interface.
  """

  def load(self, eps: Iterable[EntryPoint]) -> SelectableGroups:
    """
    Load the supplied input into `SelectableGroups`.
    """
    ...

  groups: set[str]
  """
  Returns `self._all.groups`.
  """

  names: set[str]
  """
  for coverage: >>> SelectableGroups().names
  """

  def select(self) -> SelectableGroups:
    """
    Select using `SelectableGroups`. The result is returned as `SelectableGroups`.
    """
    ...

  def select(self, *, name: str=..., value: str=..., group: str=..., module: str=..., attr: str=..., extras: list[str]=...) -> EntryPoints:
    """
    Select using `SelectableGroups`. The result is returned as `EntryPoints`.
    """
    ...

class PackagePath:
  """
  A reference to a path in a package
  """

  def read_text(self, encoding: str='utf-8') -> str:
    """
    Returns `self.locate().read_text(encoding=encoding)`.
    """
    ...

  def read_binary(self) -> bytes:
    """
    Returns `self.locate().read_bytes()`.
    """
    ...

  def locate(self) -> PathLike[str]:
    """
    Return a path-like object for this path
    """
    ...

  hash: FileHash | None
  """
  Read `value.hash` on a `PackagePath` instance. Handle `None` before using the value.
  """

  size: int | None
  """
  Read `value.size` on a `PackagePath` instance. Handle `None` before using the value.
  """

  dist: Distribution
  """
  Read `value.dist` on a `PackagePath` instance. The annotated type is `Distribution`.
  """

class FileHash:
  """
  Represents file hash in `importlib.metadata`. Refer to it as `importlib.metadata.FileHash` in annotations and type checks.
  """

  mode: str
  """
  Read `value.mode` on a `FileHash` instance. The annotated type is `str`.
  """

  value: str
  """
  Read `value.value` on a `FileHash` instance. The annotated type is `str`.
  """

class DeprecatedNonAbstract:
  """
  Represents deprecated non abstract in `importlib.metadata`. Refer to it as `importlib.metadata.DeprecatedNonAbstract` in annotations and type checks.
  """

class Distribution(_distribution_parent):
  """
  An abstract Python distribution package.
  """

  def read_text(self, filename: str) -> str | None:
    """
    Attempt to load metadata file given by the name.
    """
    ...

  def locate_file(self, path: StrPath) -> _SimplePath:
    """
    Given a path to a file in this distribution, return a SimplePath to it.
    """
    ...

  def from_name(self, name: str) -> Distribution:
    """
    Return the Distribution for the given package name.
    """
    ...

  def discover(self, *, context: DistributionFinder.Context) -> Iterable[Distribution]:
    """
    Return an iterable of Distribution objects for all packages.
    """
    ...

  def discover(self, *, context: None=None, name: str | None=..., path: list[str]=..., **kwargs: Any) -> Iterable[Distribution]:
    """
    Return an iterable of Distribution objects for all packages.
    """
    ...

  def at(self, path: StrPath) -> PathDistribution:
    """
    Return a Distribution for the indicated metadata path.
    """
    ...

  metadata: PackageMetadata
  """
  Return the parsed metadata for this Distribution.
  """

  entry_points: EntryPoints
  """
  Return EntryPoints for this distribution.
  """

  version: str
  """
  Return the 'Version' metadata for the distribution package.
  """

  files: list[PackagePath] | None
  """
  Files in this distribution.
  """

  requires: list[str] | None
  """
  Generated requirements specified for this Distribution
  """

  name: str
  """
  Return the 'Name' metadata for the distribution package.
  """

  origin: types.SimpleNamespace | None
  """
  Returns `self._load_json('direct_url.json')`.
  """

class DistributionFinder(MetaPathFinder):
  """
  A MetaPathFinder capable of discovering installed distributions.
  """

  class Context:
    """
    Use `importlib.metadata.DistributionFinder.Context` in annotations or in `isinstance(value, importlib.metadata.DistributionFinder.Context)` for runtime classes.
    """

    name: str | None
    """
    Read `value.name` on a `DistributionFinder.Context` instance. Handle `None` before using the value.
    """

    path: list[str]
    """
    Read `value.path` on a `DistributionFinder.Context` instance. The annotated type is `list[str]`.
    """

  def find_distributions(self, context: DistributionFinder.Context=...) -> Iterable[Distribution]:
    """
    Find distributions.
    """
    ...

class MetadataPathFinder(DistributionFinder):
  """
  A MetaPathFinder capable of discovering installed distributions.
  """

  def find_distributions(self, context: DistributionFinder.Context=...) -> Iterable[PathDistribution]:
    """
    Find distributions.
    """
    ...

  def invalidate_caches(self) -> None:
    """
    An optional method for clearing the finder's cache, if any. This method is used by importlib.invalidate_caches().
    """
    ...

class PathDistribution(Distribution):
  """
  An abstract Python distribution package.
  """

  def read_text(self, filename: StrPath) -> str | None:
    """
    Attempt to load metadata file given by the name.
    """
    ...

  def locate_file(self, path: StrPath) -> _SimplePath:
    """
    Given a path to a file in this distribution, return a SimplePath to it.
    """
    ...

def distribution(distribution_name: str) -> Distribution:
  """
  Get the ``Distribution`` instance for the named package.
  """
  ...

def distributions(*, context: DistributionFinder.Context) -> Iterable[Distribution]:
  """
  Get all ``Distribution`` instances in the current environment.
  """
  ...

def distributions(*, context: None=None, name: str | None=..., path: list[str]=..., **kwargs: Any) -> Iterable[Distribution]:
  """
  Get all ``Distribution`` instances in the current environment.
  """
  ...

def metadata(distribution_name: str) -> PackageMetadata:
  """
  Get the metadata for the named package.
  """
  ...

def entry_points(*, name: str=..., value: str=..., group: str=..., module: str=..., attr: str=..., extras: list[str]=...) -> EntryPoints:
  """
  Return EntryPoint objects for all installed packages.
  """
  ...

def entry_points() -> SelectableGroups:
  """
  Return EntryPoint objects for all installed packages.
  """
  ...

def entry_points(*, name: str=..., value: str=..., group: str=..., module: str=..., attr: str=..., extras: list[str]=...) -> EntryPoints:
  """
  Return EntryPoint objects for all installed packages.
  """
  ...

def version(distribution_name: str) -> str:
  """
  Get the version string for the named package.
  """
  ...

def files(distribution_name: str) -> list[PackagePath] | None:
  """
  Return a list of files for the named package.
  """
  ...

def requires(distribution_name: str) -> list[str] | None:
  """
  Return a list of requirements for the named package.
  """
  ...

class PackageMetadata(Protocol):
  """
  A concrete implementation of the PackageMetadata protocol .
  """

  json: dict[str, str | list[str]]
  """
  Read `value.json` on a `PackageMetadata` instance. The annotated type is `dict[str, str | list[str]]`.
  """

  def get_all(self, name: str, failobj: None=None) -> list[Any] | None:
    """
    Call `obj.get_all(name, failobj)` on a `PackageMetadata` instance. Check for `None` before using the result.
    """
    ...

  def get_all(self, name: str, failobj: _T) -> list[Any] | _T:
    """
    Call `obj.get_all(name, failobj)` on a `PackageMetadata` instance. The annotated result is `list[Any] | _T`.
    """
    ...

  def get(self, name: str, failobj: None=None) -> str | None:
    """
    Call `obj.get(name, failobj)` on a `PackageMetadata` instance. Check for `None` before using the result.
    """
    ...

  def get(self, name: str, failobj: _T) -> _T | str:
    """
    Call `obj.get(name, failobj)` on a `PackageMetadata` instance. The annotated result is `_T | str`.
    """
    ...
