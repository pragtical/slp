"""
Abstract Protocol base classes.
"""

class BaseProtocol:
  """
  Common base class for protocol interfaces.
  """

  def connection_made(self, transport: transports.BaseTransport) -> None:
    """
    Called when a connection is made.
    """
    ...

  def connection_lost(self, exc: Exception | None) -> None:
    """
    Called when the connection is lost or closed.
    """
    ...

  def pause_writing(self) -> None:
    """
    Called when the transport's buffer goes over the high-water mark.
    """
    ...

  def resume_writing(self) -> None:
    """
    Called when the transport's buffer drains below the low-water mark.
    """
    ...

class Protocol(BaseProtocol):
  """
  Interface for stream protocol.
  """

  def data_received(self, data: bytes) -> None:
    """
    Called when some data is received.
    """
    ...

  def eof_received(self) -> bool | None:
    """
    Called when the other end calls write_eof() or equivalent.
    """
    ...

class BufferedProtocol(BaseProtocol):
  """
  Interface for stream protocol with manual buffer control.
  """

  def get_buffer(self, sizehint: int) -> ReadableBuffer:
    """
    Called to allocate a new receive buffer.
    """
    ...

  def buffer_updated(self, nbytes: int) -> None:
    """
    Called when the buffer was updated with the received data.
    """
    ...

  def eof_received(self) -> bool | None:
    """
    Called when the other end calls write_eof() or equivalent.
    """
    ...

class DatagramProtocol(BaseProtocol):
  """
  Interface for datagram protocol.
  """

  def connection_made(self, transport: transports.DatagramTransport) -> None:
    """
    Called when a connection is made.
    """
    ...

  def datagram_received(self, data: bytes, addr: tuple[str | Any, int]) -> None:
    """
    Called when some datagram is received.
    """
    ...

  def error_received(self, exc: Exception) -> None:
    """
    Called when a send or receive operation raises an OSError.
    """
    ...

class SubprocessProtocol(BaseProtocol):
  """
  Interface for protocol for subprocess calls.
  """

  def pipe_data_received(self, fd: int, data: bytes) -> None:
    """
    Called when the subprocess writes data into stdout/stderr pipe.
    """
    ...

  def pipe_connection_lost(self, fd: int, exc: Exception | None) -> None:
    """
    Called when a file descriptor associated with the child process is closed.
    """
    ...

  def process_exited(self) -> None:
    """
    Called when subprocess has exited.
    """
    ...
