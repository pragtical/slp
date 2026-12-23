"""
HTTP server classes.
"""

class HTTPServer:
  """
  Base class for various socket-based server classes.
  """

  server_name: str
  """
  The HTTP server's fully qualified domain name.
  """

  server_port: int
  """
  The HTTP server's port number obtained from *server_address*.
  """

class ThreadingHTTPServer(HTTPServer):
  """
  Mix-in class to handle each request in a new thread.
  """

class HTTPSServer(HTTPServer):
  """
  Base class for various socket-based server classes.
  """

  ssl: _SSLModule
  """
  Read `value.ssl` on a `HTTPSServer` instance. The annotated type is `_SSLModule`.
  """

  certfile: StrOrBytesPath
  """
  Read `value.certfile` on a `HTTPSServer` instance. The annotated type is `StrOrBytesPath`.
  """

  keyfile: StrOrBytesPath | None
  """
  Read `value.keyfile` on a `HTTPSServer` instance. Handle `None` before using the value.
  """

  password: _PasswordType | None
  """
  Read `value.password` on a `HTTPSServer` instance. Handle `None` before using the value.
  """

  alpn_protocols: Iterable[str]
  """
  Read `value.alpn_protocols` on a `HTTPSServer` instance. The annotated type is `Iterable[str]`.
  """

  def server_activate(self) -> None:
    """
    Wrap the socket in SSLSocket.
    """
    ...

class ThreadingHTTPSServer(HTTPSServer):
  """
  Mix-in class to handle each request in a new thread.
  """

class BaseHTTPRequestHandler:
  """
  HTTP request handler base class.
  """

  client_address: tuple[str, int]
  """
  Contains a tuple of the form `(host, port)` referring to the client's address.
  """

  close_connection: bool
  """
  Boolean that should be set before `handle_one_request` returns, indicating if another request may be expected, or if the connection should be shut down.
  """

  requestline: str
  """
  Contains the string representation of the HTTP request line. The terminating CRLF is stripped. This attribute should be set by
  """

  command: str
  """
  Contains the command (request type). For example, `'GET'`.
  """

  path: str
  """
  Contains the request path. If the query component of the URL is present, then `path` includes the query. Using the terminology of `3986`, `path` here includes `hier-part` and the `query`.
  """

  request_version: str
  """
  Contains the version string from the request. For example, `'HTTP/1.0'`.
  """

  headers: email.message.Message
  """
  Holds an instance of the class specified by the `MessageClass` class variable. This instance parses and manages the headers in the HTTP request. The `http.client.parse_headers` function from
  """

  server_version: str
  """
  Specifies the server software version.  You may want to override this. The format is multiple whitespace-separated strings, where each string is of the form name[/version]. For example, `'BaseHTTP/0.2'`.
  """

  sys_version: str
  """
  Contains the Python system version, in a form usable by the
  """

  error_message_format: str
  """
  Specifies a format string that should be used by `send_error` method for building an error response to the client. The string is filled by default with variables from `responses` based on the status code passed to `send_error`.
  """

  error_content_type: str
  """
  Specifies the Content-Type HTTP header of error responses sent to the client.  The default value is `'text/html'`.
  """

  protocol_version: str
  """
  Specifies the HTTP version to which the server is conformant. It is sent in responses to let the client know the server's communication capabilities for future requests. If set to `'HTTP/1.1'`, the server will permit HTTP persistent connections; however, your server *must* then include an accurate `Content-Length` header (using `send_header`) in all of its responses to clients. For backwards compatibility, the setting defaults to `'HTTP/1.0'`.
  """

  MessageClass: type
  """
  Read `value.MessageClass` on a `BaseHTTPRequestHandler` instance. The annotated type is `type`.
  """

  responses: Mapping[int, tuple[str, str]]
  """
  This attribute contains a mapping of error code integers to two-element tuples containing a short and long message. For example, `{code: (shortmessage, longmessage)}`. The *shortmessage* is usually used as the *message* key in an error response, and *longmessage* as the *explain* key.  It is used by
  """

  default_content_type: str
  """
  Read `value.default_content_type` on a `BaseHTTPRequestHandler` instance. The annotated type is `str`.
  """

  default_request_version: str
  """
  Read `value.default_request_version` on a `BaseHTTPRequestHandler` instance. The annotated type is `str`.
  """

  weekdayname: ClassVar[Sequence[str]]
  """
  Class attribute. Access it on the class with `http.server.BaseHTTPRequestHandler.weekdayname`.
  """

  monthname: ClassVar[Sequence[str | None]]
  """
  Read `value.monthname` on a `BaseHTTPRequestHandler` instance. Handle `None` before using the value.
  """

  def handle_one_request(self) -> None:
    """
    Handle a single HTTP request.
    """
    ...

  def handle_expect_100(self) -> bool:
    """
    Decide what to do with an "Expect: 100-continue" header.
    """
    ...

  def send_error(self, code: int, message: str | None=None, explain: str | None=None) -> None:
    """
    Send and log an error reply.
    """
    ...

  def send_response(self, code: int, message: str | None=None) -> None:
    """
    Add the response header to the headers buffer and log the response code.
    """
    ...

  def send_header(self, keyword: str, value: str) -> None:
    """
    Send a MIME header to the headers buffer.
    """
    ...

  def send_response_only(self, code: int, message: str | None=None) -> None:
    """
    Send the response header only.
    """
    ...

  def end_headers(self) -> None:
    """
    Send the blank line ending the MIME headers.
    """
    ...

  def flush_headers(self) -> None:
    """
    Finally send the headers to the output stream and flush the internal headers buffer.
    """
    ...

  def log_request(self, code: int | str='-', size: int | str='-') -> None:
    """
    Log an accepted request.
    """
    ...

  def log_error(self, format: str, *args: Any) -> None:
    """
    Log an error.
    """
    ...

  def log_message(self, format: str, *args: Any) -> None:
    """
    Log an arbitrary message.
    """
    ...

  def version_string(self) -> str:
    """
    Return the server software version string.
    """
    ...

  def date_time_string(self, timestamp: float | None=None) -> str:
    """
    Return the current date and time formatted for a message header.
    """
    ...

  def log_date_time_string(self) -> str:
    """
    Return the current time formatted for logging.
    """
    ...

  def address_string(self) -> str:
    """
    Return the client address.
    """
    ...

  def parse_request(self) -> bool:
    """
    Parse a request (internal).
    """
    ...

