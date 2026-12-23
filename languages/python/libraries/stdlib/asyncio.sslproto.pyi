"""
Import `asyncio.sslproto` for sslproto support. Its public interface includes `SSLProtocolState`, `AppProtocolState`, `add_flowcontrol_defaults` and `SSLProtocol`.
"""

SSLAgainErrors: tuple[type[ssl.SSLWantReadError], type[ssl.SSLSyscallError]]
"""
Access `asyncio.sslproto.SSLAgainErrors` as a `tuple[type[ssl.SSLWantReadError], type[ssl.SSLSyscallError]]` value after importing `asyncio.sslproto`.
"""

class SSLProtocolState(Enum):
  """
  Create a collection of name/value pairs.
  """

  UNWRAPPED: str
  """
  Declared as `UNWRAPPED = 'UNWRAPPED'`. Use the symbolic name because values can differ between platforms or releases.
  """

  DO_HANDSHAKE: str
  """
  Declared as `DO_HANDSHAKE = 'DO_HANDSHAKE'`. Use the symbolic name because values can differ between platforms or releases.
  """

  WRAPPED: str
  """
  Declared as `WRAPPED = 'WRAPPED'`. Use the symbolic name because values can differ between platforms or releases.
  """

  FLUSHING: str
  """
  Declared as `FLUSHING = 'FLUSHING'`. Use the symbolic name because values can differ between platforms or releases.
  """

  SHUTDOWN: str
  """
  Declared as `SHUTDOWN = 'SHUTDOWN'`. Use the symbolic name because values can differ between platforms or releases.
  """

class AppProtocolState(Enum):
  """
  Create a collection of name/value pairs.
  """

  STATE_INIT: str
  """
  Declared as `STATE_INIT = 'STATE_INIT'`. Use the symbolic name because values can differ between platforms or releases.
  """

  STATE_CON_MADE: str
  """
  Declared as `STATE_CON_MADE = 'STATE_CON_MADE'`. Use the symbolic name because values can differ between platforms or releases.
  """

  STATE_EOF: str
  """
  Declared as `STATE_EOF = 'STATE_EOF'`. Use the symbolic name because values can differ between platforms or releases.
  """

  STATE_CON_LOST: str
  """
  Declared as `STATE_CON_LOST = 'STATE_CON_LOST'`. Use the symbolic name because values can differ between platforms or releases.
  """

def add_flowcontrol_defaults(high: int | None, low: int | None, kb: int) -> tuple[int, int]:
  """
  Register flowcontrol defaults for `sslproto`.
  """
  ...

class SSLProtocol(_SSLProtocolBase):
  """
  Interface for stream protocol with manual buffer control.
  """

  max_size: ClassVar[int]
  """
  Class attribute. Access it on the class with `asyncio.sslproto.SSLProtocol.max_size`.
  """

  def connection_lost(self, exc: BaseException | None) -> None:
    """
    Called when the low-level connection is lost or closed.
    """
    ...

  def eof_received(self) -> None:
    """
    Called when the other end of the low-level stream is half-closed.
    """
    ...

  def get_buffer(self, n: int) -> memoryview:
    """
    Called to allocate a new receive buffer.
    """
    ...
