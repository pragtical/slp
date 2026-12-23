"""
HTTP/1.1 client library
"""

HTTP_PORT: int
"""
Declared as `HTTP_PORT = 80`. Use the symbolic name because values can differ between platforms or releases.
"""

HTTPS_PORT: int
"""
Declared as `HTTPS_PORT = 443`. Use the symbolic name because values can differ between platforms or releases.
"""

CONTINUE: int
"""
Declared as `CONTINUE = 100`. Use the symbolic name because values can differ between platforms or releases.
"""

SWITCHING_PROTOCOLS: int
"""
Declared as `SWITCHING_PROTOCOLS = 101`. Use the symbolic name because values can differ between platforms or releases.
"""

PROCESSING: int
"""
Declared as `PROCESSING = 102`. Use the symbolic name because values can differ between platforms or releases.
"""

EARLY_HINTS: int
"""
Declared as `EARLY_HINTS = 103`. Use the symbolic name because values can differ between platforms or releases.
"""

OK: int
"""
Declared as `OK = 200`. Use the symbolic name because values can differ between platforms or releases.
"""

CREATED: int
"""
Declared as `CREATED = 201`. Use the symbolic name because values can differ between platforms or releases.
"""

ACCEPTED: int
"""
Declared as `ACCEPTED = 202`. Use the symbolic name because values can differ between platforms or releases.
"""

NON_AUTHORITATIVE_INFORMATION: int
"""
Declared as `NON_AUTHORITATIVE_INFORMATION = 203`. Use the symbolic name because values can differ between platforms or releases.
"""

NO_CONTENT: int
"""
Declared as `NO_CONTENT = 204`. Use the symbolic name because values can differ between platforms or releases.
"""

RESET_CONTENT: int
"""
Declared as `RESET_CONTENT = 205`. Use the symbolic name because values can differ between platforms or releases.
"""

PARTIAL_CONTENT: int
"""
Declared as `PARTIAL_CONTENT = 206`. Use the symbolic name because values can differ between platforms or releases.
"""

MULTI_STATUS: int
"""
Declared as `MULTI_STATUS = 207`. Use the symbolic name because values can differ between platforms or releases.
"""

ALREADY_REPORTED: int
"""
Declared as `ALREADY_REPORTED = 208`. Use the symbolic name because values can differ between platforms or releases.
"""

IM_USED: int
"""
Declared as `IM_USED = 226`. Use the symbolic name because values can differ between platforms or releases.
"""

MULTIPLE_CHOICES: int
"""
Declared as `MULTIPLE_CHOICES = 300`. Use the symbolic name because values can differ between platforms or releases.
"""

MOVED_PERMANENTLY: int
"""
Declared as `MOVED_PERMANENTLY = 301`. Use the symbolic name because values can differ between platforms or releases.
"""

FOUND: int
"""
Declared as `FOUND = 302`. Use the symbolic name because values can differ between platforms or releases.
"""

SEE_OTHER: int
"""
Declared as `SEE_OTHER = 303`. Use the symbolic name because values can differ between platforms or releases.
"""

NOT_MODIFIED: int
"""
Declared as `NOT_MODIFIED = 304`. Use the symbolic name because values can differ between platforms or releases.
"""

USE_PROXY: int
"""
Declared as `USE_PROXY = 305`. Use the symbolic name because values can differ between platforms or releases.
"""

TEMPORARY_REDIRECT: int
"""
Declared as `TEMPORARY_REDIRECT = 307`. Use the symbolic name because values can differ between platforms or releases.
"""

PERMANENT_REDIRECT: int
"""
Declared as `PERMANENT_REDIRECT = 308`. Use the symbolic name because values can differ between platforms or releases.
"""

BAD_REQUEST: int
"""
Declared as `BAD_REQUEST = 400`. Use the symbolic name because values can differ between platforms or releases.
"""

UNAUTHORIZED: int
"""
Declared as `UNAUTHORIZED = 401`. Use the symbolic name because values can differ between platforms or releases.
"""

PAYMENT_REQUIRED: int
"""
Declared as `PAYMENT_REQUIRED = 402`. Use the symbolic name because values can differ between platforms or releases.
"""