class SimpleHTTPRequestHandler(BaseHTTPRequestHandler):
  """
  Simple HTTP request handler with GET and HEAD commands.
  """

  extensions_map: dict[str, str]
  """
  A dictionary mapping suffixes into MIME types, contains custom overrides for the default system mappings. The mapping is used case-insensitively, and so should contain only lower-cased keys.
  """

  index_pages: ClassVar[tuple[str, ...]]
  """
  Specifies the filenames that are treated as directory index pages.
  """

  directory: str
  """
  Read `value.directory` on a `SimpleHTTPRequestHandler` instance. The annotated type is `str`.
  """

  def do_GET(self) -> None:
    """
    Serve a GET request.
    """
    ...

  def do_HEAD(self) -> None:
    """
    Serve a HEAD request.
    """
    ...

  def send_head(self) -> io.BytesIO | BinaryIO | None:
    """
    Common code for GET and HEAD commands.
    """
    ...

  def list_directory(self, path: StrPath) -> io.BytesIO | None:
    """
    Helper to produce a directory listing (absent index.html).
    """
    ...

  def translate_path(self, path: str) -> str:
    """
    Translate a /-separated PATH to the local filename syntax.
    """
    ...

  def copyfile(self, source: SupportsRead[AnyStr], outputfile: SupportsWrite[AnyStr]) -> None:
    """
    Copy all data between two file objects.
    """
    ...

  def guess_type(self, path: StrPath) -> str:
    """
    Guess the type of a file.
    """
    ...

def executable(path: StrPath) -> bool:
  """
  Test for executable file.
  """
  ...

class CGIHTTPRequestHandler(SimpleHTTPRequestHandler):
  """
  Complete HTTP server with GET, HEAD and POST commands.
  """

  cgi_directories: list[str]
  """
  This defaults to `['/cgi-bin', '/htbin']` and describes directories to treat as containing CGI scripts.
  """

  have_fork: bool
  """
  Read `value.have_fork` on a `CGIHTTPRequestHandler` instance. The annotated type is `bool`.
  """

  def do_POST(self) -> None:
    """
    Serve a POST request.
    """
    ...

  def is_cgi(self) -> bool:
    """
    Test whether self.path corresponds to a CGI script.
    """
    ...

  def is_executable(self, path: StrPath) -> bool:
    """
    Test whether argument path is an executable file.
    """
    ...

  def is_python(self, path: StrPath) -> bool:
    """
    Test whether argument path is a Python script.
    """
    ...

  def run_cgi(self) -> None:
    """
    Execute a CGI script.
    """
    ...
