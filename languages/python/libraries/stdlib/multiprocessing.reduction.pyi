"""
Import `multiprocessing.reduction` for reduction support. Its public interface includes `ForkingPickler`, `dump`, `duplicate` and `steal_handle`.
"""

HAVE_SEND_HANDLE: bool
"""
Reference `multiprocessing.reduction.HAVE_SEND_HANDLE` by name instead of assuming a particular numeric value. Check availability with `hasattr(multiprocessing.reduction, 'HAVE_SEND_HANDLE')` on other platforms.
"""

class ForkingPickler:
  """
  Pickler subclass used by multiprocessing.
  """

  dispatch_table: _DispatchTableType
  """
  Read `value.dispatch_table` on a `ForkingPickler` instance. The annotated type is `_DispatchTableType`.
  """

  def register(self, type: Type, reduce: Callable[[Any], _ReducedType]) -> None:
    """
    Register a reduce function for a type.
    """
    ...

  def dumps(self, obj: Any, protocol: int | None=None) -> memoryview:
    """
    Dumps for `ForkingPickler`. For a `ForkingPickler` instance, call `obj.dumps(obj, protocol)`.
    """
    ...

  loads: pickle.loads
  """
  Declared as `loads = pickle.loads`.
  """

register: ForkingPickler.register
"""
Declared as `register = ForkingPickler.register`.
"""

def dump(obj: Any, file: SupportsWrite[bytes], protocol: int | None=None) -> None:
  """
  Replacement for pickle.dump() using ForkingPickler.
  """
  ...

def duplicate(handle: int, target_process: int | None=None, inheritable: bool=False, *, source_process: int | None=None) -> int:
  """
  Duplicate using `reduction`. The result is returned as `int`.
  """
  ...

def steal_handle(source_pid: int, handle: int) -> int:
  """
  Steal handle for `reduction`. For a `reduction` instance, call `obj.steal_handle(source_pid, handle)`.
  """
  ...

def send_handle(conn: connection.PipeConnection[DupHandle, Any], handle: int, destination_pid: int) -> None:
  """
  Send a handle over a local connection.
  """
  ...

def recv_handle(conn: connection.PipeConnection[Any, DupHandle]) -> int:
  """
  Receive a handle over a local connection.
  """
  ...

class DupHandle:
  """
  Represents dup handle in `multiprocessing.reduction`. Pass to `reduction.send_handle()` and `reduction.recv_handle()`.
  """

  def detach(self) -> int:
    """
    Detach using `DupHandle`. The result is returned as `int`.
    """
    ...

ACKNOWLEDGE: bool
"""
Reference `multiprocessing.reduction.ACKNOWLEDGE` by name instead of assuming a particular numeric value. Check availability with `hasattr(multiprocessing.reduction, 'ACKNOWLEDGE')` on other platforms.
"""

def recvfds(sock: socket, size: int) -> list[int]:
  """
  Receive an array of fds over an AF_UNIX socket.
  """
  ...

def send_handle(conn: HasFileno, handle: int, destination_pid: Unused) -> None:
  """
  Send a handle over a local connection.
  """
  ...

def recv_handle(conn: HasFileno) -> int:
  """
  Receive a handle over a local connection.
  """
  ...

def sendfds(sock: socket, fds: list[int]) -> None:
  """
  Send an array of fds over an AF_UNIX socket.
  """
  ...

def DupFd(fd: int) -> popen_forkserver._DupFd | popen_spawn_posix._DupFd | resource_sharer.DupFd:
  """
  Return a wrapper for an fd.
  """
  ...

class AbstractReducer:
  """
  Abstract base class for use in implementing a Reduction class suitable for use in replacing the standard reduction mechanism used in multiprocessing.
  """

  ForkingPickler: _ForkingPickler
  """
  Declared as `ForkingPickler = _ForkingPickler`.
  """

  register: _register
  """
  Declared as `register = _register`.
  """

  dump: _dump
  """
  Declared as `dump = _dump`.
  """

  send_handle: _send_handle
  """
  Declared as `send_handle = _send_handle`.
  """

  recv_handle: _recv_handle
  """
  Declared as `recv_handle = _recv_handle`.
  """

  steal_handle: _steal_handle
  """
  Declared as `steal_handle = _steal_handle`.
  """

  duplicate: _duplicate
  """
  Declared as `duplicate = _duplicate`.
  """

  DupHandle: _DupHandle
  """
  Declared as `DupHandle = _DupHandle`.
  """

  sendfds: _sendfds
  """
  Declared as `sendfds = _sendfds`.
  """

  recvfds: _recvfds
  """
  Declared as `recvfds = _recvfds`.
  """

  DupFd: _DupFd
  """
  Declared as `DupFd = _DupFd`.
  """
