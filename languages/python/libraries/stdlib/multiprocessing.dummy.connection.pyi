"""
Import `multiprocessing.dummy.connection` for connection support. Its public interface includes `Connection`, `Listener`, `Client` and `Pipe`.
"""

families: list[None]
"""
Access `multiprocessing.dummy.connection.families` as a `list[None]` value after importing `multiprocessing.dummy.connection`.
"""

class Connection:
  """
  Send an object to the other end of the connection which should be read using `recv`.
  """

  recv: Any
  """
  Read `value.recv` on a `Connection` instance. The annotated type is `Any`.
  """

  recv_bytes: Any
  """
  Read `value.recv_bytes` on a `Connection` instance. The annotated type is `Any`.
  """

  send: Any
  """
  Read `value.send` on a `Connection` instance. The annotated type is `Any`.
  """

  send_bytes: Any
  """
  Read `value.send_bytes` on a `Connection` instance. The annotated type is `Any`.
  """

  def close(self) -> None:
    """
    Finish using `Connection` and release the resources associated with this instance.
    """
    ...

  def poll(self, timeout: float=0.0) -> bool:
    """
    Return whether there is any data available to be read.
    """
    ...

class Listener:
  """
  A wrapper for a bound socket or Windows named pipe which is 'listening' for connections.
  """

  address: Queue[Any] | None
  """
  Returns `self._backlog_queue`.
  """

  def accept(self) -> Connection:
    """
    Returns `Connection(*self._backlog_queue.get())`.
    """
    ...

  def close(self) -> None:
    """
    Finish using `Listener` and release the resources associated with this instance.
    """
    ...

def Client(address: _Address) -> Connection:
  """
  Attempt to set up a connection to the listener which is using address *address*, returning a `Connection`.
  """
  ...

def Pipe(duplex: bool=True) -> tuple[Connection, Connection]:
  """
  Returns a pair `(conn1, conn2)` of `multiprocessing.connection.Connection` objects representing the ends of a pipe.
  """
  ...
