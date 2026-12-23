"""
Response classes used by urllib.
"""

class addbase:
  """
  Base class for addinfo and addclosehook. Is a good idea for garbage collection.
  """

  fp: IO[bytes]
  """
  Read `value.fp` on a `addbase` instance. The annotated type is `IO[bytes]`.
  """

  def write(self, s: ReadableBuffer) -> int:
    """
    Send data to the output configured on `addbase`.
    """
    ...

  def writelines(self, lines: Iterable[ReadableBuffer]) -> None:
    """
    Send each item from the iterable to the stream. Include any required line separators in the items.
    """
    ...

class addclosehook(addbase):
  """
  Class to add a close hook to an open file.
  """

  closehook: Callable[..., object]
  """
  Read `value.closehook` on a `addclosehook` instance. The annotated type is `Callable[..., object]`.
  """

  hookargs: tuple[Any, ...]
  """
  Read `value.hookargs` on a `addclosehook` instance. The annotated type is `tuple[Any, ...]`.
  """

class addinfo(addbase):
  """
  class to add an info() method to an open file.
  """

  headers: Message
  """
  Read `value.headers` on a `addinfo` instance. The annotated type is `Message`.
  """

  def info(self) -> Message:
    """
    Returns `self.headers`.
    """
    ...

class addinfourl(addinfo):
  """
  class to add info() and geturl() methods to an open file.
  """

  url: str
  """
  URL of the resource retrieved, commonly used to determine if a redirect was followed.
  """

  code: int | None
  """
  Read `value.code` on a `addinfourl` instance. Handle `None` before using the value.
  """

  status: int | None
  """
  Returns `self.code`.
  """

  def geturl(self) -> str:
    """
    Returns `self.url`.
    """
    ...

  def info(self) -> Message:
    """
    Info using `addinfourl`. The result is returned as `Message`.
    """
    ...

  def getcode(self) -> int | None:
    """
    Returns `self.code`.
    """
    ...