FORBIDDEN: int
"""
Declared as `FORBIDDEN = 403`. Use the symbolic name because values can differ between platforms or releases.
"""

NOT_FOUND: int
"""
Declared as `NOT_FOUND = 404`. Use the symbolic name because values can differ between platforms or releases.
"""

METHOD_NOT_ALLOWED: int
"""
Declared as `METHOD_NOT_ALLOWED = 405`. Use the symbolic name because values can differ between platforms or releases.
"""

NOT_ACCEPTABLE: int
"""
Declared as `NOT_ACCEPTABLE = 406`. Use the symbolic name because values can differ between platforms or releases.
"""

PROXY_AUTHENTICATION_REQUIRED: int
"""
Declared as `PROXY_AUTHENTICATION_REQUIRED = 407`. Use the symbolic name because values can differ between platforms or releases.
"""

REQUEST_TIMEOUT: int
"""
Declared as `REQUEST_TIMEOUT = 408`. Use the symbolic name because values can differ between platforms or releases.
"""

CONFLICT: int
"""
Declared as `CONFLICT = 409`. Use the symbolic name because values can differ between platforms or releases.
"""

GONE: int
"""
Declared as `GONE = 410`. Use the symbolic name because values can differ between platforms or releases.
"""

LENGTH_REQUIRED: int
"""
Declared as `LENGTH_REQUIRED = 411`. Use the symbolic name because values can differ between platforms or releases.
"""

PRECONDITION_FAILED: int
"""
Declared as `PRECONDITION_FAILED = 412`. Use the symbolic name because values can differ between platforms or releases.
"""

CONTENT_TOO_LARGE: int
"""
Declared as `CONTENT_TOO_LARGE = 413`. Use the symbolic name because values can differ between platforms or releases.
"""

REQUEST_ENTITY_TOO_LARGE: int
"""
Declared as `REQUEST_ENTITY_TOO_LARGE = 413`. Use the symbolic name because values can differ between platforms or releases.
"""

URI_TOO_LONG: int
"""
Declared as `URI_TOO_LONG = 414`. Use the symbolic name because values can differ between platforms or releases.
"""

REQUEST_URI_TOO_LONG: int
"""
Declared as `REQUEST_URI_TOO_LONG = 414`. Use the symbolic name because values can differ between platforms or releases.
"""

UNSUPPORTED_MEDIA_TYPE: int
"""
Declared as `UNSUPPORTED_MEDIA_TYPE = 415`. Use the symbolic name because values can differ between platforms or releases.
"""

RANGE_NOT_SATISFIABLE: int
"""
Declared as `RANGE_NOT_SATISFIABLE = 416`. Use the symbolic name because values can differ between platforms or releases.
"""

REQUESTED_RANGE_NOT_SATISFIABLE: int
"""
Declared as `REQUESTED_RANGE_NOT_SATISFIABLE = 416`. Use the symbolic name because values can differ between platforms or releases.
"""

EXPECTATION_FAILED: int
"""
Declared as `EXPECTATION_FAILED = 417`. Use the symbolic name because values can differ between platforms or releases.
"""

IM_A_TEAPOT: int
"""
Declared as `IM_A_TEAPOT = 418`. Use the symbolic name because values can differ between platforms or releases.
"""

MISDIRECTED_REQUEST: int
"""
Declared as `MISDIRECTED_REQUEST = 421`. Use the symbolic name because values can differ between platforms or releases.
"""

UNPROCESSABLE_CONTENT: int
"""
Declared as `UNPROCESSABLE_CONTENT = 422`. Use the symbolic name because values can differ between platforms or releases.
"""

UNPROCESSABLE_ENTITY: int
"""
Declared as `UNPROCESSABLE_ENTITY = 422`. Use the symbolic name because values can differ between platforms or releases.
"""

LOCKED: int
"""
Declared as `LOCKED = 423`. Use the symbolic name because values can differ between platforms or releases.
"""

FAILED_DEPENDENCY: int
"""
Declared as `FAILED_DEPENDENCY = 424`. Use the symbolic name because values can differ between platforms or releases.
"""

TOO_EARLY: int
"""
Declared as `TOO_EARLY = 425`. Use the symbolic name because values can differ between platforms or releases.
"""

