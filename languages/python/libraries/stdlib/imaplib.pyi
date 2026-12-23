"""
IMAP4 client.
"""

Commands: dict[str, tuple[str, ...]]
"""
Access `imaplib.Commands` as a `dict[str, tuple[str, ...]]` value after importing `imaplib`.
"""

class IMAP4:
  """
  IMAP4 client class.
  """

  class error(Exception):
    """
    Exception raised on any errors.  The reason for the exception is passed to the constructor as a string.
    """

  class abort(error):
    """
    IMAP4 server errors cause this exception to be raised.  This is a sub-class of
    """

  class readonly(abort):
    """
    This exception is raised when a writable mailbox has its status changed by the server.  This is a sub-class of `IMAP4.error`.  Some other client now has write permission, and the mailbox will need to be re-opened to re-obtain write permission.
    """

  utf8_enabled: bool
  """
  Boolean value that is normally `False`, but is set to `True` if an
  """

  mustquote: Pattern[str]
  """
  Read `value.mustquote` on a `IMAP4` instance. The annotated type is `Pattern[str]`.
  """

  debug: int
  """
  Integer value to control debugging output.  The initialize value is taken from the module variable `Debug`.  Values greater than three trace each command.
  """

  state: str
  """
  Read `value.state` on a `IMAP4` instance. The annotated type is `str`.
  """

  literal: str | None
  """
  Read `value.literal` on a `IMAP4` instance. Handle `None` before using the value.
  """

  tagged_commands: dict[bytes, _list[bytes] | None]
  """
  Read `value.tagged_commands` on a `IMAP4` instance. Handle `None` before using the value.
  """

  untagged_responses: dict[str, _list[bytes | tuple[bytes, bytes]]]
  """
  Read `value.untagged_responses` on a `IMAP4` instance. The annotated type is `dict[str, _list[bytes | tuple[bytes, bytes]]]`.
  """

  continuation_response: str
  """
  Read `value.continuation_response` on a `IMAP4` instance. The annotated type is `str`.
  """

  is_readonly: bool
  """
  Read `value.is_readonly` on a `IMAP4` instance. The annotated type is `bool`.
  """

  tagnum: int
  """
  Read `value.tagnum` on a `IMAP4` instance. The annotated type is `int`.
  """

  tagpre: str
  """
  Read `value.tagpre` on a `IMAP4` instance. The annotated type is `str`.
  """

  tagre: Pattern[str]
  """
  Read `value.tagre` on a `IMAP4` instance. The annotated type is `Pattern[str]`.
  """

  welcome: bytes
  """
  Read `value.welcome` on a `IMAP4` instance. The annotated type is `bytes`.
  """

  capabilities: tuple[str, ...]
  """
  A tuple of the capabilities advertised by the server, in upper case.
  """

  PROTOCOL_VERSION: str
  """
  The most recent supported protocol in the `CAPABILITY` response from the server.
  """

  def open(self, host: str='', port: int=143, timeout: float | None=None) -> None:
    """
    Setup connection to remote server on "host:port" (default: localhost:standard IMAP4 port). This connection will be used by the routines: read, readline, send, shutdown.
    """
    ...

  file: IO[str] | IO[bytes]
  """
  File exposed by `IMAP4`. Read it from the instance as `obj.file`.
  """

  file: IO[str] | IO[bytes]
  """
  File exposed by `IMAP4`. Read it from the instance as `obj.file`.
  """

  host: str
  """
  Read `value.host` on a `IMAP4` instance. The annotated type is `str`.
  """

  port: int
  """
  Read `value.port` on a `IMAP4` instance. The annotated type is `int`.
  """

  sock: _socket
  """
  Read `value.sock` on a `IMAP4` instance. The annotated type is `_socket`.
  """

  def read(self, size: int) -> bytes:
    """
    Read 'size' bytes from remote.
    """
    ...

  def readline(self) -> bytes:
    """
    Read line from remote.
    """
    ...

  def send(self, data: ReadableBuffer) -> None:
    """
    Send data to remote.
    """
    ...

  def shutdown(self) -> None:
    """
    Close I/O established in "open".
    """
    ...

  def socket(self) -> _socket:
    """
    Return socket instance used to connect to IMAP4 server.
    """
    ...

  def recent(self) -> _CommandResults:
    """
    Return most recent 'RECENT' responses if any exist, else prompt server for an update using the 'NOOP' command.
    """
    ...

  def response(self, code: str) -> _CommandResults:
    """
    Return data for response 'code' if received, or None.
    """
    ...

  def append(self, mailbox: str | None, flags: str | None, date_time: _TimeLike | None, message: ReadableBuffer) -> tuple[str, _list[bytes]]:
    """
    Append message to named mailbox.
    """
    ...

  def authenticate(self, mechanism: str, authobject: Callable[[bytes], bytes | None]) -> tuple[str, str]:
    """
    Authenticate command - requires response processing.
    """
    ...

  def capability(self) -> _CommandResults:
    """
    (typ, [data]) = <instance>.capability() Fetch capabilities list from server.
    """
    ...

  def check(self) -> _CommandResults:
    """
    Checkpoint mailbox on server.
    """
    ...

  def close(self) -> _CommandResults:
    """
    Close currently selected mailbox.
    """
    ...

  def copy(self, message_set: str, new_mailbox: str) -> _CommandResults:
    """
    Copy 'message_set' messages onto end of 'new_mailbox'.
    """
    ...

  def create(self, mailbox: str) -> _CommandResults:
    """
    Create new mailbox.
    """
    ...

  def delete(self, mailbox: str) -> _CommandResults:
    """
    Delete old mailbox.
    """
    ...

  def deleteacl(self, mailbox: str, who: str) -> _CommandResults:
    """
    Delete the ACLs (remove any rights) set for who on mailbox.
    """
    ...

  def enable(self, capability: str) -> _CommandResults:
    """
    Send an RFC5161 enable string to the server.
    """
    ...

  def expunge(self) -> _CommandResults:
    """
    Permanently remove deleted items from selected mailbox.
    """
    ...

  def fetch(self, message_set: str, message_parts: str) -> tuple[str, _AnyResponseData]:
    """
    Fetch (parts of) messages.
    """
    ...

  def getacl(self, mailbox: str) -> _CommandResults:
    """
    Get the ACLs for a mailbox.
    """
    ...

  def getannotation(self, mailbox: str, entry: str, attribute: str) -> _CommandResults:
    """
    (typ, [data]) = <instance>.getannotation(mailbox, entry, attribute) Retrieve ANNOTATIONs.
    """
    ...

  def getquota(self, root: str) -> _CommandResults:
    """
    Get the quota root's resource usage and limits.
    """
    ...

  def getquotaroot(self, mailbox: str) -> _CommandResults:
    """
    Get the list of quota roots for the named mailbox.
    """
    ...

  def idle(self, duration: float | None=None) -> Idler:
    """
    Return an iterable IDLE context manager producing untagged responses. If the argument is not None, limit iteration to 'duration' seconds.
    """
    ...

  def list(self, directory: str='""', pattern: str='*') -> tuple[str, _AnyResponseData]:
    """
    List mailbox names in directory matching pattern.
    """
    ...

  def login(self, user: str, password: str) -> tuple[Literal['OK'], _list[bytes]]:
    """
    Identify client using plaintext password.
    """
    ...

  def login_cram_md5(self, user: str, password: str) -> _CommandResults:
    """
    Force use of CRAM-MD5 authentication.
    """
    ...

  def logout(self) -> tuple[str, _AnyResponseData]:
    """
    Shutdown connection to server.
    """
    ...

  def lsub(self, directory: str='""', pattern: str='*') -> _CommandResults:
    """
    List 'subscribed' mailbox names in directory matching pattern.
    """
    ...

  def myrights(self, mailbox: str) -> _CommandResults:
    """
    Show my ACLs for a mailbox (i.e. the rights that I have on mailbox).
    """
    ...

  def namespace(self) -> _CommandResults:
    """
    Returns IMAP namespaces ala rfc2342
    """
    ...

  def noop(self) -> tuple[str, _list[bytes]]:
    """
    Send NOOP command.
    """
    ...

  def partial(self, message_num: str, message_part: str, start: str, length: str) -> _CommandResults:
    """
    Fetch truncated part of a message.
    """
    ...

  def proxyauth(self, user: str) -> _CommandResults:
    """
    Assume authentication as "user".
    """
    ...

  def rename(self, oldmailbox: str, newmailbox: str) -> _CommandResults:
    """
    Rename old mailbox name to new.
    """
    ...

  def search(self, charset: str | None, *criteria: str) -> _CommandResults:
    """
    Search mailbox for matching messages.
    """
    ...

  def select(self, mailbox: str='INBOX', readonly: bool=False) -> tuple[str, _list[bytes | None]]:
    """
    Select a mailbox.
    """
    ...

  def setacl(self, mailbox: str, who: str, what: str) -> _CommandResults:
    """
    Set a mailbox acl.
    """
    ...

  def setannotation(self, *args: str) -> _CommandResults:
    """
    (typ, [data]) = <instance>.setannotation(mailbox[, entry, attribute]+) Set ANNOTATIONs.
    """
    ...

  def setquota(self, root: str, limits: str) -> _CommandResults:
    """
    Set the quota root's resource limits.
    """
    ...

  def sort(self, sort_criteria: str, charset: str, *search_criteria: str) -> _CommandResults:
    """
    IMAP4rev1 extension SORT command.
    """
    ...

  def starttls(self, ssl_context: Any | None=None) -> tuple[Literal['OK'], _list[None]]:
    """
    Send a `STARTTLS` command.  The *ssl_context* argument is optional and should be a `ssl.SSLContext` object.  This will enable encryption on the IMAP connection.  Please read `ssl-security` for best practices.
    """
    ...

  def status(self, mailbox: str, names: str) -> _CommandResults:
    """
    Request named status conditions for mailbox.
    """
    ...

  def store(self, message_set: str, command: str, flags: str) -> _CommandResults:
    """
    Alters flag dispositions for messages in mailbox.
    """
    ...

  def subscribe(self, mailbox: str) -> _CommandResults:
    """
    Subscribe to new mailbox.
    """
    ...

  def thread(self, threading_algorithm: str, charset: str, *search_criteria: str) -> _CommandResults:
    """
    IMAPrev1 extension THREAD command.
    """
    ...

  def uid(self, command: str, *args: str) -> _CommandResults:
    """
    Execute "command arg ..." with messages identified by UID, rather than message number.
    """
    ...

  def unsubscribe(self, mailbox: str) -> _CommandResults:
    """
    Unsubscribe from old mailbox.
    """
    ...

  def unselect(self) -> _CommandResults:
    """
    Free server's resources associated with the selected mailbox and returns the server to the authenticated state. This command performs the same actions as CLOSE, except that no messages are permanently removed from the currently selected mailbox.
    """
    ...

  def xatom(self, name: str, *args: str) -> _CommandResults:
    """
    Allow simple extension commands notified by server in CAPABILITY response.
    """
    ...

  def print_log(self) -> None:
    """
    Display log for `IMAP4`.
    """
    ...

