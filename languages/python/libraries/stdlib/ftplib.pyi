"""
An FTP client class and some helper functions.
"""

MSG_OOB: int
"""
Declared as `MSG_OOB = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

FTP_PORT: int
"""
Declared as `FTP_PORT = 21`. Use the symbolic name because values can differ between platforms or releases.
"""

MAXLINE: int
"""
Declared as `MAXLINE = 8192`. Use the symbolic name because values can differ between platforms or releases.
"""

CRLF: str
"""
Declared as `CRLF = '\r\n'`. Use the symbolic name because values can differ between platforms or releases.
"""

B_CRLF: Any
"""
Declared as `B_CRLF = b'\r\n'`. Use the symbolic name because values can differ between platforms or releases.
"""

class Error(Exception):
  """
  Reports error conditions in `ftplib`. Catch it as `Exception` to handle related failures together.
  """

class error_reply(Error):
  """
  Exception raised when an unexpected reply is received from the server.
  """

class error_temp(Error):
  """
  Exception raised when an error code signifying a temporary error (response codes in the range 400--499) is received.
  """

class error_perm(Error):
  """
  Exception raised when an error code signifying a permanent error (response codes in the range 500--599) is received.
  """

class error_proto(Error):
  """
  Exception raised when a reply is received from the server that does not fit the response specifications of the File Transfer Protocol, i.e. begin with a digit in the range 1--5.
  """

all_errors: tuple[type[Exception], ...]
"""
The set of all exceptions (as a tuple) that methods of `FTP` instances may raise as a result of problems with the FTP connection (as opposed to programming errors made by the caller).  This set includes the four exceptions listed above as well as `OSError` and `EOFError`.
"""

class FTP:
  """
  An FTP client class.
  """

  debugging: int
  """
  Read `value.debugging` on a `FTP` instance. The annotated type is `int`.
  """

  host: str
  """
  Read `value.host` on a `FTP` instance. The annotated type is `str`.
  """

  port: int
  """
  Read `value.port` on a `FTP` instance. The annotated type is `int`.
  """

  maxline: int
  """
  Read `value.maxline` on a `FTP` instance. The annotated type is `int`.
  """

  sock: socket | None
  """
  Read `value.sock` on a `FTP` instance. Handle `None` before using the value.
  """

  welcome: str | None
  """
  Read `value.welcome` on a `FTP` instance. Handle `None` before using the value.
  """

  passiveserver: int
  """
  Read `value.passiveserver` on a `FTP` instance. The annotated type is `int`.
  """

  timeout: float | None
  """
  Read `value.timeout` on a `FTP` instance. Handle `None` before using the value.
  """

  af: int
  """
  Read `value.af` on a `FTP` instance. The annotated type is `int`.
  """

  lastresp: str
  """
  Read `value.lastresp` on a `FTP` instance. The annotated type is `str`.
  """

  file: TextIO | None
  """
  Read `value.file` on a `FTP` instance. Handle `None` before using the value.
  """

  encoding: str
  """
  Read `value.encoding` on a `FTP` instance. The annotated type is `str`.
  """

  source_address: tuple[str, int] | None
  """
  Read `value.source_address` on a `FTP` instance. Handle `None` before using the value.
  """

  def connect(self, host: str='', port: int=0, timeout: float=-999, source_address: tuple[str, int] | None=None) -> str:
    """
    Connect to host. Arguments are: - host: hostname to connect to (string, default previous host) - port: port to connect to (integer, default previous port) - timeout: the timeout to set against the ftp socket(s) - source_address: a 2-tuple (host, port) for the socket to bind to as its source address before connecting.
    """
    ...

  def getwelcome(self) -> str:
    """
    Get the welcome message from the server. (this is read and squirreled away by connect())
    """
    ...

  def set_debuglevel(self, level: int) -> None:
    """
    Set the debugging level. The required argument level means: 0: no debugging output (default) 1: print commands and responses but not body text etc. 2: also print raw lines read and sent before stripping CR/LF
    """
    ...

  def debug(self, level: int) -> None:
    """
    Debug for `FTP`. For a `FTP` instance, call `obj.debug(level)`.
    """
    ...

  def set_pasv(self, val: bool | Literal[0, 1]) -> None:
    """
    Use passive or active mode for data transfers. With a false argument, use the normal PORT mode, With a true argument, use the PASV command.
    """
    ...

  def sanitize(self, s: str) -> str:
    """
    Sanitize for `FTP`. For a `FTP` instance, call `obj.sanitize(s)`.
    """
    ...

  def putline(self, line: str) -> None:
    """
    Putline for `FTP`. For a `FTP` instance, call `obj.putline(line)`.
    """
    ...

  def putcmd(self, line: str) -> None:
    """
    Putcmd for `FTP`. For a `FTP` instance, call `obj.putcmd(line)`.
    """
    ...

  def getline(self) -> str:
    """
    Getline using `FTP`. The result is returned as `str`.
    """
    ...

  def getmultiline(self) -> str:
    """
    Getmultiline using `FTP`. The result is returned as `str`.
    """
    ...

  def getresp(self) -> str:
    """
    Getresp using `FTP`. The result is returned as `str`.
    """
    ...

  def voidresp(self) -> str:
    """
    Expect a response beginning with '2'.
    """
    ...

  def abort(self) -> str:
    """
    Abort a file transfer. Uses out-of-band data. This does not follow the procedure from the RFC to send Telnet IP and Synch; that doesn't seem to work with the servers I've tried. Instead, just send the ABOR command as OOB data.
    """
    ...

  def sendcmd(self, cmd: str) -> str:
    """
    Send a command and return the response.
    """
    ...

  def voidcmd(self, cmd: str) -> str:
    """
    Send a command and expect a response beginning with '2'.
    """
    ...

  def sendport(self, host: str, port: int) -> str:
    """
    Send a PORT command with the current host and the given port number.
    """
    ...

  def sendeprt(self, host: str, port: int) -> str:
    """
    Send an EPRT command with the current host and the given port number.
    """
    ...

  def makeport(self) -> socket:
    """
    Create a new socket and send a PORT command for it.
    """
    ...

  def makepasv(self) -> tuple[str, int]:
    """
    Internal: Does the PASV or EPSV handshake -> (address, port)
    """
    ...

  def login(self, user: str='', passwd: str='', acct: str='') -> str:
    """
    Login, default anonymous.
    """
    ...

  def ntransfercmd(self, cmd: str, rest: int | str | None=None) -> tuple[socket, int | None]:
    """
    Initiate a transfer over the data connection.
    """
    ...

  def transfercmd(self, cmd: str, rest: int | str | None=None) -> socket:
    """
    Like ntransfercmd() but returns only the socket.
    """
    ...

  def retrbinary(self, cmd: str, callback: Callable[[bytes], object], blocksize: int=8192, rest: int | str | None=None) -> str:
    """
    Retrieve data in binary mode. A new port is created for you.
    """
    ...

  def storbinary(self, cmd: str, fp: SupportsRead[bytes], blocksize: int=8192, callback: Callable[[bytes], object] | None=None, rest: int | str | None=None) -> str:
    """
    Store a file in binary mode. A new port is created for you.
    """
    ...

  def retrlines(self, cmd: str, callback: Callable[[str], object] | None=None) -> str:
    """
    Retrieve data in line mode. A new port is created for you.
    """
    ...

  def storlines(self, cmd: str, fp: SupportsReadline[bytes], callback: Callable[[bytes], object] | None=None) -> str:
    """
    Store a file in line mode. A new port is created for you.
    """
    ...

  def acct(self, password: str) -> str:
    """
    Send new account name.
    """
    ...

  def nlst(self, *args: str) -> list[str]:
    """
    Return a list of files in a given directory (default the current).
    """
    ...

  def dir(self, *args: str | Callable[[str], object]) -> None:
    """
    List a directory in long form. By default list current directory to stdout. Optional last argument is callback function; all non-empty arguments before it are concatenated to the LIST command. (This *should* only be used for a pathname.)
    """
    ...

  def mlsd(self, path: str='', facts: Iterable[str]=[]) -> Iterator[tuple[str, dict[str, str]]]:
    """
    List a directory in a standardized format by using MLSD command (RFC-3659). If path is omitted the current directory is assumed. "facts" is a list of strings representing the type of information desired (e.g. ["type", "size", "perm"]).
    """
    ...

  def rename(self, fromname: str, toname: str) -> str:
    """
    Rename a file.
    """
    ...

  def delete(self, filename: str) -> str:
    """
    Delete a file.
    """
    ...

  def cwd(self, dirname: str) -> str:
    """
    Change to a directory.
    """
    ...

  def size(self, filename: str) -> int | None:
    """
    Retrieve the size of a file.
    """
    ...

  def mkd(self, dirname: str) -> str:
    """
    Make a directory, return its full pathname.
    """
    ...

  def rmd(self, dirname: str) -> str:
    """
    Remove a directory.
    """
    ...

  def pwd(self) -> str:
    """
    Return current working directory.
    """
    ...

  def quit(self) -> str:
    """
    Quit, and close the connection.
    """
    ...

  def close(self) -> None:
    """
    Close the connection without assuming anything about it.
    """
    ...

class FTP_TLS(FTP):
  """
  An `FTP` subclass which adds TLS support to FTP as described in
  """

  ssl_version: int
  """
  The SSL version to use (defaults to `ssl.PROTOCOL_SSLv23`).
  """

  keyfile: StrOrBytesPath | None
  """
  Read `value.keyfile` on a `FTP_TLS` instance. Handle `None` before using the value.
  """

  certfile: StrOrBytesPath | None
  """
  Read `value.certfile` on a `FTP_TLS` instance. Handle `None` before using the value.
  """

  context: SSLContext
  """
  Read `value.context` on a `FTP_TLS` instance. The annotated type is `SSLContext`.
  """

  def login(self, user: str='', passwd: str='', acct: str='', secure: bool=True) -> str:
    """
    Log on to the connected FTP server. This function should be called only once for each instance, after a connection has been established; it should not be called if the *host* and *user* arguments were given when the `FTP` instance was created. Most FTP commands are only allowed after the client has logged in.
    """
    ...

  def auth(self) -> str:
    """
    Set up a secure control connection by using TLS or SSL, depending on what is specified in the `ssl_version` attribute.
    """
    ...

  def prot_p(self) -> str:
    """
    Set up secure data connection.
    """
    ...

  def prot_c(self) -> str:
    """
    Set up clear text data connection.
    """
    ...

  def ccc(self) -> str:
    """
    Revert control channel back to plaintext.  This can be useful to take advantage of firewalls that know how to handle NAT with non-secure FTP without opening fixed ports.
    """
    ...

def parse150(resp: str) -> int | None:
  """
  Parse the '150' response for a RETR request. Returns the expected transfer size or None; size is not guaranteed to be present in the 150 message.
  """
  ...

def parse227(resp: str) -> tuple[str, int]:
  """
  Parse the '227' response for a PASV request. Raises error_proto if it does not contain '(h1,h2,h3,h4,p1,p2)' Return ('host.addr.as.numbers', port#) tuple.
  """
  ...

def parse229(resp: str, peer: Any) -> tuple[str, int]:
  """
  Parse the '229' response for an EPSV request. Raises error_proto if it does not contain '(|||port|)' Return ('host.addr.as.numbers', port#) tuple.
  """
  ...

def parse257(resp: str) -> str:
  """
  Parse the '257' response for a MKD or PWD request. This is a response to a MKD or PWD request: a directory name. Returns the directoryname in the 257 reply.
  """
  ...

def ftpcp(source: FTP, sourcename: str, target: FTP, targetname: str='', type: Literal['A', 'I']='I') -> None:
  """
  Copy file from one FTP-instance to another.
  """
  ...
