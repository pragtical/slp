"""
Base classes for server/gateway implementations
"""

def format_date_time(timestamp: float | None) -> str:
  """
  Format date time for `handlers`.
  """
  ...

def read_environ() -> dict[str, str]:
  """
  Read environment, fixing HTTP variables
  """
  ...

class BaseHandler:
  """
  Manage the invocation of a WSGI application
  """

  wsgi_version: tuple[int, int]
  """
  Read `value.wsgi_version` on a `BaseHandler` instance. The annotated type is `tuple[int, int]`.
  """

  wsgi_multithread: bool
  """
  The value to be used for the `wsgi.multithread` environment variable.  It defaults to true in `BaseHandler`, but may have a different default (or be set by the constructor) in the other subclasses.
  """

  wsgi_multiprocess: bool
  """
  The value to be used for the `wsgi.multiprocess` environment variable.  It defaults to true in `BaseHandler`, but may have a different default (or be set by the constructor) in the other subclasses.
  """

  wsgi_run_once: bool
  """
  The value to be used for the `wsgi.run_once` environment variable.  It defaults to false in `BaseHandler`, but `CGIHandler` sets it to true by default.
  """

  origin_server: bool
  """
  This attribute should be set to a true value if the handler's `_write` and
  """

  http_version: str
  """
  If `origin_server` is true, this string attribute is used to set the HTTP version of the response set to the client.  It defaults to `"1.0"`.
  """

  server_software: str | None
  """
  If the `origin_server` attribute is set, this attribute's value is used to set the default `SERVER_SOFTWARE` WSGI environment variable, and also to set a default `Server:` header in HTTP responses.  It is ignored for handlers (such as `BaseCGIHandler` and `CGIHandler`) that are not HTTP origin servers.
  """

  os_environ: MutableMapping[str, str]
  """
  The default environment variables to be included in every request's WSGI environment.  By default, this is a copy of `os.environ` at the time that
  """

  wsgi_file_wrapper: type[FileWrapper] | None
  """
  A `wsgi.file_wrapper` factory, compatible with
  """

  headers_class: type[Headers]
  """
  Read `value.headers_class` on a `BaseHandler` instance. The annotated type is `type[Headers]`.
  """

  traceback_limit: int | None
  """
  The maximum number of frames to include in tracebacks output by the default
  """

  error_status: str
  """
  The HTTP status used for error responses.  This should be a status string as defined in `3333`; it defaults to a 500 code and message.
  """

  error_headers: list[tuple[str, str]]
  """
  The HTTP headers used for error responses.  This should be a list of WSGI response headers (`(name, value)` tuples), as described in `3333`.  The default list just sets the content type to `text/plain`.
  """

  error_body: bytes
  """
  The error response body.  This should be an HTTP response body bytestring. It defaults to the plain text, "A server error occurred.  Please contact the administrator."
  """

  def run(self, application: WSGIApplication) -> None:
    """
    Invoke the application
    """
    ...

  def setup_environ(self) -> None:
    """
    Set up the environment for one request
    """
    ...

  def finish_response(self) -> None:
    """
    Send any iterable data, then close self and the iterable
    """
    ...

  def get_scheme(self) -> str:
    """
    Return the URL scheme being used
    """
    ...

  def set_content_length(self) -> None:
    """
    Compute Content-Length or switch to chunked encoding if possible
    """
    ...

  def cleanup_headers(self) -> None:
    """
    Make any necessary header changes or defaults
    """
    ...

  def start_response(self, status: str, headers: list[tuple[str, str]], exc_info: OptExcInfo | None=None) -> Callable[[bytes], None]:
    """
    'start_response()' callable as specified by PEP 3333
    """
    ...

  def send_preamble(self) -> None:
    """
    Transmit version/status/date/server, via self._write()
    """
    ...

  def write(self, data: bytes) -> None:
    """
    'write()' callable as specified by PEP 3333
    """
    ...

  def sendfile(self) -> bool:
    """
    Platform-specific file transmission
    """
    ...

  def finish_content(self) -> None:
    """
    Ensure headers and content have both been sent
    """
    ...

  def close(self) -> None:
    """
    Close the iterable (if needed) and reset all instance vars
    """
    ...

  def send_headers(self) -> None:
    """
    Transmit headers to the client, via self._write()
    """
    ...

  def result_is_file(self) -> bool:
    """
    True if 'self.result' is an instance of 'self.wsgi_file_wrapper'
    """
    ...

  def client_is_modern(self) -> bool:
    """
    True if client can accept status and headers
    """
    ...

  def log_exception(self, exc_info: OptExcInfo) -> None:
    """
    Log the 'exc_info' tuple in the server log
    """
    ...

  def handle_error(self) -> None:
    """
    Log current error, and send error output to client if possible
    """
    ...

  def error_output(self, environ: WSGIEnvironment, start_response: StartResponse) -> list[bytes]:
    """
    WSGI mini-app to create error output
    """
    ...

  def get_stdin(self) -> InputStream:
    """
    Override in subclass to return suitable 'wsgi.input'
    """
    ...

  def get_stderr(self) -> ErrorStream:
    """
    Override in subclass to return suitable 'wsgi.errors'
    """
    ...

  def add_cgi_vars(self) -> None:
    """
    Override in subclass to insert CGI variables in 'self.environ'
    """
    ...

class SimpleHandler(BaseHandler):
  """
  Handler that's just initialized with streams, environment, etc.
  """

  stdin: InputStream
  """
  Read `value.stdin` on a `SimpleHandler` instance. The annotated type is `InputStream`.
  """

  stdout: IO[bytes]
  """
  Read `value.stdout` on a `SimpleHandler` instance. The annotated type is `IO[bytes]`.
  """

  stderr: ErrorStream
  """
  Read `value.stderr` on a `SimpleHandler` instance. The annotated type is `ErrorStream`.
  """

  base_env: MutableMapping[str, str]
  """
  Read `value.base_env` on a `SimpleHandler` instance. The annotated type is `MutableMapping[str, str]`.
  """

  def get_stdin(self) -> InputStream:
    """
    Override in subclass to return suitable 'wsgi.input'
    """
    ...

  def get_stderr(self) -> ErrorStream:
    """
    Override in subclass to return suitable 'wsgi.errors'
    """
    ...

  def add_cgi_vars(self) -> None:
    """
    Override in subclass to insert CGI variables in 'self.environ'
    """
    ...

class BaseCGIHandler(SimpleHandler):
  """
  CGI-like systems using input/output/error streams and environ mapping
  """

class CGIHandler(BaseCGIHandler):
  """
  CGI-based invocation via sys.stdin/stdout/stderr and os.environ
  """

class IISCGIHandler(BaseCGIHandler):
  """
  CGI-based invocation with workaround for IIS path bug
  """
