"""
Selector and proactor event loops for Windows.
"""

NULL: int
"""
Declared as `NULL = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

INFINITE: Any
"""
Declared as `INFINITE = 0xFFFFFFFF`. Use the symbolic name because values can differ between platforms or releases.
"""

ERROR_CONNECTION_REFUSED: int
"""
Declared as `ERROR_CONNECTION_REFUSED = 1225`. Use the symbolic name because values can differ between platforms or releases.
"""

ERROR_CONNECTION_ABORTED: int
"""
Declared as `ERROR_CONNECTION_ABORTED = 1236`. Use the symbolic name because values can differ between platforms or releases.
"""

CONNECT_PIPE_INIT_DELAY: float
"""
Reference `asyncio.windows_events.CONNECT_PIPE_INIT_DELAY` by name instead of assuming a particular numeric value. Check availability with `hasattr(asyncio.windows_events, 'CONNECT_PIPE_INIT_DELAY')` on other platforms.
"""

CONNECT_PIPE_MAX_DELAY: float
"""
Reference `asyncio.windows_events.CONNECT_PIPE_MAX_DELAY` by name instead of assuming a particular numeric value. Check availability with `hasattr(asyncio.windows_events, 'CONNECT_PIPE_MAX_DELAY')` on other platforms.
"""

class PipeServer:
  """
  Class representing a pipe server.
  """

  def closed(self) -> bool:
    """
    Returns `self._address is None`.
    """
    ...

  def close(self) -> None:
    """
    Finish using `PipeServer` and release the resources associated with this instance.
    """
    ...

class ProactorEventLoop:
  """
  Windows version of proactor event loop using IOCP.
  """

  async def create_pipe_connection(self, protocol_factory: Callable[[], streams.StreamReaderProtocol], address: str) -> tuple[proactor_events._ProactorDuplexPipeTransport, streams.StreamReaderProtocol]:
    """Call `await obj.create_pipe_connection(protocol_factory, address)` on a `ProactorEventLoop` instance. The annotated result is `tuple[proactor_events._ProactorDuplexPipeTransport, streams.StreamReaderProtocol]`."""
    ...

  async def start_serving_pipe(self, protocol_factory: Callable[[], streams.StreamReaderProtocol], address: str) -> list[PipeServer]:
    """Call `await obj.start_serving_pipe(protocol_factory, address)` on a `ProactorEventLoop` instance. The annotated result is `list[PipeServer]`."""
    ...

class IocpProactor:
  """
  Proactor implementation using IOCP.
  """

  def set_loop(self, loop: events.AbstractEventLoop) -> None:
    """
    Set loop for `IocpProactor`.
    """
    ...

  def select(self, timeout: int | None=None) -> list[futures.Future[Any]]:
    """
    Select for `IocpProactor`. For a `IocpProactor` instance, call `obj.select(timeout)`.
    """
    ...

  def recv(self, conn: socket.socket, nbytes: int, flags: int=0) -> futures.Future[bytes]:
    """
    Submit a Windows overlapped `recv` operation. Await the returned future before reusing buffers or closing the handle.
    """
    ...

  def recv_into(self, conn: socket.socket, buf: WriteableBuffer, flags: int=0) -> futures.Future[Any]:
    """
    Submit a Windows overlapped `recv_into` operation. Await the returned future before reusing buffers or closing the handle.
    """
    ...

  def recvfrom(self, conn: socket.socket, nbytes: int, flags: int=0) -> futures.Future[tuple[bytes, socket._RetAddress]]:
    """
    Submit a Windows overlapped `recvfrom` operation. Await the returned future before reusing buffers or closing the handle.
    """
    ...

  def sendto(self, conn: socket.socket, buf: ReadableBuffer, flags: int=0, addr: socket._Address | None=None) -> futures.Future[int]:
    """
    Send the *data* bytes to the remote peer given by *addr* (a transport-dependent target address). If *addr* is `None`, the data is sent to the target address given on transport creation.
    """
    ...

  def send(self, conn: socket.socket, buf: WriteableBuffer, flags: int=0) -> futures.Future[Any]:
    """
    Submit a Windows overlapped `send` operation. Await the returned future before reusing buffers or closing the handle.
    """
    ...

  def accept(self, listener: socket.socket) -> futures.Future[Any]:
    """
    Submit a Windows overlapped `accept` operation. Await the returned future before reusing buffers or closing the handle.
    """
    ...

  def connect(self, conn: socket.socket, address: tuple[Incomplete, Incomplete] | tuple[Incomplete, Incomplete, Incomplete, Incomplete]) -> futures.Future[Any]:
    """
    Submit a Windows overlapped `connect` operation. Await the returned future before reusing buffers or closing the handle.
    """
    ...

  def sendfile(self, sock: socket.socket, file: IO[bytes], offset: int, count: int) -> futures.Future[Any]:
    """
    Send a file through a transport.
    """
    ...

  def accept_pipe(self, pipe: socket.socket) -> futures.Future[Any]:
    """
    Submit a Windows overlapped `accept_pipe` operation. Await the returned future before reusing buffers or closing the handle.
    """
    ...

  async def connect_pipe(self, address: str) -> windows_utils.PipeHandle:
    """Call `await obj.connect_pipe(address)` on a `IocpProactor` instance. The annotated result is `windows_utils.PipeHandle`."""
    ...

  def wait_for_handle(self, handle: windows_utils.PipeHandle, timeout: int | None=None) -> bool:
    """
    Wait for a handle.
    """
    ...

  def close(self) -> None:
    """
    Finish using `IocpProactor` and release the resources associated with this instance.
    """
    ...

  def recvfrom_into(self, conn: socket.socket, buf: WriteableBuffer, flags: int=0) -> futures.Future[tuple[int, socket._RetAddress]]:
    """
    Submit a Windows overlapped `recvfrom_into` operation. Await the returned future before reusing buffers or closing the handle.
    """
    ...

SelectorEventLoop: _WindowsSelectorEventLoop
"""
Declared as `SelectorEventLoop = _WindowsSelectorEventLoop`.
"""

class WindowsSelectorEventLoopPolicy:
  """
  An alternative event loop policy that uses the `SelectorEventLoop` event loop implementation.
  """

  def get_child_watcher(self) -> NoReturn:
    """
    Get the watcher for child processes.
    """
    ...

  def set_child_watcher(self, watcher: Any) -> NoReturn:
    """
    Set the watcher for child processes.
    """
    ...

class WindowsProactorEventLoopPolicy:
  """
  An alternative event loop policy that uses the `ProactorEventLoop` event loop implementation.
  """

  def get_child_watcher(self) -> NoReturn:
    """
    Get the watcher for child processes.
    """
    ...

  def set_child_watcher(self, watcher: Any) -> NoReturn:
    """
    Set the watcher for child processes.
    """
    ...

DefaultEventLoopPolicy: WindowsProactorEventLoopPolicy
"""
Declared as `DefaultEventLoopPolicy = WindowsProactorEventLoopPolicy`.
"""

EventLoop: ProactorEventLoop
"""
Declared as `EventLoop = ProactorEventLoop`.
"""
