"""
SMTP/ESMTP client class.
"""

SMTP_PORT: int
"""
Declared as `SMTP_PORT = 25`. Use the symbolic name because values can differ between platforms or releases.
"""

SMTP_SSL_PORT: int
"""
Declared as `SMTP_SSL_PORT = 465`. Use the symbolic name because values can differ between platforms or releases.
"""

CRLF: str
"""
Reference `smtplib.CRLF` by name instead of assuming a particular numeric value. Check availability with `hasattr(smtplib, 'CRLF')` on other platforms.
"""

bCRLF: bytes
"""
Access `smtplib.bCRLF` as a `bytes` value after importing `smtplib`.
"""

OLDSTYLE_AUTH: Pattern[str]
"""
Reference `smtplib.OLDSTYLE_AUTH` by name instead of assuming a particular numeric value. Check availability with `hasattr(smtplib, 'OLDSTYLE_AUTH')` on other platforms.
"""

class SMTPException(OSError):
  """
  Base class for all exceptions raised by this module.
  """

class SMTPNotSupportedError(SMTPException):
  """
  The command or option is not supported by the SMTP server.
  """

class SMTPServerDisconnected(SMTPException):
  """
  Not connected to any SMTP server.
  """

class SMTPResponseException(SMTPException):
  """
  Base class for all exceptions that include an SMTP error code.
  """

  smtp_code: int
  """
  The error code.
  """

  smtp_error: bytes | str
  """
  The error message.
  """

  args: tuple[int, bytes | str] | tuple[int, bytes, str]
  """
  Read `value.args` on a `SMTPResponseException` instance. The annotated type is `tuple[int, bytes | str] | tuple[int, bytes, str]`.
  """

class SMTPSenderRefused(SMTPResponseException):
  """
  Sender address refused.
  """

  smtp_error: bytes
  """
  Read `value.smtp_error` on a `SMTPSenderRefused` instance. The annotated type is `bytes`.
  """

  sender: str
  """
  Read `value.sender` on a `SMTPSenderRefused` instance. The annotated type is `str`.
  """

  args: tuple[int, bytes, str]
  """
  Read `value.args` on a `SMTPSenderRefused` instance. The annotated type is `tuple[int, bytes, str]`.
  """

class SMTPRecipientsRefused(SMTPException):
  """
  All recipient addresses refused.
  """

  recipients: _SendErrs
  """
  A dictionary of exactly the same sort as returned by `SMTP.sendmail` containing the errors for each recipient.
  """

  args: tuple[_SendErrs]
  """
  Read `value.args` on a `SMTPRecipientsRefused` instance. The annotated type is `tuple[_SendErrs]`.
  """

class SMTPDataError(SMTPResponseException):
  """
  The SMTP server didn't accept the data.
  """

class SMTPConnectError(SMTPResponseException):
  """
  Error during connection establishment.
  """

class SMTPHeloError(SMTPResponseException):
  """
  The server refused our HELO reply.
  """

class SMTPAuthenticationError(SMTPResponseException):
  """
  Authentication error.
  """

def quoteaddr(addrstring: str) -> str:
  """
  Quote a subset of the email addresses defined by RFC 821.
  """
  ...

def quotedata(data: str) -> str:
  """
  Quote data for email.
  """
  ...