class Idler:
  """
  Iterable IDLE context manager: start IDLE & produce untagged responses.
  """

  def burst(self, interval: float=0.1) -> Generator[tuple[str, float | None]]:
    """
    Yield a burst of responses no more than 'interval' seconds apart.
    """
    ...

class IMAP4_SSL(IMAP4):
  """
  This is a subclass derived from `IMAP4` that connects over an SSL encrypted socket (to use this class you need a socket module that was compiled with SSL support).  If *host* is not specified, `''` (the local host) is used. If *port* is omitted, the standard IMAP4-over-SSL port (993) is used. *ssl_context* is a `ssl.SSLContext` object which allows bundling SSL configuration options, certificates and private keys into a single (potentially long-lived) structure.
  """

  keyfile: StrOrBytesPath | None
  """
  Read `value.keyfile` on a `IMAP4_SSL` instance. Handle `None` before using the value.
  """

  certfile: StrOrBytesPath | None
  """
  Read `value.certfile` on a `IMAP4_SSL` instance. Handle `None` before using the value.
  """

  sslobj: SSLSocket
  """
  Read `value.sslobj` on a `IMAP4_SSL` instance. The annotated type is `SSLSocket`.
  """

  file: IO[Any]
  """
  File exposed by `IMAP4_SSL`. Read it from the instance as `obj.file`.
  """

  file: IO[Any]
  """
  File exposed by `IMAP4_SSL`. Read it from the instance as `obj.file`.
  """

  def open(self, host: str='', port: int | None=993, timeout: float | None=None) -> None:
    """
    Opens socket to *port* at *host*. The optional *timeout* parameter specifies a timeout in seconds for the connection attempt. If timeout is not given or is `None`, the global default socket timeout is used. Also note that if the *timeout* parameter is set to be zero, it will raise a `ValueError` to reject creating a non-blocking socket. This method is implicitly called by the `IMAP4` constructor.
    """
    ...

  def ssl(self) -> SSLSocket:
    """
    SSL using `IMAP4_SSL`. The result is returned as `SSLSocket`.
    """
    ...