UPGRADE_REQUIRED: int
"""
Declared as `UPGRADE_REQUIRED = 426`. Use the symbolic name because values can differ between platforms or releases.
"""

PRECONDITION_REQUIRED: int
"""
Declared as `PRECONDITION_REQUIRED = 428`. Use the symbolic name because values can differ between platforms or releases.
"""

TOO_MANY_REQUESTS: int
"""
Declared as `TOO_MANY_REQUESTS = 429`. Use the symbolic name because values can differ between platforms or releases.
"""

REQUEST_HEADER_FIELDS_TOO_LARGE: int
"""
Declared as `REQUEST_HEADER_FIELDS_TOO_LARGE = 431`. Use the symbolic name because values can differ between platforms or releases.
"""

UNAVAILABLE_FOR_LEGAL_REASONS: int
"""
Declared as `UNAVAILABLE_FOR_LEGAL_REASONS = 451`. Use the symbolic name because values can differ between platforms or releases.
"""

INTERNAL_SERVER_ERROR: int
"""
Declared as `INTERNAL_SERVER_ERROR = 500`. Use the symbolic name because values can differ between platforms or releases.
"""

NOT_IMPLEMENTED: int
"""
Declared as `NOT_IMPLEMENTED = 501`. Use the symbolic name because values can differ between platforms or releases.
"""

BAD_GATEWAY: int
"""
Declared as `BAD_GATEWAY = 502`. Use the symbolic name because values can differ between platforms or releases.
"""

SERVICE_UNAVAILABLE: int
"""
Declared as `SERVICE_UNAVAILABLE = 503`. Use the symbolic name because values can differ between platforms or releases.
"""

GATEWAY_TIMEOUT: int
"""
Declared as `GATEWAY_TIMEOUT = 504`. Use the symbolic name because values can differ between platforms or releases.
"""

HTTP_VERSION_NOT_SUPPORTED: int
"""
Declared as `HTTP_VERSION_NOT_SUPPORTED = 505`. Use the symbolic name because values can differ between platforms or releases.
"""

VARIANT_ALSO_NEGOTIATES: int
"""
Declared as `VARIANT_ALSO_NEGOTIATES = 506`. Use the symbolic name because values can differ between platforms or releases.
"""

INSUFFICIENT_STORAGE: int
"""
Declared as `INSUFFICIENT_STORAGE = 507`. Use the symbolic name because values can differ between platforms or releases.
"""

LOOP_DETECTED: int
"""
Declared as `LOOP_DETECTED = 508`. Use the symbolic name because values can differ between platforms or releases.
"""

NOT_EXTENDED: int
"""
Declared as `NOT_EXTENDED = 510`. Use the symbolic name because values can differ between platforms or releases.
"""

NETWORK_AUTHENTICATION_REQUIRED: int
"""
Declared as `NETWORK_AUTHENTICATION_REQUIRED = 511`. Use the symbolic name because values can differ between platforms or releases.
"""

responses: dict[int, str]
"""
This dictionary maps the HTTP 1.1 status codes to the W3C names.
"""

class HTTPMessage:
  """
  Basic message object.
  """

  def getallmatchingheaders(self, name: str) -> list[str]:
    """
    Find all header lines matching a given header name.
    """
    ...

def parse_headers(fp: SupportsReadline[bytes], _class: Callable[[], _MessageT]) -> _MessageT:
  """
  Parses only RFC 5322 headers from a file pointer.
  """
  ...

def parse_headers(fp: SupportsReadline[bytes]) -> HTTPMessage:
  """
  Parses only RFC 5322 headers from a file pointer.
  """
  ...