class SMTP:
  """
  This class manages a connection to an SMTP or ESMTP server. SMTP Objects: SMTP objects have the following attributes: helo_resp This is the message given by the server in response to the most recent HELO command.
  """

  debuglevel: int
  """
  Read `value.debuglevel` on a `SMTP` instance. The annotated type is `int`.
  """

  sock: socket | None
  """
  Read `value.sock` on a `SMTP` instance. Handle `None` before using the value.
  """

  file: Any | None
  """
  Read `value.file` on a `SMTP` instance. Handle `None` before using the value.
  """

  helo_resp: bytes | None
  """
  The response to the `HELO` command, see `helo`.
  """

  ehlo_msg: str
  """
  Read `value.ehlo_msg` on a `SMTP` instance. The annotated type is `str`.
  """

  ehlo_resp: bytes | None
  """
  The response to the `EHLO` command, see `ehlo`.
  """

  does_esmtp: bool
  """
  A boolean value indicating whether the server supports ESMTP, see
  """

  default_port: int
  """
  Read `value.default_port` on a `SMTP` instance. The annotated type is `int`.
  """

  timeout: float
  """
  Read `value.timeout` on a `SMTP` instance. The annotated type is `float`.
  """

  esmtp_features: dict[str, str]
  """
  A dictionary of the names of SMTP service extensions supported by the server, see `ehlo`.
  """

  command_encoding: str
  """
  Read `value.command_encoding` on a `SMTP` instance. The annotated type is `str`.
  """

  source_address: _SourceAddress | None
  """
  Read `value.source_address` on a `SMTP` instance. Handle `None` before using the value.
  """

  local_hostname: str
  """
  Read `value.local_hostname` on a `SMTP` instance. The annotated type is `str`.
  """

  def set_debuglevel(self, debuglevel: int) -> None:
    """
    Set the debug output level.
    """
    ...

  def connect(self, host: str='localhost', port: int=0, source_address: _SourceAddress | None=None) -> _Reply:
    """
    Connect to a host on a given port.
    """
    ...

  def send(self, s: ReadableBuffer | str) -> None:
    """
    Send 's' to the server.
    """
    ...

  def putcmd(self, cmd: str, args: str='') -> None:
    """
    Send a command to the server.
    """
    ...

  def getreply(self) -> _Reply:
    """
    Get a reply from the server.
    """
    ...

  def docmd(self, cmd: str, args: str='') -> _Reply:
    """
    Send a command, and return its response code.
    """
    ...

  def helo(self, name: str='') -> _Reply:
    """
    SMTP 'helo' command. Hostname to send for this command defaults to the FQDN of the local host.
    """
    ...

  def ehlo(self, name: str='') -> _Reply:
    """
    SMTP 'ehlo' command. Hostname to send for this command defaults to the FQDN of the local host.
    """
    ...

  def has_extn(self, opt: str) -> bool:
    """
    Does the server support a given SMTP service extension?
    """
    ...

  def help(self, args: str='') -> bytes:
    """
    SMTP 'help' command. Returns help text from server.
    """
    ...

  def rset(self) -> _Reply:
    """
    SMTP 'rset' command -- resets session.
    """
    ...

  def noop(self) -> _Reply:
    """
    SMTP 'noop' command -- doesn't do anything :>
    """
    ...

  def mail(self, sender: str, options: Sequence[str]=()) -> _Reply:
    """
    SMTP 'mail' command -- begins mail xfer session.
    """
    ...

  def rcpt(self, recip: str, options: Sequence[str]=()) -> _Reply:
    """
    SMTP 'rcpt' command -- indicates 1 recipient for this mail.
    """
    ...

  def data(self, msg: ReadableBuffer | str) -> _Reply:
    """
    SMTP 'DATA' command -- sends message data to server.
    """
    ...

  def verify(self, address: str) -> _Reply:
    """
    SMTP 'verify' command -- checks for address validity.
    """
    ...

  vrfy: verify
  """
  Declared as `vrfy = verify`.
  """

  def expn(self, address: str) -> _Reply:
    """
    SMTP 'expn' command -- expands a mailing list.
    """
    ...

  def ehlo_or_helo_if_needed(self) -> None:
    """
    Call self.ehlo() and/or self.helo() if needed.
    """
    ...

  user: str
  """
  Read `value.user` on a `SMTP` instance. The annotated type is `str`.
  """

  password: str
  """
  Read `value.password` on a `SMTP` instance. The annotated type is `str`.
  """

  def auth(self, mechanism: str, authobject: _AuthObject, *, initial_response_ok: bool=True) -> _Reply:
    """
    Authentication command - requires response processing.
    """
    ...

  def auth_cram_md5(self, challenge: None=None) -> None:
    """
    Authobject to use with CRAM-MD5 authentication. Requires self.user and self.password to be set.
    """
    ...

  def auth_cram_md5(self, challenge: ReadableBuffer) -> str:
    """
    Authobject to use with CRAM-MD5 authentication. Requires self.user and self.password to be set.
    """
    ...

  def auth_plain(self, challenge: ReadableBuffer | None=None) -> str:
    """
    Authobject to use with PLAIN authentication. Requires self.user and self.password to be set.
    """
    ...

  def auth_login(self, challenge: ReadableBuffer | None=None) -> str:
    """
    Authobject to use with LOGIN authentication. Requires self.user and self.password to be set.
    """
    ...

  def login(self, user: str, password: str, *, initial_response_ok: bool=True) -> _Reply:
    """
    Log in on an SMTP server that requires authentication.
    """
    ...

  def starttls(self, *, context: SSLContext | None=None) -> _Reply:
    """
    Puts the connection to the SMTP server into TLS mode.
    """
    ...

  def starttls(self, keyfile: None=None, certfile: None=None, context: SSLContext | None=None) -> _Reply:
    """
    Puts the connection to the SMTP server into TLS mode.
    """
    ...

  def starttls(self, keyfile: StrOrBytesPath | None=None, certfile: StrOrBytesPath | None=None, context: None=None) -> _Reply:
    """
    Puts the connection to the SMTP server into TLS mode.
    """
    ...

  def sendmail(self, from_addr: str, to_addrs: str | Sequence[str], msg: SizedBuffer | str, mail_options: Sequence[str]=(), rcpt_options: Sequence[str]=()) -> _SendErrs:
    """
    This command performs an entire mail transaction.
    """
    ...

  def send_message(self, msg: _Message, from_addr: str | None=None, to_addrs: str | Sequence[str] | None=None, mail_options: Sequence[str]=(), rcpt_options: Sequence[str]=()) -> _SendErrs:
    """
    Converts message to a bytestring and passes it to sendmail.
    """
    ...

  def close(self) -> None:
    """
    Close the connection to the SMTP server.
    """
    ...

  def quit(self) -> _Reply:
    """
    Terminate the SMTP session.
    """
    ...

class SMTP_SSL(SMTP):
  """
  An `SMTP_SSL` instance behaves exactly the same as instances of
  """

  context: SSLContext
  """
  Read `value.context` on a `SMTP_SSL` instance. The annotated type is `SSLContext`.
  """

  keyfile: StrOrBytesPath | None
  """
  Read `value.keyfile` on a `SMTP_SSL` instance. Handle `None` before using the value.
  """

  certfile: StrOrBytesPath | None
  """
  Read `value.certfile` on a `SMTP_SSL` instance. Handle `None` before using the value.
  """

LMTP_PORT: int
"""
Declared as `LMTP_PORT = 2003`. Use the symbolic name because values can differ between platforms or releases.
"""

class LMTP(SMTP):
  """
  LMTP - Local Mail Transfer Protocol
  """
