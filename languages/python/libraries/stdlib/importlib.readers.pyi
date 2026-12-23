"""
Compatibility shim for .resources.readers as found on Python 3.10.
"""

def remove_duplicates(items: Iterable[_T]) -> Iterator[_T]:
  """
  Remove duplicates from `readers`.
  """
  ...

class FileReader:
  """
  The required interface for providing traversable resources.
  """

  path: pathlib.Path
  """
  Read `value.path` on a `FileReader` instance. The annotated type is `pathlib.Path`.
  """

  def resource_path(self, resource: StrPath) -> str:
    """
    Return the file system path to prevent `resources.path()` from creating a temporary copy.
    """
    ...

  def files(self) -> pathlib.Path:
    """
    Return a Traversable object for the loaded package.
    """
    ...

class ZipReader:
  """
  The required interface for providing traversable resources.
  """

  prefix: str
  """
  Read `value.prefix` on a `ZipReader` instance. The annotated type is `str`.
  """

  archive: str
  """
  Read `value.archive` on a `ZipReader` instance. The annotated type is `str`.
  """

  def open_resource(self, resource: str) -> BufferedReader:
    """
    Return an opened, file-like object for binary reading.
    """
    ...

  def is_resource(self, path: StrPath) -> bool:
    """
    Workaround for `zipfile.Path.is_file` returning true for non-existent paths.
    """
    ...

  def files(self) -> zipfile.Path:
    """
    Return a Traversable object for the loaded package.
    """
    ...

class MultiplexedPath:
  """
  Given a series of Traversable objects, implement a merged version of the interface across all objects. Useful for namespace packages which may be multihomed at a single name.
  """

  def iterdir(self) -> Iterator[abc.Traversable]:
    """
    Yield Traversable objects in self
    """
    ...

  def read_bytes(self) -> NoReturn:
    """
    Read contents of self as bytes
    """
    ...

  def read_text(self, *args: Never, **kwargs: Never) -> NoReturn:
    """
    Read contents of self as text
    """
    ...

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

  def joinpath(self, *descendants: StrPath) -> abc.Traversable:
    """
    Return Traversable resolved with any descendants applied.
    """
    ...

  def joinpath(self, child: StrPath) -> abc.Traversable:
    """
    Return Traversable resolved with any descendants applied.
    """
    ...

  def joinpath(self, child: str) -> abc.Traversable:
    """
    Return Traversable resolved with any descendants applied.
    """
    ...

  def open(self, *args: Never, **kwargs: Never) -> NoReturn:
    """
    mode may be 'r' or 'rb' to open as text or binary. Return a handle suitable for reading (same as pathlib.Path.open).
    """
    ...

  name: str
  """
  The base name of this object without any parent references.
  """

class NamespaceReader:
  """
  The required interface for providing traversable resources.
  """

  path: MultiplexedPath
  """
  Read `value.path` on a `NamespaceReader` instance. The annotated type is `MultiplexedPath`.
  """

  def resource_path(self, resource: str) -> str:
    """
    Return the file system path to prevent `resources.path()` from creating a temporary copy.
    """
    ...

  def files(self) -> MultiplexedPath:
    """
    Return a Traversable object for the loaded package.
    """
    ...
