"""
Interface adapters for low-level readers.
"""

class SimpleReader:
  """
  The minimum, low-level interface required from a resource provider.
  """

  package: str
  """
  The name of the package for which this reader loads resources.
  """

  def children(self) -> list[SimpleReader]:
    """
    Obtain an iterable of SimpleReader for available child containers (e.g. directories).
    """
    ...

  def resources(self) -> list[str]:
    """
    Obtain available named resources for this virtual package.
    """
    ...

  def open_binary(self, resource: str) -> BinaryIO:
    """
    Obtain a File-like for a named resource.
    """
    ...

  name: str
  """
  Returns `self.package.split('.')[-1]`.
  """

class ResourceHandle(Traversable):
  """
  Handle to a named resource in a ResourceReader.
  """

  parent: ResourceContainer
  """
  Read `value.parent` on a `ResourceHandle` instance. The annotated type is `ResourceContainer`.
  """

  def is_file(self) -> Literal[True]:
    """
    Return True if self is a file
    """
    ...

  def is_dir(self) -> Literal[False]:
    """
    Return True if self is a directory
    """
    ...

  def open(self, mode: Literal['r']='r', encoding: str | None=None, errors: str | None=None, newline: str | None=None, line_buffering: bool=False, write_through: bool=False) -> TextIOWrapper:
    """
    mode may be 'r' or 'rb' to open as text or binary. Return a handle suitable for reading (same as pathlib.Path.open).
    """
    ...

  def open(self, mode: Literal['rb']) -> BinaryIO:
    """
    mode may be 'r' or 'rb' to open as text or binary. Return a handle suitable for reading (same as pathlib.Path.open).
    """
    ...

  def open(self, mode: str) -> IO[Any]:
    """
    mode may be 'r' or 'rb' to open as text or binary. Return a handle suitable for reading (same as pathlib.Path.open).
    """
    ...

  def joinpath(self, name: Never) -> NoReturn:
    """
    Return Traversable resolved with any descendants applied.
    """
    ...

class ResourceContainer(Traversable):
  """
  Traversable container for a package's resources via its reader.
  """

  reader: SimpleReader
  """
  Read `value.reader` on a `ResourceContainer` instance. The annotated type is `SimpleReader`.
  """

  def is_dir(self) -> Literal[True]:
    """
    Return True if self is a directory
    """
    ...

  def is_file(self) -> Literal[False]:
    """
    Return True if self is a file
    """
    ...

  def iterdir(self) -> Iterator[ResourceHandle | ResourceContainer]:
    """
    Yield Traversable objects in self
    """
    ...

  def open(self, *args: Never, **kwargs: Never) -> NoReturn:
    """
    mode may be 'r' or 'rb' to open as text or binary. Return a handle suitable for reading (same as pathlib.Path.open).
    """
    ...

  def joinpath(self, *descendants: StrPath) -> Traversable:
    """
    Return Traversable resolved with any descendants applied.
    """
    ...

class TraversableReader(TraversableResources, SimpleReader):
  """
  A TraversableResources based on SimpleReader. Resource providers may derive from this class to provide the TraversableResources interface by supplying the SimpleReader interface.
  """

  def files(self) -> ResourceContainer:
    """
    Return a Traversable object for the loaded package.
    """
    ...