class HTTPResponse(BinaryIO):
  """
  Base class for buffered IO objects.
  """

  msg: HTTPMessage
  """
  A `http.client.HTTPMessage` instance containing the response headers.  `http.client.HTTPMessage` is a subclass of
  """

  headers: HTTPMessage
  """
  Headers of the response in the form of an `email.message.EmailMessage` instance.
  """

  version: int
  """
  HTTP protocol version used by server.  10 for HTTP/1.0, 11 for HTTP/1.1.
  """

  debuglevel: int
  """
  A debugging hook.  If `debuglevel` is greater than zero, messages will be printed to stdout as the response is read and parsed.
  """

  fp: io.BufferedReader
  """
  Read `value.fp` on a `HTTPResponse` instance. The annotated type is `io.BufferedReader`.
  """

  closed: bool
  """
  Is `True` if the stream is closed.
  """

  status: int
  """
  Status code returned by server.
  """

  reason: str
  """
  Reason phrase returned by server.
  """

  chunked: bool
  """
  Read `value.chunked` on a `HTTPResponse` instance. The annotated type is `bool`.
  """

  chunk_left: int | None
  """
  Read `value.chunk_left` on a `HTTPResponse` instance. Handle `None` before using the value.
  """

  length: int | None
  """
  Read `value.length` on a `HTTPResponse` instance. Handle `None` before using the value.
  """

  will_close: bool
  """
  Read `value.will_close` on a `HTTPResponse` instance. The annotated type is `bool`.
  """

  url: str
  """
  URL of the resource retrieved, commonly used to determine if a redirect was followed.
  """

  def peek(self, n: int=-1) -> bytes:
    """
    Peek for `HTTPResponse`. For a `HTTPResponse` instance, call `obj.peek(n)`.
    """
    ...

  def read(self, amt: int | None=None) -> bytes:
    """
    Read and return the response body, or up to the next amt bytes.
    """
    ...

  def read1(self, n: int=-1) -> bytes:
    """
    Read with at most one underlying system call. If at least one byte is buffered, return that instead.
    """
    ...

  def readinto(self, b: WriteableBuffer) -> int:
    """
    Read up to len(b) bytes into bytearray b and return the number of bytes read.
    """
    ...

  def readline(self, limit: int=-1) -> bytes:
    """
    Read and return a line from the stream.
    """
    ...

  def getheader(self, name: str) -> str | None:
    """
    Returns the value of the header matching *name*.
    """
    ...

  def getheader(self, name: str, default: _T) -> str | _T:
    """
    Returns the value of the header matching *name*.
    """
    ...

  def getheaders(self) -> list[tuple[str, str]]:
    """
    Return list of (header, value) tuples.
    """
    ...

  def isclosed(self) -> bool:
    """
    True if the connection is closed.
    """
    ...

  def info(self) -> HTTPMessage:
    """
    Returns an instance of the class mimetools.Message containing meta-information associated with the URL.
    """
    ...

  def geturl(self) -> str:
    """
    Return the real URL of the page.
    """
    ...

  def getcode(self) -> int:
    """
    Return the HTTP status code that was sent with the response, or None if the URL is not an HTTP URL.
    """
    ...

  def begin(self) -> None:
    """
    Begin using `HTTPResponse`. Use `client.HTTPResponse.begin` from `http.client`.
    """
    ...

