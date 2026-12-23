"""
Exception classes raised by urllib.
"""

class URLError(OSError):
  """
  The handlers raise this exception (or derived exceptions) when they run into a problem.  It is a subclass of `OSError`.
  """

  reason: str | BaseException
  """
  The reason for this error.  It can be a message string or another exception instance.
  """

  filename: str
  """
  Read `value.filename` on a `URLError` instance. The annotated type is `str`.
  """

class HTTPError(URLError, addinfourl):
  """
  Raised when HTTP error occurs, but also acts like non-error return
  """

  headers: Message
  """
  The HTTP response headers for the HTTP request that caused the
  """

  def headers(self, headers: Message) -> None:
    """
    The HTTP response headers for the HTTP request that caused the
    """
    ...

  reason: str
  """
  This is usually a string explaining the reason for this error. An alias for *msg* attribute.
  """

  code: int
  """
  An HTTP status code as defined in `2616`.  This numeric value corresponds to a value found in the dictionary of codes as found in
  """

  msg: str
  """
  Read `value.msg` on a `HTTPError` instance. The annotated type is `str`.
  """

  hdrs: Message
  """
  Read `value.hdrs` on a `HTTPError` instance. The annotated type is `Message`.
  """

  fp: IO[bytes]
  """
  A file-like object where the HTTP error body can be read from.
  """

class ContentTooShortError(URLError):
  """
  Exception raised when downloaded size does not match content-length.
  """

  content: tuple[str, Message]
  """
  The downloaded (and supposedly truncated) data.
  """
