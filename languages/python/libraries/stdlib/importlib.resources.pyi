"""
Read resources contained within a package.
"""

Package: str | ModuleType
"""
Declared as `Package = str | ModuleType`.
"""

Resource: str | os.PathLike[Any]
"""
Declared as `Resource = str | os.PathLike[Any]`.
"""

Resource: str
"""
Declared as `Resource = str`.
"""

def open_binary(package: Package, resource: Resource) -> BinaryIO:
  """
  Open the named resource for binary reading.
  """
  ...

def open_text(package: Package, resource: Resource, encoding: str='utf-8', errors: str='strict') -> TextIO:
  """
  Open the named resource for text reading. By default, the contents are read as strict UTF-8.
  """
  ...

def read_binary(package: Package, resource: Resource) -> bytes:
  """
  Read and return the contents of the named resource as `bytes`.
  """
  ...

def read_text(package: Package, resource: Resource, encoding: str='utf-8', errors: str='strict') -> str:
  """
  Read and return the contents of the named resource as `str`. By default, the contents are read as strict UTF-8.
  """
  ...

def path(package: Package, resource: Resource) -> AbstractContextManager[Path, Literal[False]]:
  """
  Provides the path to the *resource* as an actual file system path.  This function returns a context manager for use in a `with` statement. The context manager provides a `pathlib.Path` object.
  """
  ...

def is_resource(package: Package, name: str) -> bool:
  """
  Return `True` if the named resource exists, otherwise `False`. This function does not consider directories to be resources.
  """
  ...

def contents(package: Package) -> Iterator[str]:
  """
  Return an iterable over the named items within the package or path. The iterable returns names of resources (e.g. files) and non-resources (e.g. directories) as `str`. The iterable does not recurse into subdirectories.
  """
  ...

def as_file(path: Traversable) -> AbstractContextManager[Path, Literal[False]]:
  """
  Given a `importlib.resources.abc.Traversable` object representing a file or directory, typically from `importlib.resources.files`, return a context manager for use in a `with` statement. The context manager provides a `pathlib.Path` object.
  """
  ...

def files(package: Package) -> Traversable:
  """
  Returns a `importlib.resources.abc.Traversable` object representing the resource container (think directory) and its resources (think files). A Traversable may contain other containers (think subdirectories).
  """
  ...

Anchor: Package
"""
Declared as `Anchor = Package`.
"""

class ResourceReader:
  """
  Use `importlib.resources.ResourceReader` in annotations or in `isinstance(value, importlib.resources.ResourceReader)` for runtime classes.
  """

  def open_resource(self, resource: str) -> IO[bytes]:
    """
    Call `obj.open_resource(resource)` on a `ResourceReader` instance. The annotated result is `IO[bytes]`.
    """
    ...

  def resource_path(self, resource: str) -> str:
    """
    Call `obj.resource_path(resource)` on a `ResourceReader` instance. The annotated result is `str`.
    """
    ...

  def is_resource(self, path: str) -> bool:
    """
    Call `obj.is_resource(path)` on a `ResourceReader` instance. The annotated result is `bool`.
    """
    ...

  def contents(self) -> Iterator[str]:
    """
    Call `obj.contents()` on a `ResourceReader` instance. The annotated result is `Iterator[str]`.
    """
    ...
