"""
Removed in Python 3.13. An NNTP client class based on: - RFC 977: Network News Transfer Protocol - RFC 2980: Common NNTP Extensions - RFC 3977: Network News Transfer Protocol (version 2)
"""

class NNTPError(Exception):
  """
  Base class for all nntplib exceptions
  """

  response: str
  """
  Read `value.response` on a `NNTPError` instance. The annotated type is `str`.
  """

class NNTPReplyError(NNTPError):
  """
  Unexpected [123]xx reply
  """

class NNTPTemporaryError(NNTPError):
  """
  Exception raised when a response code in the range 400--499 is received.
  """

class NNTPPermanentError(NNTPError):
  """
  Exception raised when a response code in the range 500--599 is received.
  """

class NNTPProtocolError(NNTPError):
  """
  Response does not begin with [1-5]
  """

class NNTPDataError(NNTPError):
  """
  Error in response data
  """

NNTP_PORT: int
"""
Declared as `NNTP_PORT = 119`. Use the symbolic name because values can differ between platforms or releases.
"""

NNTP_SSL_PORT: int
"""
Declared as `NNTP_SSL_PORT = 563`. Use the symbolic name because values can differ between platforms or releases.
"""

class GroupInfo(NamedTuple):
  """
  Extends `NamedTuple` for group info. Refer to it as `nntplib.GroupInfo` in annotations and type checks.
  """

  group: str
  """
  Read `value.group` on a `GroupInfo` instance. The annotated type is `str`.
  """

  last: str
  """
  Read `value.last` on a `GroupInfo` instance. The annotated type is `str`.
  """

  first: str
  """
  Read `value.first` on a `GroupInfo` instance. The annotated type is `str`.
  """

  flag: str
  """
  Read `value.flag` on a `GroupInfo` instance. The annotated type is `str`.
  """

class ArticleInfo(NamedTuple):
  """
  Extends `NamedTuple` for article info. Returned by `nntplib.NNTP.head()` and `nntplib.NNTP.body()`.
  """

  number: int
  """
  Read `value.number` on a `ArticleInfo` instance. The annotated type is `int`.
  """

  message_id: str
  """
  Read `value.message_id` on a `ArticleInfo` instance. The annotated type is `str`.
  """

  lines: list[bytes]
  """
  Read `value.lines` on a `ArticleInfo` instance. The annotated type is `list[bytes]`.
  """

def decode_header(header_str: str) -> str:
  """
  Takes a unicode string representing a munged header value and decodes it as a (possibly non-ASCII) readable value.
  """
  ...

