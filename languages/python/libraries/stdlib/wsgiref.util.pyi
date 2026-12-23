"""
Miscellaneous WSGI-related Utilities
"""

class FileWrapper:
  """
  Wrapper to convert file-like objects to iterables
  """

  filelike: IO[bytes]
  """
  Read `value.filelike` on a `FileWrapper` instance. The annotated type is `IO[bytes]`.
  """

  blksize: int
  """
  Read `value.blksize` on a `FileWrapper` instance. The annotated type is `int`.
  """

  close: Callable[[], None]
  """
  Read `value.close` on a `FileWrapper` instance. Handle `None` before using the value.
  """

def guess_scheme(environ: WSGIEnvironment) -> str:
  """
  Return a guess for whether 'wsgi.url_scheme' should be 'http' or 'https'
  """
  ...

def application_uri(environ: WSGIEnvironment) -> str:
  """
  Return the application's base URI (no PATH_INFO or QUERY_STRING)
  """
  ...

def request_uri(environ: WSGIEnvironment, include_query: bool=True) -> str:
  """
  Return the full request URI, optionally including the query string
  """
  ...

def shift_path_info(environ: WSGIEnvironment) -> str | None:
  """
  Shift a name from PATH_INFO to SCRIPT_NAME, returning it
  """
  ...

def setup_testing_defaults(environ: WSGIEnvironment) -> None:
  """
  Update 'environ' with trivial defaults for testing purposes
  """
  ...

def is_hop_by_hop(header_name: str) -> bool:
  """
  Return true if 'header_name' is an HTTP/1.1 "Hop-by-Hop" header
  """
  ...
