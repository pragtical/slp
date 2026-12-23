"""
Removed in Python 3.13. Support module for CGI (Common Gateway Interface) scripts.
"""

def parse(fp: IO[Any] | None=None, environ: SupportsItemAccess[str, str]=os.environ, keep_blank_values: bool=..., strict_parsing: bool=..., separator: str='&') -> dict[str, list[str]]:
  """
  Parse a query in the environment or from a file (default stdin)
  """
  ...

def parse_multipart(fp: IO[Any], pdict: SupportsGetItem[str, bytes], encoding: str='utf-8', errors: str='replace', separator: str='&') -> dict[str, list[Any]]:
  """
  Parse multipart input.
  """
  ...

def parse_header(line: str) -> tuple[str, dict[str, str]]:
  """
  Parse a Content-type like header.
  """
  ...

def test(environ: _Environ=os.environ) -> None:
  """
  Robust test CGI script, usable as main program.
  """
  ...

def print_environ(environ: _Environ=os.environ) -> None:
  """
  Dump the shell environment as HTML.
  """
  ...

def print_form(form: dict[str, Any]) -> None:
  """
  Dump the contents of a form as HTML.
  """
  ...

def print_directory() -> None:
  """
  Dump the current directory as HTML.
  """
  ...

def print_environ_usage() -> None:
  """
  Dump a list of environment variables used by CGI as HTML.
  """
  ...

class MiniFieldStorage:
  """
  Like FieldStorage, for use when no file uploads are possible.
  """

  filename: Any
  """
  Read `value.filename` on a `MiniFieldStorage` instance. The annotated type is `Any`.
  """

  list: Any
  """
  Read `value.list` on a `MiniFieldStorage` instance. The annotated type is `Any`.
  """

  type: Any
  """
  Read `value.type` on a `MiniFieldStorage` instance. The annotated type is `Any`.
  """

  file: IO[bytes] | None
  """
  Read `value.file` on a `MiniFieldStorage` instance. Handle `None` before using the value.
  """

  type_options: dict[Any, Any]
  """
  Read `value.type_options` on a `MiniFieldStorage` instance. The annotated type is `dict[Any, Any]`.
  """

  disposition: Any
  """
  Read `value.disposition` on a `MiniFieldStorage` instance. The annotated type is `Any`.
  """

  disposition_options: dict[Any, Any]
  """
  Read `value.disposition_options` on a `MiniFieldStorage` instance. The annotated type is `dict[Any, Any]`.
  """

  headers: dict[Any, Any]
  """
  Read `value.headers` on a `MiniFieldStorage` instance. The annotated type is `dict[Any, Any]`.
  """

  name: Any
  """
  Read `value.name` on a `MiniFieldStorage` instance. The annotated type is `Any`.
  """

  value: Any
  """
  Read `value.value` on a `MiniFieldStorage` instance. The annotated type is `Any`.
  """

class FieldStorage:
  """
  Store a sequence of fields, reading multipart/form-data.
  """

  FieldStorageClass: _type | None
  """
  Read `value.FieldStorageClass` on a `FieldStorage` instance. Handle `None` before using the value.
  """

  keep_blank_values: int
  """
  Read `value.keep_blank_values` on a `FieldStorage` instance. The annotated type is `int`.
  """

  strict_parsing: int
  """
  Read `value.strict_parsing` on a `FieldStorage` instance. The annotated type is `int`.
  """

  qs_on_post: str | None
  """
  Read `value.qs_on_post` on a `FieldStorage` instance. Handle `None` before using the value.
  """

  headers: Mapping[str, str] | Message
  """
  Read `value.headers` on a `FieldStorage` instance. The annotated type is `Mapping[str, str] | Message`.
  """

  fp: IO[bytes]
  """
  Read `value.fp` on a `FieldStorage` instance. The annotated type is `IO[bytes]`.
  """

  encoding: str
  """
  Read `value.encoding` on a `FieldStorage` instance. The annotated type is `str`.
  """

  errors: str
  """
  Read `value.errors` on a `FieldStorage` instance. The annotated type is `str`.
  """

  outerboundary: bytes
  """
  Read `value.outerboundary` on a `FieldStorage` instance. The annotated type is `bytes`.
  """

  bytes_read: int
  """
  Read `value.bytes_read` on a `FieldStorage` instance. The annotated type is `int`.
  """

  limit: int | None
  """
  Read `value.limit` on a `FieldStorage` instance. Handle `None` before using the value.
  """

  disposition: str
  """
  Read `value.disposition` on a `FieldStorage` instance. The annotated type is `str`.
  """

  disposition_options: dict[str, str]
  """
  Read `value.disposition_options` on a `FieldStorage` instance. The annotated type is `dict[str, str]`.
  """

  filename: str | None
  """
  Read `value.filename` on a `FieldStorage` instance. Handle `None` before using the value.
  """

  file: IO[bytes] | None
  """
  Read `value.file` on a `FieldStorage` instance. Handle `None` before using the value.
  """

  type: str
  """
  Read `value.type` on a `FieldStorage` instance. The annotated type is `str`.
  """

  type_options: dict[str, str]
  """
  Read `value.type_options` on a `FieldStorage` instance. The annotated type is `dict[str, str]`.
  """

  innerboundary: bytes
  """
  Read `value.innerboundary` on a `FieldStorage` instance. The annotated type is `bytes`.
  """

  length: int
  """
  Read `value.length` on a `FieldStorage` instance. The annotated type is `int`.
  """

  done: int
  """
  Read `value.done` on a `FieldStorage` instance. The annotated type is `int`.
  """

  list: _list[Any] | None
  """
  Read `value.list` on a `FieldStorage` instance. Handle `None` before using the value.
  """

  value: None | bytes | _list[Any]
  """
  Read `value.value` on a `FieldStorage` instance. Handle `None` before using the value.
  """

  def getvalue(self, key: str, default: Any=None) -> Any:
    """
    Dictionary style get() method, including 'value' lookup.
    """
    ...

  def getfirst(self, key: str, default: Any=None) -> Any:
    """
    Return the first value received.
    """
    ...

  def getlist(self, key: str) -> _list[Any]:
    """
    Return list of received values.
    """
    ...

  def keys(self) -> _list[str]:
    """
    Dictionary style keys() method.
    """
    ...

  def make_file(self) -> IO[Any]:
    """
    Overridable: return a readable & writable file.
    """
    ...

def print_exception(type: type[BaseException] | None=None, value: BaseException | None=None, tb: TracebackType | None=None, limit: int | None=None) -> None:
  """
  Display exception for `cgi`.
  """
  ...

def print_arguments() -> None:
  """
  Display arguments for `cgi`.
  """
  ...