class NNTP:
  """
  Return a new `NNTP` object, representing a connection to the NNTP server running on host *host*, listening at port *port*. An optional *timeout* can be specified for the socket connection.
  """

  encoding: str
  """
  Read `value.encoding` on a `NNTP` instance. The annotated type is `str`.
  """

  errors: str
  """
  Read `value.errors` on a `NNTP` instance. The annotated type is `str`.
  """

  host: str
  """
  Read `value.host` on a `NNTP` instance. The annotated type is `str`.
  """

  port: int
  """
  Read `value.port` on a `NNTP` instance. The annotated type is `int`.
  """

  sock: socket.socket
  """
  Read `value.sock` on a `NNTP` instance. The annotated type is `socket.socket`.
  """

  file: IO[bytes]
  """
  Read `value.file` on a `NNTP` instance. The annotated type is `IO[bytes]`.
  """

  debugging: int
  """
  Read `value.debugging` on a `NNTP` instance. The annotated type is `int`.
  """

  welcome: str
  """
  Read `value.welcome` on a `NNTP` instance. The annotated type is `str`.
  """

  readermode_afterauth: bool
  """
  Read `value.readermode_afterauth` on a `NNTP` instance. The annotated type is `bool`.
  """

  tls_on: bool
  """
  Read `value.tls_on` on a `NNTP` instance. The annotated type is `bool`.
  """

  authenticated: bool
  """
  Read `value.authenticated` on a `NNTP` instance. The annotated type is `bool`.
  """

  nntp_implementation: str
  """
  Read `value.nntp_implementation` on a `NNTP` instance. The annotated type is `str`.
  """

  nntp_version: int
  """
  Read `value.nntp_version` on a `NNTP` instance. The annotated type is `int`.
  """

  def getwelcome(self) -> str:
    """
    Get the welcome message from the server (this is read and squirreled away by __init__()). If the response code is 200, posting is allowed; if it 201, posting is not allowed.
    """
    ...

  def getcapabilities(self) -> dict[str, _list[str]]:
    """
    Get the server capabilities, as read by __init__(). If the CAPABILITIES command is not supported, an empty dict is returned.
    """
    ...

  def set_debuglevel(self, level: int) -> None:
    """
    Set the debugging level. Argument 'level' means: 0: no debugging output (default) 1: print commands and responses but not body text etc. 2: also print raw lines read and sent before stripping CR/LF
    """
    ...

  def debug(self, level: int) -> None:
    """
    Debug for `NNTP`. For a `NNTP` instance, call `obj.debug(level)`.
    """
    ...

  def capabilities(self) -> tuple[str, dict[str, _list[str]]]:
    """
    Process a CAPABILITIES command. Not supported by all servers. Return: - resp: server response if successful - caps: a dictionary mapping capability names to lists of tokens (for example {'VERSION': ['2'], 'OVER': [], LIST: ['ACTIVE', 'HEADERS'] })
    """
    ...

  def newgroups(self, date: datetime.date | datetime.datetime, *, file: _File=None) -> tuple[str, _list[str]]:
    """
    Process a NEWGROUPS command. Arguments: - date: a date or datetime object Return: - resp: server response if successful - list: list of newsgroup names
    """
    ...

  def newnews(self, group: str, date: datetime.date | datetime.datetime, *, file: _File=None) -> tuple[str, _list[str]]:
    """
    Process a NEWNEWS command. Arguments: - group: group name or '*' - date: a date or datetime object Return: - resp: server response if successful - list: list of message ids
    """
    ...

  def list(self, group_pattern: str | None=None, *, file: _File=None) -> tuple[str, _list[str]]:
    """
    Process a LIST or LIST ACTIVE command. Arguments: - group_pattern: a pattern indicating which groups to query - file: Filename string or file object to store the result in Returns: - resp: server response if successful - list: list of (group, last, first, flag) (strings)
    """
    ...

  def description(self, group: str) -> str:
    """
    Get a description for a single group. If more than one group matches ('group' is a pattern), return the first. If no group matches, return an empty string.
    """
    ...

  def descriptions(self, group_pattern: str) -> tuple[str, dict[str, str]]:
    """
    Get descriptions for a range of groups.
    """
    ...

  def group(self, name: str) -> tuple[str, int, int, int, str]:
    """
    Process a GROUP command. Argument: - group: the group name Returns: - resp: server response if successful - count: number of articles - first: first article number - last: last article number - name: the group name
    """
    ...

  def help(self, *, file: _File=None) -> tuple[str, _list[str]]:
    """
    Process a HELP command. Argument: - file: Filename string or file object to store the result in Returns: - resp: server response if successful - list: list of strings returned by the server in response to the HELP command
    """
    ...

  def stat(self, message_spec: Any=None) -> tuple[str, int, str]:
    """
    Process a STAT command. Argument: - message_spec: article number or message id (if not specified, the current article is selected) Returns: - resp: server response if successful - art_num: the article number - message_id: the message id
    """
    ...

  def next(self) -> tuple[str, int, str]:
    """
    Process a NEXT command. No arguments. Return as for STAT.
    """
    ...

  def last(self) -> tuple[str, int, str]:
    """
    Process a LAST command. No arguments. Return as for STAT.
    """
    ...

  def head(self, message_spec: Any=None, *, file: _File=None) -> tuple[str, ArticleInfo]:
    """
    Process a HEAD command. Argument: - message_spec: article number or message id - file: filename string or file object to store the headers in Returns: - resp: server response if successful - ArticleInfo: (article number, message id, list of header lines)
    """
    ...

  def body(self, message_spec: Any=None, *, file: _File=None) -> tuple[str, ArticleInfo]:
    """
    Process a BODY command. Argument: - message_spec: article number or message id - file: filename string or file object to store the body in Returns: - resp: server response if successful - ArticleInfo: (article number, message id, list of body lines)
    """
    ...

  def article(self, message_spec: Any=None, *, file: _File=None) -> tuple[str, ArticleInfo]:
    """
    Process an ARTICLE command. Argument: - message_spec: article number or message id - file: filename string or file object to store the article in Returns: - resp: server response if successful - ArticleInfo: (article number, message id, list of article lines)
    """
    ...

  def slave(self) -> str:
    """
    Process a SLAVE command. Returns: - resp: server response if successful
    """
    ...

  def xhdr(self, hdr: str, str: Any, *, file: _File=None) -> tuple[str, _list[str]]:
    """
    Process an XHDR command (optional server extension). Arguments: - hdr: the header type (e.g. 'subject') - str: an article nr, a message id, or a range nr1-nr2 - file: Filename string or file object to store the result in Returns: - resp: server response if successful - list: list of (nr, value) strings
    """
    ...

  def xover(self, start: int, end: int, *, file: _File=None) -> tuple[str, _list[tuple[int, dict[str, str]]]]:
    """
    Process an XOVER command (optional server extension) Arguments: - start: start of range - end: end of range - file: Filename string or file object to store the result in Returns: - resp: server response if successful - list: list of dicts containing the response fields
    """
    ...

  def over(self, message_spec: None | str | _list[Any] | tuple[Any, ...], *, file: _File=None) -> tuple[str, _list[tuple[int, dict[str, str]]]]:
    """
    Process an OVER command. If the command isn't supported, fall back to XOVER.
    """
    ...

  def date(self) -> tuple[str, datetime.datetime]:
    """
    Process the DATE command. Returns: - resp: server response if successful - date: datetime object
    """
    ...

  def post(self, data: bytes | Iterable[bytes]) -> str:
    """
    Process a POST command. Arguments: - data: bytes object, iterable or file containing the article Returns: - resp: server response if successful
    """
    ...

  def ihave(self, message_id: Any, data: bytes | Iterable[bytes]) -> str:
    """
    Process an IHAVE command. Arguments: - message_id: message-id of the article - data: file containing the article Returns: - resp: server response if successful Note that if the server refuses the article an exception is raised.
    """
    ...

  def quit(self) -> str:
    """
    Process a QUIT command and close the socket. Returns: - resp: server response if successful
    """
    ...

  def login(self, user: str | None=None, password: str | None=None, usenetrc: bool=True) -> None:
    """
    Send `AUTHINFO` commands with the user name and password. If *user* and *password* are `None` and *usenetrc* is true, credentials from `~/.netrc` will be used if possible.
    """
    ...

  def starttls(self, context: ssl.SSLContext | None=None) -> None:
    """
    Send a `STARTTLS` command. This will enable encryption on the NNTP connection. The *context* argument is optional and should be a `ssl.SSLContext` object. Please read `ssl-security` for best practices.
    """
    ...

class NNTP_SSL(NNTP):
  """
  Return a new `NNTP_SSL` object, representing an encrypted connection to the NNTP server running on host *host*, listening at port *port*. `NNTP_SSL` objects have the same methods as `NNTP` objects. If *port* is omitted, port 563 (NNTPS) is used. *ssl_context* is also optional, and is a `ssl.SSLContext` object. Please read `ssl-security` for best practices. All other parameters behave the same as for `NNTP`.
  """

  ssl_context: ssl.SSLContext | None
  """
  Read `value.ssl_context` on a `NNTP_SSL` instance. Handle `None` before using the value.
  """

  sock: ssl.SSLSocket
  """
  Read `value.sock` on a `NNTP_SSL` instance. The annotated type is `ssl.SSLSocket`.
  """
