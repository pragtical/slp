"""
Import `asyncio.streams` for streams support. Its public interface includes `FlowControlMixin`, `StreamReaderProtocol`, `StreamWriter` and `StreamReader`.
"""

async def open_connection(host: str | None=None, port: int | str | None=None, *, limit: int=65536, ssl_handshake_timeout: float | None=None, **kwds: Any) -> tuple[StreamReader, StreamWriter]:
  """
  A wrapper for create_connection() returning a (reader, writer) pair.
  """
  ...

async def start_server(client_connected_cb: _ClientConnectedCallback, host: str | Sequence[str] | None=None, port: int | str | None=None, *, limit: int=65536, ssl_handshake_timeout: float | None=None, **kwds: Any) -> Server:
  """
  Start a socket server, call back for each client connected.
  """
  ...

async def open_unix_connection(path: StrPath | None=None, *, limit: int=65536, **kwds: Any) -> tuple[StreamReader, StreamWriter]:
  """
  Establish a Unix socket connection and return a pair of `(reader, writer)`.
  """
  ...

async def start_unix_server(client_connected_cb: _ClientConnectedCallback, path: StrPath | None=None, *, limit: int=65536, **kwds: Any) -> Server:
  """
  Start a Unix socket server.
  """
  ...

class FlowControlMixin:
  """
  Reusable flow control logic for StreamWriter.drain().
  """

class StreamReaderProtocol(FlowControlMixin):
  """
  Helper class to adapt between Protocol and StreamReader.
  """

class StreamWriter:
  """
  Wraps a Transport.
  """

  transport: transports.WriteTransport
  """
  Returns `self._transport`.
  """

  def write(self, data: bytes | bytearray | memoryview) -> None:
    """
    Delegates to `self._transport.write(data)`.
    """
    ...

  def writelines(self, data: Iterable[bytes | bytearray | memoryview]) -> None:
    """
    Delegates to `self._transport.writelines(data)`.
    """
    ...

  def write_eof(self) -> None:
    """
    Returns `self._transport.write_eof()`.
    """
    ...

  def can_write_eof(self) -> bool:
    """
    Returns `self._transport.can_write_eof()`.
    """
    ...

  def close(self) -> None:
    """
    Returns `self._transport.close()`.
    """
    ...

  def is_closing(self) -> bool:
    """
    Returns `self._transport.is_closing()`.
    """
    ...

  async def wait_closed(self) -> None:
    """Wait until the stream is closed."""
    ...

  def get_extra_info(self, name: str, default: Any=None) -> Any:
    """
    Returns `self._transport.get_extra_info(name, default)`.
    """
    ...

  async def drain(self) -> None:
    """Flush the write buffer."""
    ...

  async def start_tls(self, sslcontext: ssl.SSLContext, *, server_hostname: str | None=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None) -> None:
    """Upgrade an existing stream-based connection to TLS."""
    ...

  async def start_tls(self, sslcontext: ssl.SSLContext, *, server_hostname: str | None=None, ssl_handshake_timeout: float | None=None) -> None:
    """Upgrade an existing stream-based connection to TLS."""
    ...

class StreamReader:
  """
  Represents a reader object that provides APIs to read data from the IO stream. As an `asynchronous iterable`, the object supports the `async for` statement.
  """

  def exception(self) -> Exception | None:
    """
    Returns `self._exception`.
    """
    ...

  def set_exception(self, exc: Exception) -> None:
    """
    Set exception for `StreamReader`.
    """
    ...

  def set_transport(self, transport: transports.BaseTransport) -> None:
    """
    Set transport for `StreamReader`.
    """
    ...

  def feed_eof(self) -> None:
    """
    Acknowledge the EOF.
    """
    ...

  def at_eof(self) -> bool:
    """
    Return True if the buffer is empty and 'feed_eof' was called.
    """
    ...

  def feed_data(self, data: Iterable[SupportsIndex]) -> None:
    """
    Feed data for `StreamReader`. For a `StreamReader` instance, call `obj.feed_data(data)`.
    """
    ...

  async def readline(self) -> bytes:
    """Call `await obj.readline()` on a `StreamReader` instance. The annotated result is `bytes`."""
    ...

  async def readuntil(self, separator: _ReaduntilBuffer | tuple[_ReaduntilBuffer, ...]=b'\n') -> bytes:
    """Read data from the stream until ``separator`` is found."""
    ...

  async def readuntil(self, separator: _ReaduntilBuffer=b'\n') -> bytes:
    """Read data from the stream until ``separator`` is found."""
    ...

  async def read(self, n: int=-1) -> bytes:
    """Read up to `n` bytes from the stream."""
    ...

  async def readexactly(self, n: int) -> bytes:
    """Read exactly `n` bytes."""
    ...