class HTTPConnection:
  """
  An `HTTPConnection` instance represents one transaction with an HTTP server.  It should be instantiated by passing it a host and optional port number.  If no port number is passed, the port is extracted from the host string if it has the form `host:port`, else the default HTTP port (80) is used.  If the optional *timeout* parameter is given, blocking operations (like connection attempts) will timeout after that many seconds (if it is not given, the global default timeout setting is used).
  """

  blocksize: int
  """
  Buffer size in bytes for sending a file-like message body.
  """

  auto_open: int
  """
  Read `value.auto_open` on a `HTTPConnection` instance. The annotated type is `int`.
  """

  debuglevel: int
  """
  Read `value.debuglevel` on a `HTTPConnection` instance. The annotated type is `int`.
  """

  default_port: int
  """
  Read `value.default_port` on a `HTTPConnection` instance. The annotated type is `int`.
  """

  response_class: type[HTTPResponse]
  """
  Read `value.response_class` on a `HTTPConnection` instance. The annotated type is `type[HTTPResponse]`.
  """

  timeout: float | None
  """
  Read `value.timeout` on a `HTTPConnection` instance. Handle `None` before using the value.
  """

  host: str
  """
  Read `value.host` on a `HTTPConnection` instance. The annotated type is `str`.
  """

  port: int
  """
  Read `value.port` on a `HTTPConnection` instance. The annotated type is `int`.
  """

  sock: socket | MaybeNone
  """
  Read `value.sock` on a `HTTPConnection` instance. Handle `None` before using the value.
  """

  def request(self, method: str, url: str, body: _DataType | str | None=None, headers: Mapping[str, _HeaderValue]={}, *, encode_chunked: bool=False) -> None:
    """
    Send a complete request to the server.
    """
    ...

  def getresponse(self) -> HTTPResponse:
    """
    Get the response from the server.
    """
    ...

  def set_debuglevel(self, level: int) -> None:
    """
    Set the debugging level.  The default debug level is `0`, meaning no debugging output is printed.  Any value greater than `0` will cause all currently defined debug output to be printed to stdout.  The `debuglevel` is passed to any new `HTTPResponse` objects that are created.
    """
    ...

  def get_proxy_response_headers(self) -> HTTPMessage | None:
    """
    Returns a dictionary with the headers of the response received from the proxy server to the CONNECT request sent to set the tunnel.
    """
    ...

  def set_tunnel(self, host: str, port: int | None=None, headers: Mapping[str, str] | None=None) -> None:
    """
    Set up host and port for HTTP CONNECT tunnelling.
    """
    ...

  def connect(self) -> None:
    """
    Connect to the host and port specified in __init__.
    """
    ...

  def close(self) -> None:
    """
    Close the connection to the HTTP server.
    """
    ...

  def putrequest(self, method: str, url: str, skip_host: bool=False, skip_accept_encoding: bool=False) -> None:
    """
    Send a request to the server.
    """
    ...

  def putheader(self, header: str | bytes, *values: _HeaderValue) -> None:
    """
    Send a request header line to the server.
    """
    ...

  def endheaders(self, message_body: _DataType | None=None, *, encode_chunked: bool=False) -> None:
    """
    Indicate that the last header line has been sent to the server.
    """
    ...

  def send(self, data: _DataType | str) -> None:
    """
    Send 'data' to the server. ``data`` can be a string object, a bytes object, an array object, a file-like object that supports a .read() method, or an iterable object.
    """
    ...

class HTTPSConnection(HTTPConnection):
  """
  This class allows communication via SSL.
  """

  sock: ssl.SSLSocket | MaybeNone
  """
  Read `value.sock` on a `HTTPSConnection` instance. Handle `None` before using the value.
  """

  key_file: StrOrBytesPath | None
  """
  Read `value.key_file` on a `HTTPSConnection` instance. Handle `None` before using the value.
  """

  cert_file: StrOrBytesPath | None
  """
  Read `value.cert_file` on a `HTTPSConnection` instance. Handle `None` before using the value.
  """

class HTTPException(Exception):
  """
  Common base class for all non-exit exceptions.
  """

error: HTTPException
"""
Declared as `error = HTTPException`.
"""

class NotConnected(HTTPException):
  """
  Common base class for all non-exit exceptions.
  """

class InvalidURL(HTTPException):
  """
  Common base class for all non-exit exceptions.
  """

class UnknownProtocol(HTTPException):
  """
  Common base class for all non-exit exceptions.
  """

class UnknownTransferEncoding(HTTPException):
  """
  Common base class for all non-exit exceptions.
  """

class UnimplementedFileMode(HTTPException):
  """
  Common base class for all non-exit exceptions.
  """

class IncompleteRead(HTTPException):
  """
  Common base class for all non-exit exceptions.
  """

  partial: bytes
  """
  Read `value.partial` on a `IncompleteRead` instance. The annotated type is `bytes`.
  """

  expected: int | None
  """
  Read `value.expected` on a `IncompleteRead` instance. Handle `None` before using the value.
  """

class ImproperConnectionState(HTTPException):
  """
  Common base class for all non-exit exceptions.
  """

class CannotSendRequest(ImproperConnectionState):
  """
  Common base class for all non-exit exceptions.
  """

class CannotSendHeader(ImproperConnectionState):
  """
  Common base class for all non-exit exceptions.
  """

class ResponseNotReady(ImproperConnectionState):
  """
  Common base class for all non-exit exceptions.
  """

class BadStatusLine(HTTPException):
  """
  Common base class for all non-exit exceptions.
  """

class LineTooLong(HTTPException):
  """
  Common base class for all non-exit exceptions.
  """

class RemoteDisconnected(ConnectionResetError, BadStatusLine):
  """
  Connection reset.
  """
