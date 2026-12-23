"""
A POP3 client class.
"""

class error_proto(Exception):
  """
  Exception raised on any errors from this module (errors from `socket` module are not caught). The reason for the exception is passed to the constructor as a string.
  """

POP3_PORT: int
"""
Declared as `POP3_PORT = 110`. Use the symbolic name because values can differ between platforms or releases.
"""

POP3_SSL_PORT: int
"""
Declared as `POP3_SSL_PORT = 995`. Use the symbolic name because values can differ between platforms or releases.
"""

CR: Any
"""
Declared as `CR = b'\r'`. Use the symbolic name because values can differ between platforms or releases.
"""

LF: Any
"""
Declared as `LF = b'\n'`. Use the symbolic name because values can differ between platforms or releases.
"""

CRLF: Any
"""
Declared as `CRLF = b'\r\n'`. Use the symbolic name because values can differ between platforms or releases.
"""

HAVE_SSL: bool
"""
Reference `poplib.HAVE_SSL` by name instead of assuming a particular numeric value. Check availability with `hasattr(poplib, 'HAVE_SSL')` on other platforms.
"""

class POP3:
  """
  This class supports both the minimal and optional command sets. Arguments can be strings or integers (where appropriate) (e.g.: retr(1) and retr('1') both work equally well.
  """

  encoding: str
  """
  Read `value.encoding` on a `POP3` instance. The annotated type is `str`.
  """

  host: str
  """
  Read `value.host` on a `POP3` instance. The annotated type is `str`.
  """

  port: int
  """
  Read `value.port` on a `POP3` instance. The annotated type is `int`.
  """

  sock: socket.socket
  """
  Read `value.sock` on a `POP3` instance. The annotated type is `socket.socket`.
  """

  file: BinaryIO
  """
  Read `value.file` on a `POP3` instance. The annotated type is `BinaryIO`.
  """

  welcome: bytes
  """
  Read `value.welcome` on a `POP3` instance. The annotated type is `bytes`.
  """

  def getwelcome(self) -> bytes:
    """
    Returns the greeting string sent by the POP3 server.
    """
    ...

  def set_debuglevel(self, level: int) -> None:
    """
    Set the instance's debugging level.  This controls the amount of debugging output printed.  The default, `0`, produces no debugging output.  A value of `1` produces a moderate amount of debugging output, generally a single line per request.  A value of `2` or higher produces the maximum amount of debugging output, logging each line sent and received on the control connection.
    """
    ...

  def user(self, user: str) -> bytes:
    """
    Send user name, return response
    """
    ...

  def pass_(self, pswd: str) -> bytes:
    """
    Send password, return response
    """
    ...

  def stat(self) -> tuple[int, int]:
    """
    Get mailbox status.
    """
    ...

  def list(self, which: Any | None=None) -> _LongResp:
    """
    Request listing, return result.
    """
    ...

  def retr(self, which: Any) -> _LongResp:
    """
    Retrieve whole message number 'which'.
    """
    ...

  def dele(self, which: Any) -> bytes:
    """
    Delete message number 'which'.
    """
    ...

  def noop(self) -> bytes:
    """
    Does nothing.
    """
    ...

  def rset(self) -> bytes:
    """
    Unmark all messages marked for deletion.
    """
    ...

  def quit(self) -> bytes:
    """
    Signoff: commit changes on server, unlock mailbox, close connection.
    """
    ...

  def close(self) -> None:
    """
    Close the connection without assuming anything about it.
    """
    ...

  def rpop(self, user: str) -> bytes:
    """
    Send RPOP command to access the mailbox with an alternate user.
    """
    ...

  timestamp: Pattern[str]
  """
  Read `value.timestamp` on a `POP3` instance. The annotated type is `Pattern[str]`.
  """

  def apop(self, user: str, password: str) -> bytes:
    """
    Authorisation
    """
    ...

  def top(self, which: Any, howmuch: int) -> _LongResp:
    """
    Retrieve message header of message number 'which' and first 'howmuch' lines of message body.
    """
    ...

  def uidl(self) -> _LongResp:
    """
    Return message digest (unique id) list.
    """
    ...

  def uidl(self, which: Any) -> bytes:
    """
    Return message digest (unique id) list.
    """
    ...

  def utf8(self) -> bytes:
    """
    Try to enter UTF-8 mode (see RFC 6856). Returns server response.
    """
    ...

  def capa(self) -> dict[str, _list[str]]:
    """
    Really, according to RFC 2449, the cyrus folks should avoid having the implementation split into multiple arguments...
    """
    ...

  def stls(self, context: ssl.SSLContext | None=None) -> bytes:
    """
    Start a TLS session on the active connection as specified in RFC 2595.
    """
    ...

class POP3_SSL(POP3):
  """
  This is a subclass of `POP3` that connects to the server over an SSL encrypted socket.  If *port* is not specified, 995, the standard POP3-over-SSL port is used.  *timeout* works as in the `POP3` constructor. *context* is an optional `ssl.SSLContext` object which allows bundling SSL configuration options, certificates and private keys into a single (potentially long-lived) structure.  Please read `ssl-security` for best practices.
  """

  def stls(self, context: Any=None) -> NoReturn:
    """
    Start a TLS session on the active connection as specified in `2595`. This is only allowed before user authentication
    """
    ...

  keyfile: StrOrBytesPath | None
  """
  Read `value.keyfile` on a `POP3_SSL` instance. Handle `None` before using the value.
  """

  certfile: StrOrBytesPath | None
  """
  Read `value.certfile` on a `POP3_SSL` instance. Handle `None` before using the value.
  """

  def stls(self, context: Any=None, keyfile: Any=None, certfile: Any=None) -> NoReturn:
    """
    Start a TLS session on the active connection as specified in `2595`. This is only allowed before user authentication
    """
    ...
