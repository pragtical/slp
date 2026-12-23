"""
Import `multiprocessing.connection` for connection support. Its public interface includes `Connection`, `PipeConnection`, `Listener` and `deliver_challenge`.
"""

class Connection:
  """
  Connection class based on an arbitrary file descriptor (Unix only), or a socket handle (Windows).
  """

class PipeConnection:
  """
  Represents pipe connection in `multiprocessing.connection`. Pass to `reduction.send_handle()` and `reduction.recv_handle()`.
  """

class Listener:
  """
  Returns a listener object.
  """

  def accept(self) -> Connection[Incomplete, Incomplete]:
    """
    Accept a connection on the bound socket or named pipe of `self`.
    """
    ...

  def accept(self) -> Connection[Incomplete, Incomplete] | PipeConnection[Incomplete, Incomplete]:
    """
    Accept a connection on the bound socket or named pipe of `self`.
    """
    ...

  def close(self) -> None:
    """
    Close the bound socket or named pipe of `self`.
    """
    ...

  address: _Address
  """
  The address which is being used by the Listener object.
  """

  last_accepted: _Address | None
  """
  The address from which the last accepted connection came.  If this is unavailable then it is `None`.
  """

def deliver_challenge(connection: _ConnectionBase[Any, Any], authkey: bytes, digest_name: str='sha256') -> None:
  """
  Send a randomly generated message to the other end of the connection and wait for a reply.
  """
  ...

def deliver_challenge(connection: _ConnectionBase[Any, Any], authkey: bytes) -> None:
  """
  Send a randomly generated message to the other end of the connection and wait for a reply.
  """
  ...

def answer_challenge(connection: _ConnectionBase[Any, Any], authkey: bytes) -> None:
  """
  Receive a message, calculate the digest of the message using *authkey* as the key, and then send the digest back.
  """
  ...

def wait(object_list: Iterable[_ConnectionBase[_SendT_contra, _RecvT_co] | socket.socket | int], timeout: float | None=None) -> list[_ConnectionBase[_SendT_contra, _RecvT_co] | socket.socket | int]:
  """
  Wait till an object in *object_list* is ready.  Returns the list of those objects in *object_list* which are ready.  If *timeout* is a float then the call blocks for at most that many seconds.  If *timeout* is `None` then it will block for an unlimited period. A negative timeout is equivalent to a zero timeout.
  """
  ...

def Client(address: _Address, family: str | None=None, authkey: bytes | None=None) -> Connection[Any, Any]:
  """
  Returns a connection to the address of a `Listener`
  """
  ...

def Client(address: _Address, family: str | None=None, authkey: bytes | None=None) -> Connection[Any, Any] | PipeConnection[Any, Any]:
  """
  Returns a connection to the address of a `Listener`
  """
  ...

def Pipe(duplex: bool=True) -> tuple[Connection[Any, Any], Connection[Any, Any]]:
  """
  Returns pair of connection objects at either end of a pipe
  """
  ...

def Pipe(duplex: bool=True) -> tuple[PipeConnection[Any, Any], PipeConnection[Any, Any]]:
  """
  Returns pair of connection objects at either end of a pipe
  """
  ...
