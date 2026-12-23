"""
WSGI-related types for static type checking
"""

class StartResponse(Protocol):
  """
  start_response() callable as defined in PEP 3333
  """

WSGIEnvironment: dict[str, Any]
"""
Declared as `WSGIEnvironment = dict[str, Any]`.
"""

WSGIApplication: Callable[[WSGIEnvironment, StartResponse], Iterable[bytes]]
"""
Declared as `WSGIApplication = Callable[[WSGIEnvironment, StartResponse], Iterable[bytes]]`.
"""

class InputStream(Protocol):
  """
  WSGI input stream as defined in PEP 3333
  """

  def read(self, size: int=..., /) -> bytes:
    """
    Read data from the input configured on `InputStream`.
    """
    ...

  def readline(self, size: int=..., /) -> bytes:
    """
    Read up to the next line boundary or the supplied size limit.
    """
    ...

  def readlines(self, hint: int=..., /) -> list[bytes]:
    """
    Read lines into a list, optionally stopping after the requested size hint is reached.
    """
    ...

class ErrorStream(Protocol):
  """
  WSGI error stream as defined in PEP 3333
  """

  def flush(self) -> object:
    """
    Push buffered data to the underlying destination before continuing.
    """
    ...

  def write(self, s: str, /) -> object:
    """
    Send data to the output configured on `ErrorStream`.
    """
    ...

  def writelines(self, seq: list[str], /) -> object:
    """
    Send each item from the iterable to the stream. Include any required line separators in the items.
    """
    ...

class FileWrapper(Protocol):
  """
  WSGI file wrapper as defined in PEP 3333
  """
