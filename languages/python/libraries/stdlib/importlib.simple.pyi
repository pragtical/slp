"""
Import `importlib.simple` to access `ResourceContainer`, `ResourceHandle`, `SimpleReader`, `TraversableReader`.
"""

class ResourceContainer(Traversable):
  """
  Use `importlib.simple.ResourceContainer` in annotations or in `isinstance(value, importlib.simple.ResourceContainer)` for runtime classes. Base types: `Traversable`.
  """

  reader: SimpleReader
  """
  Read `value.reader` on a `ResourceContainer` instance. The annotated type is `SimpleReader`.
  """

  def is_dir(self) -> Literal[True]:
    """
    Call `obj.is_dir()` on a `ResourceContainer` instance. The annotated result is `Literal[True]`.
    """
    ...

  def is_file(self) -> Literal[False]:
    """
    Call `obj.is_file()` on a `ResourceContainer` instance. The annotated result is `Literal[False]`.
    """
    ...

  def iterdir(self) -> Iterator[ResourceHandle | ResourceContainer]:
    """
    Call `obj.iterdir()` on a `ResourceContainer` instance. The annotated result is `Iterator[ResourceHandle | ResourceContainer]`.
    """
    ...

  def open(self, *args: Never, **kwargs: Never) -> NoReturn:
    """
    Call `obj.open()` on a `ResourceContainer` instance. The annotated result is `NoReturn`.
    """
    ...

  def joinpath(self, *descendants: StrPath) -> Traversable:
    """
    Call `obj.joinpath()` on a `ResourceContainer` instance. The annotated result is `Traversable`.
    """
    ...

class ResourceHandle(Traversable):
  """
  Use `importlib.simple.ResourceHandle` in annotations or in `isinstance(value, importlib.simple.ResourceHandle)` for runtime classes. Base types: `Traversable`.
  """

  parent: ResourceContainer
  """
  Read `value.parent` on a `ResourceHandle` instance. The annotated type is `ResourceContainer`.
  """

  def is_file(self) -> Literal[True]:
    """
    Call `obj.is_file()` on a `ResourceHandle` instance. The annotated result is `Literal[True]`.
    """
    ...

  def is_dir(self) -> Literal[False]:
    """
    Call `obj.is_dir()` on a `ResourceHandle` instance. The annotated result is `Literal[False]`.
    """
    ...

  def open(self, mode: Literal['r']='r', encoding: str | None=None, errors: str | None=None, newline: str | None=None, line_buffering: bool=False, write_through: bool=False) -> TextIOWrapper:
    """
    Call `obj.open(mode, encoding, errors, newline, line_buffering, write_through)` on a `ResourceHandle` instance. The annotated result is `TextIOWrapper`.
    """
    ...

  def open(self, mode: Literal['rb']) -> BinaryIO:
    """
    Call `obj.open(mode)` on a `ResourceHandle` instance. The annotated result is `BinaryIO`.
    """
    ...

  def open(self, mode: str) -> IO[Any]:
    """
    Call `obj.open(mode)` on a `ResourceHandle` instance. The annotated result is `IO[Any]`.
    """
    ...

  def joinpath(self, name: Never) -> NoReturn:
    """
    Call `obj.joinpath(name)` on a `ResourceHandle` instance. The annotated result is `NoReturn`.
    """
    ...

class SimpleReader:
  """
  Use `importlib.simple.SimpleReader` in annotations or in `isinstance(value, importlib.simple.SimpleReader)` for runtime classes.
  """

  package: str
  """
  Read `value.package` on a `SimpleReader` instance. The annotated type is `str`.
  """

  def children(self) -> list[SimpleReader]:
    """
    Call `obj.children()` on a `SimpleReader` instance. The annotated result is `list[SimpleReader]`.
    """
    ...

  def resources(self) -> list[str]:
    """
    Call `obj.resources()` on a `SimpleReader` instance. The annotated result is `list[str]`.
    """
    ...

  def open_binary(self, resource: str) -> BinaryIO:
    """
    Call `obj.open_binary(resource)` on a `SimpleReader` instance. The annotated result is `BinaryIO`.
    """
    ...

  name: str
  """
  Read `value.name` on a `SimpleReader` instance. The annotated type is `str`.
  """

class TraversableReader(TraversableResources, SimpleReader):
  """
  Use `importlib.simple.TraversableReader` in annotations or in `isinstance(value, importlib.simple.TraversableReader)` for runtime classes. Base types: `TraversableResources, SimpleReader`.
  """

  def files(self) -> ResourceContainer:
    """
    Call `obj.files()` on a `TraversableReader` instance. The annotated result is `ResourceContainer`.
    """
    ...