class IMAP4_stream(IMAP4):
  """
  IMAP4 client class over a stream
  """

  command: str
  """
  Read `value.command` on a `IMAP4_stream` instance. The annotated type is `str`.
  """

  file: IO[Any]
  """
  File exposed by `IMAP4_stream`. Read it from the instance as `obj.file`.
  """

  file: IO[Any]
  """
  File exposed by `IMAP4_stream`. Read it from the instance as `obj.file`.
  """

  process: subprocess.Popen[bytes]
  """
  Read `value.process` on a `IMAP4_stream` instance. The annotated type is `subprocess.Popen[bytes]`.
  """

  writefile: IO[Any]
  """
  Read `value.writefile` on a `IMAP4_stream` instance. The annotated type is `IO[Any]`.
  """

  readfile: IO[Any]
  """
  Read `value.readfile` on a `IMAP4_stream` instance. The annotated type is `IO[Any]`.
  """

  def open(self, host: str | None=None, port: int | None=None, timeout: float | None=None) -> None:
    """
    Setup a stream connection. This connection will be used by the routines: read, readline, send, shutdown.
    """
    ...

def Internaldate2tuple(resp: ReadableBuffer) -> time.struct_time | None:
  """
  Parse an IMAP4 INTERNALDATE string.
  """
  ...

def Int2AP(num: SupportsAbs[SupportsInt]) -> bytes:
  """
  Convert integer to A-P string representation.
  """
  ...

def ParseFlags(resp: ReadableBuffer) -> tuple[bytes, ...]:
  """
  Convert IMAP4 flags response to python tuple.
  """
  ...

def Time2Internaldate(date_time: _TimeLike) -> str:
  """
  Convert date_time to IMAP4 INTERNALDATE representation.
  """
  ...
