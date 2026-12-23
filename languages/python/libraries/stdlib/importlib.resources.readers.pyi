"""
Import `importlib.resources.readers` for readers support. Its public interface includes `remove_duplicates`.
"""

def remove_duplicates(items: Iterable[_T]) -> Iterator[_T]:
  """
  Returns `iter(collections.OrderedDict.fromkeys(items))`.
  """
  ...

class FileReader:
  """
  Use `importlib.resources.readers.FileReader` in annotations or in `isinstance(value, importlib.resources.readers.FileReader)` for runtime classes.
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
    Call `obj.files()` on a `FileReader` instance. The annotated result is `pathlib.Path`.
    """
    ...

class ZipReader:
  """
  Use `importlib.resources.readers.ZipReader` in annotations or in `isinstance(value, importlib.resources.readers.ZipReader)` for runtime classes.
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
    Call `obj.open_resource(resource)` on a `ZipReader` instance. The annotated result is `BufferedReader`.
    """
    ...

  def is_resource(self, path: StrPath) -> bool:
    """
    Workaround for `zipfile.Path.is_file` returning true for non-existent paths.
    """
    ...

  def files(self) -> zipfile.Path:
    """
    Call `obj.files()` on a `ZipReader` instance. The annotated result is `zipfile.Path`.
    """
    ...

class MultiplexedPath:
  """
  Given a series of Traversable objects, implement a merged version of the interface across all objects. Useful for namespace packages which may be multihomed at a single name.
  """

  def iterdir(self) -> Iterator[abc.Traversable]:
    """
    Call `obj.iterdir()` on a `MultiplexedPath` instance. The annotated result is `Iterator[abc.Traversable]`.
    """
    ...

  def read_bytes(self) -> NoReturn:
    """
    Call `obj.read_bytes()` on a `MultiplexedPath` instance. The annotated result is `NoReturn`.
    """
    ...

  def read_text(self, *args: Never, **kwargs: Never) -> NoReturn:
    """
    Call `obj.read_text()` on a `MultiplexedPath` instance. The annotated result is `NoReturn`.
    """
    ...

  def is_dir(self) -> Literal[True]:
    """
    Call `obj.is_dir()` on a `MultiplexedPath` instance. The annotated result is `Literal[True]`.
    """
    ...

  def is_file(self) -> Literal[False]:
    """
    Call `obj.is_file()` on a `MultiplexedPath` instance. The annotated result is `Literal[False]`.
    """
    ...

  def joinpath(self, *descendants: StrPath) -> abc.Traversable:
    """
    Call `obj.joinpath()` on a `MultiplexedPath` instance. The annotated result is `abc.Traversable`.
    """
    ...

  def joinpath(self, child: StrPath) -> abc.Traversable:
    """
    Call `obj.joinpath(child)` on a `MultiplexedPath` instance. The annotated result is `abc.Traversable`.
    """
    ...

  def joinpath(self, child: str) -> abc.Traversable:
    """
    Call `obj.joinpath(child)` on a `MultiplexedPath` instance. The annotated result is `abc.Traversable`.
    """
    ...

  def open(self, *args: Never, **kwargs: Never) -> NoReturn:
    """
    Call `obj.open()` on a `MultiplexedPath` instance. The annotated result is `NoReturn`.
    """
    ...

  name: str
  """
  Read `value.name` on a `MultiplexedPath` instance. The annotated type is `str`.
  """

class NamespaceReader:
  """
  Use `importlib.resources.readers.NamespaceReader` in annotations or in `isinstance(value, importlib.resources.readers.NamespaceReader)` for runtime classes.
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
    Call `obj.files()` on a `NamespaceReader` instance. The annotated result is `MultiplexedPath`.
    """
    ...
