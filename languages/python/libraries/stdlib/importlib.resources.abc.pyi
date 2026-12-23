"""
-------------------------------------------------------------------.
"""

class ResourceReader:
  """
  Abstract base class for loaders to provide resource reading support.
  """

  def open_resource(self, resource: str) -> IO[bytes]:
    """
    Return an opened, file-like object for binary reading.
    """
    ...

  def resource_path(self, resource: str) -> str:
    """
    Return the file system path to the specified resource.
    """
    ...

  def is_resource(self, path: str) -> bool:
    """
    Return True if the named 'path' is a resource.
    """
    ...

  def contents(self) -> Iterator[str]:
    """
    Return an iterable of entries in `package`.
    """
    ...

class Traversable(Protocol):
  """
  An object with a subset of pathlib.Path methods suitable for traversing directories and opening files.
  """

  def is_dir(self) -> bool:
    """
    Return True if self is a directory
    """
    ...

  def is_file(self) -> bool:
    """
    Return True if self is a file
    """
    ...

  def iterdir(self) -> Iterator[Traversable]:
    """
    Yield Traversable objects in self
    """
    ...

  def joinpath(self, *descendants: StrPath) -> Traversable:
    """
    Return Traversable resolved with any descendants applied.
    """
    ...

  def open(self, mode: Literal['r']='r', *, encoding: str | None=None, errors: str | None=None) -> IO[str]:
    """
    mode may be 'r' or 'rb' to open as text or binary. Return a handle suitable for reading (same as pathlib.Path.open).
    """
    ...

  def open(self, mode: Literal['rb']) -> IO[bytes]:
    """
    mode may be 'r' or 'rb' to open as text or binary. Return a handle suitable for reading (same as pathlib.Path.open).
    """
    ...

  name: str
  """
  Abstract. The base name of this object without any parent references.
  """

  def read_bytes(self) -> bytes:
    """
    Read contents of self as bytes
    """
    ...

  def read_text(self, encoding: str | None=None, errors: str | None=None) -> str:
    """
    Read contents of self as text
    """
    ...

  def read_text(self, encoding: str | None=None) -> str:
    """
    Read contents of self as text
    """
    ...

class TraversableResources(ResourceReader):
  """
  The required interface for providing traversable resources.
  """

  def files(self) -> Traversable:
    """
    Return a Traversable object for the loaded package.
    """
    ...

  def open_resource(self, resource: str) -> BufferedReader:
    """
    Return an opened, file-like object for binary reading.
    """
    ...

  def resource_path(self, resource: Any) -> str:
    """
    Return the file system path to the specified resource.
    """
    ...

  def is_resource(self, path: str) -> bool:
    """
    Return True if the named 'path' is a resource.
    """
    ...

  def contents(self) -> Iterator[str]:
    """
    Return an iterable of entries in `package`.
    """
    ...
