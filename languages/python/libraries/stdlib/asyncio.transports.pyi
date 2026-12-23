"""
Abstract Transport class.
"""

class BaseTransport:
  """
  Base class for transports.
  """

  def get_extra_info(self, name: str, default: Any=None) -> Any:
    """
    Get optional transport information.
    """
    ...

  def is_closing(self) -> bool:
    """
    Return True if the transport is closing or closed.
    """
    ...

  def close(self) -> None:
    """
    Close the transport.
    """
    ...

  def set_protocol(self, protocol: BaseProtocol) -> None:
    """
    Set a new protocol.
    """
    ...

  def get_protocol(self) -> BaseProtocol:
    """
    Return the current protocol.
    """
    ...

class ReadTransport(BaseTransport):
  """
  Interface for read-only transports.
  """

  def is_reading(self) -> bool:
    """
    Return True if the transport is receiving.
    """
    ...

  def pause_reading(self) -> None:
    """
    Pause the receiving end.
    """
    ...

  def resume_reading(self) -> None:
    """
    Resume the receiving end.
    """
    ...

class WriteTransport(BaseTransport):
  """
  Interface for write-only transports.
  """

  def set_write_buffer_limits(self, high: int | None=None, low: int | None=None) -> None:
    """
    Set the high- and low-water limits for write flow control.
    """
    ...

  def get_write_buffer_size(self) -> int:
    """
    Return the current size of the write buffer.
    """
    ...

  def get_write_buffer_limits(self) -> tuple[int, int]:
    """
    Get the high and low watermarks for write flow control. Return a tuple (low, high) where low and high are positive number of bytes.
    """
    ...

  def write(self, data: bytes | bytearray | memoryview[Any]) -> None:
    """
    Write some data bytes to the transport.
    """
    ...

  def writelines(self, list_of_data: Iterable[bytes | bytearray | memoryview[Any]]) -> None:
    """
    Write a list (or any iterable) of data bytes to the transport.
    """
    ...

  def write_eof(self) -> None:
    """
    Close the write end after flushing buffered data.
    """
    ...

  def can_write_eof(self) -> bool:
    """
    Return True if this transport supports write_eof(), False if not.
    """
    ...

  def abort(self) -> None:
    """
    Close the transport immediately.
    """
    ...

class Transport(ReadTransport, WriteTransport):
  """
  Interface representing a bidirectional transport.
  """

class DatagramTransport(BaseTransport):
  """
  Interface for datagram (UDP) transports.
  """

  def sendto(self, data: bytes | bytearray | memoryview, addr: _Address | None=None) -> None:
    """
    Send data to the transport.
    """
    ...

  def abort(self) -> None:
    """
    Close the transport immediately.
    """
    ...

class SubprocessTransport(BaseTransport):
  """
  An abstraction to represent a connection between a parent and its child OS process.
  """

  def get_pid(self) -> int:
    """
    Get subprocess id.
    """
    ...

  def get_returncode(self) -> int | None:
    """
    Get subprocess returncode.
    """
    ...

  def get_pipe_transport(self, fd: int) -> BaseTransport | None:
    """
    Get transport for pipe with number fd.
    """
    ...

  def send_signal(self, signal: int) -> None:
    """
    Send signal to subprocess.
    """
    ...

  def terminate(self) -> None:
    """
    Stop the subprocess.
    """
    ...

  def kill(self) -> None:
    """
    Kill the subprocess.
    """
    ...
