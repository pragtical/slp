"""
Removed in Python 3.12. An RFC 5321 smtp proxy with optional RFC 1870 and RFC 6531 extensions.
"""

class SMTPChannel:
  """
  Create a new `SMTPChannel` object which manages the communication between the server and a single SMTP client.
  """

  COMMAND: int
  """
  Read `value.COMMAND` on a `SMTPChannel` instance. The annotated type is `int`.
  """

  DATA: int
  """
  Read `value.DATA` on a `SMTPChannel` instance. The annotated type is `int`.
  """

  command_size_limits: defaultdict[str, int]
  """
  Read `value.command_size_limits` on a `SMTPChannel` instance. The annotated type is `defaultdict[str, int]`.
  """

  smtp_server: SMTPServer
  """
  Read `value.smtp_server` on a `SMTPChannel` instance. The annotated type is `SMTPServer`.
  """

  conn: socket.socket
  """
  Read `value.conn` on a `SMTPChannel` instance. The annotated type is `socket.socket`.
  """

  addr: Any
  """
  Read `value.addr` on a `SMTPChannel` instance. The annotated type is `Any`.
  """

  received_lines: list[str]
  """
  Read `value.received_lines` on a `SMTPChannel` instance. The annotated type is `list[str]`.
  """

  smtp_state: int
  """
  Read `value.smtp_state` on a `SMTPChannel` instance. The annotated type is `int`.
  """

  seen_greeting: str
  """
  Read `value.seen_greeting` on a `SMTPChannel` instance. The annotated type is `str`.
  """

  mailfrom: str
  """
  Read `value.mailfrom` on a `SMTPChannel` instance. The annotated type is `str`.
  """

  rcpttos: list[str]
  """
  Read `value.rcpttos` on a `SMTPChannel` instance. The annotated type is `list[str]`.
  """

  received_data: str
  """
  Read `value.received_data` on a `SMTPChannel` instance. The annotated type is `str`.
  """

  fqdn: str
  """
  Read `value.fqdn` on a `SMTPChannel` instance. The annotated type is `str`.
  """

  peer: str
  """
  Read `value.peer` on a `SMTPChannel` instance. The annotated type is `str`.
  """

  command_size_limit: int
  """
  Read `value.command_size_limit` on a `SMTPChannel` instance. The annotated type is `int`.
  """

  data_size_limit: int
  """
  Read `value.data_size_limit` on a `SMTPChannel` instance. The annotated type is `int`.
  """

  enable_SMTPUTF8: bool
  """
  Read `value.enable_SMTPUTF8` on a `SMTPChannel` instance. The annotated type is `bool`.
  """

  max_command_size_limit: int
  """
  Maximum command size limit exposed by `SMTPChannel`. Read it from the instance as `obj.max_command_size_limit`.
  """

  def push(self, msg: str) -> None:
    """
    Delegates to `asynchat.async_chat.push(self, bytes(msg + '\\r\\n', 'utf-8' if self.require_SMTPUTF8 else 'ascii'))`.
    """
    ...

  def collect_incoming_data(self, data: bytes) -> None:
    """
    Accumulate data until the channel encounters the active terminator.
    """
    ...

  def found_terminator(self) -> None:
    """
    Process the completed SMTP command or message and choose the next input terminator.
    """
    ...

  def smtp_HELO(self, arg: str) -> None:
    """
    Handle the `HELO` command in the current SMTP session and send the corresponding reply to the client.
    """
    ...

  def smtp_NOOP(self, arg: str) -> None:
    """
    Handle the `NOOP` command in the current SMTP session and send the corresponding reply to the client.
    """
    ...

  def smtp_QUIT(self, arg: str) -> None:
    """
    Handle the `QUIT` command in the current SMTP session and send the corresponding reply to the client.
    """
    ...

  def smtp_MAIL(self, arg: str) -> None:
    """
    Handle the `MAIL` command in the current SMTP session and send the corresponding reply to the client.
    """
    ...

  def smtp_RCPT(self, arg: str) -> None:
    """
    Handle the `RCPT` command in the current SMTP session and send the corresponding reply to the client.
    """
    ...

  def smtp_RSET(self, arg: str) -> None:
    """
    Handle the `RSET` command in the current SMTP session and send the corresponding reply to the client.
    """
    ...

  def smtp_DATA(self, arg: str) -> None:
    """
    Handle the `DATA` command in the current SMTP session and send the corresponding reply to the client.
    """
    ...

  def smtp_EHLO(self, arg: str) -> None:
    """
    Handle the `EHLO` command in the current SMTP session and send the corresponding reply to the client.
    """
    ...

  def smtp_HELP(self, arg: str) -> None:
    """
    Handle the `HELP` command in the current SMTP session and send the corresponding reply to the client.
    """
    ...

  def smtp_VRFY(self, arg: str) -> None:
    """
    Handle the `VRFY` command in the current SMTP session and send the corresponding reply to the client.
    """
    ...

  def smtp_EXPN(self, arg: str) -> None:
    """
    Delegates to `self.push('502 EXPN not implemented')`.
    """
    ...

class SMTPServer:
  """
  Create a new `SMTPServer` object, which binds to local address *localaddr*. It will treat *remoteaddr* as an upstream SMTP relayer. Both *localaddr* and *remoteaddr* should be a `(host, port)` tuple. The object inherits from `asyncore.dispatcher`, and so will insert itself into `asyncore`'s event loop on instantiation.
  """

  channel_class: type[SMTPChannel]
  """
  Read `value.channel_class` on a `SMTPServer` instance. The annotated type is `type[SMTPChannel]`.
  """

  data_size_limit: int
  """
  Read `value.data_size_limit` on a `SMTPServer` instance. The annotated type is `int`.
  """

  enable_SMTPUTF8: bool
  """
  Read `value.enable_SMTPUTF8` on a `SMTPServer` instance. The annotated type is `bool`.
  """

  def handle_accepted(self, conn: socket.socket, addr: Any) -> None:
    """
    Handle accepted for `SMTPServer`.
    """
    ...

  def process_message(self, peer: _Address, mailfrom: str, rcpttos: list[str], data: bytes | str, **kwargs: Any) -> str | None:
    """
    Override this abstract method to handle messages from the client.
    """
    ...

class DebuggingServer(SMTPServer):
  """
  Create a new debugging server. Arguments are as per `SMTPServer`. Messages will be discarded, and printed on stdout.
  """

class PureProxy(SMTPServer):
  """
  Create a new pure proxy server. Arguments are as per `SMTPServer`. Everything will be relayed to *remoteaddr*. Note that running this has a good chance to make you into an open relay, so please be careful.
  """

  def process_message(self, peer: _Address, mailfrom: str, rcpttos: list[str], data: bytes | str) -> str | None:
    """
    Override this abstract method to handle messages from the client.
    """
    ...

class MailmanProxy(PureProxy):
  """
  Extends `PureProxy` for mailman proxy. Use `process_message` to work with an instance.
  """

  def process_message(self, peer: _Address, mailfrom: str, rcpttos: list[str], data: bytes | str) -> str | None:
    """
    Raise a `NotImplementedError` exception. Override this in subclasses to do something useful with this message. Whatever was passed in the constructor as *remoteaddr* will be available as the `_remoteaddr` attribute. *peer* is the remote host's address, *mailfrom* is the envelope originator, *rcpttos* are the envelope recipients and *data* is a string containing the contents of the e-mail (which should be in `5321` format).
    """
    ...
