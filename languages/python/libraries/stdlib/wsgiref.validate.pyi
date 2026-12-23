"""
Middleware to check for obedience to the WSGI specification.
"""

class WSGIWarning(Warning):
  """
  Raised in response to WSGI-spec-related warnings
  """

def validator(application: WSGIApplication) -> WSGIApplication:
  """
  When applied between a WSGI server and a WSGI application, this middleware will check for WSGI compliance on a number of levels. This middleware does not modify the request or response in any way, but will raise an AssertionError if anything seems off (except for a failure to close the application iterator, which will be printed to stderr -- there's no way to raise an exception at that point).
  """
  ...

class InputWrapper:
  """
  Represents input wrapper in `wsgiref.validate`. Use `read`, `readline`, `readlines` and `close` to work with an instance.
  """

  input: InputStream
  """
  Read `value.input` on a `InputWrapper` instance. The annotated type is `InputStream`.
  """

  def read(self, size: int) -> bytes:
    """
    Read data from the input configured on `InputWrapper`.
    """
    ...

  def readline(self, size: int=...) -> bytes:
    """
    Read up to the next line boundary or the supplied size limit.
    """
    ...

  def readlines(self, hint: int=...) -> bytes:
    """
    Read lines into a list, optionally stopping after the requested size hint is reached.
    """
    ...

  def close(self) -> NoReturn:
    """
    Delegates to `assert_(0, 'input.close() must not be called')`.
    """
    ...

class ErrorWrapper:
  """
  Represents error wrapper in `wsgiref.validate`. Use `write`, `flush`, `writelines` and `close` to work with an instance.
  """

  errors: ErrorStream
  """
  Read `value.errors` on a `ErrorWrapper` instance. The annotated type is `ErrorStream`.
  """

  def write(self, s: str) -> None:
    """
    Send data to the output configured on `ErrorWrapper`.
    """
    ...

  def flush(self) -> None:
    """
    Delegates to `self.errors.flush()`.
    """
    ...

  def writelines(self, seq: Iterable[str]) -> None:
    """
    Send each item from the iterable to the stream. Include any required line separators in the items.
    """
    ...

  def close(self) -> NoReturn:
    """
    Delegates to `assert_(0, 'errors.close() must not be called')`.
    """
    ...

class WriteWrapper:
  """
  Represents write wrapper in `wsgiref.validate`. Refer to it as `wsgiref.validate.WriteWrapper` in annotations and type checks.
  """

  writer: _WriterCallback
  """
  Read `value.writer` on a `WriteWrapper` instance. The annotated type is `_WriterCallback`.
  """

class PartialIteratorWrapper:
  """
  Represents partial iterator wrapper in `wsgiref.validate`. Refer to it as `wsgiref.validate.PartialIteratorWrapper` in annotations and type checks.
  """

  iterator: Iterator[bytes]
  """
  Read `value.iterator` on a `PartialIteratorWrapper` instance. The annotated type is `Iterator[bytes]`.
  """

class IteratorWrapper:
  """
  Represents iterator wrapper in `wsgiref.validate`. Use `close` to work with an instance.
  """

  original_iterator: Iterator[bytes]
  """
  Read `value.original_iterator` on a `IteratorWrapper` instance. The annotated type is `Iterator[bytes]`.
  """

  iterator: Iterator[bytes]
  """
  Read `value.iterator` on a `IteratorWrapper` instance. The annotated type is `Iterator[bytes]`.
  """

  closed: bool
  """
  Read `value.closed` on a `IteratorWrapper` instance. The annotated type is `bool`.
  """

  check_start_response: bool | None
  """
  Read `value.check_start_response` on a `IteratorWrapper` instance. Handle `None` before using the value.
  """

  def close(self) -> None:
    """
    Finish using `IteratorWrapper` and release the resources associated with this instance.
    """
    ...
