"""
Event loop and event loop policy.
"""

class Handle:
  """
  Object returned by callback registration methods.
  """

  def cancel(self) -> None:
    """
    Cancel the callback. If the callback has already been canceled or executed, this method has no effect.
    """
    ...

  def cancelled(self) -> bool:
    """
    Returns `self._cancelled`.
    """
    ...

  def get_context(self) -> Context:
    """
    Returns `self._context`.
    """
    ...

class TimerHandle(Handle):
  """
  Object returned by timed callback registration methods.
  """

  def when(self) -> float:
    """
    Return a scheduled callback time.
    """
    ...

class AbstractServer:
  """
  Abstract server returned by create_server().
  """

  def close(self) -> None:
    """
    Stop serving. This leaves existing connections open.
    """
    ...

  def close_clients(self) -> None:
    """
    Close all active connections.
    """
    ...

  def abort_clients(self) -> None:
    """
    Close all active connections immediately.
    """
    ...

  def get_loop(self) -> AbstractEventLoop:
    """
    Get the event loop the Server object is attached to.
    """
    ...

  def is_serving(self) -> bool:
    """
    Return True if the server is accepting connections.
    """
    ...

  async def start_serving(self) -> None:
    """Start accepting connections."""
    ...

  async def serve_forever(self) -> None:
    """Start accepting connections until the coroutine is cancelled."""
    ...

  async def wait_closed(self) -> None:
    """Coroutine to wait until service is closed."""
    ...

class AbstractEventLoop:
  """
  Abstract event loop.
  """

  slow_callback_duration: float
  """
  This attribute can be used to set the minimum execution duration in seconds that is considered "slow". When debug mode is enabled, "slow" callbacks are logged.
  """

  def run_forever(self) -> None:
    """
    Run the event loop until stop() is called.
    """
    ...

  def run_until_complete(self, future: _AwaitableLike[_T]) -> _T:
    """
    Run the event loop until a Future is done.
    """
    ...

  def stop(self) -> None:
    """
    Stop the event loop as soon as reasonable.
    """
    ...

  def is_running(self) -> bool:
    """
    Return whether the event loop is currently running.
    """
    ...

  def is_closed(self) -> bool:
    """
    Returns True if the event loop was closed.
    """
    ...

  def close(self) -> None:
    """
    Close the loop.
    """
    ...

  async def shutdown_asyncgens(self) -> None:
    """Shutdown all active asynchronous generators."""
    ...

  def call_soon(self, callback: Callable[[Unpack[_Ts]], object], *args: Unpack[_Ts], context: Context | None=None) -> Handle:
    """
    Returns `self.call_later(0, callback, *args, context=context)`.
    """
    ...

  def call_later(self, delay: float, callback: Callable[[Unpack[_Ts]], object], *args: Unpack[_Ts], context: Context | None=None) -> TimerHandle:
    """
    Schedule *callback* to be called after the given *delay* number of seconds (can be either an int or a float).
    """
    ...

  def call_at(self, when: float, callback: Callable[[Unpack[_Ts]], object], *args: Unpack[_Ts], context: Context | None=None) -> TimerHandle:
    """
    Schedule *callback* to be called at the given absolute timestamp *when* (an int or a float), using the same time reference as `loop.time`.
    """
    ...

  def time(self) -> float:
    """
    Return the current time, as a `float` value, according to the event loop's internal monotonic clock.
    """
    ...

  def create_future(self) -> Future[Any]:
    """
    Create an `asyncio.Future` object attached to the event loop.
    """
    ...

  def create_task(self, coro: _CoroutineLike[_T], *, name: str | None=None, context: Context | None=None, eager_start: bool | None=None) -> Task[_T]:
    """
    Schedule the execution of `coroutine` *coro*. Return a `Task` object.
    """
    ...

  def create_task(self, coro: _CoroutineLike[_T], *, name: str | None=None, context: Context | None=None) -> Task[_T]:
    """
    Schedule the execution of `coroutine` *coro*. Return a `Task` object.
    """
    ...

  def create_task(self, coro: _CoroutineLike[_T], *, name: str | None=None) -> Task[_T]:
    """
    Schedule the execution of `coroutine` *coro*. Return a `Task` object.
    """
    ...

  def set_task_factory(self, factory: _TaskFactory | None) -> None:
    """
    Set a task factory that will be used by `loop.create_task`.
    """
    ...

  def get_task_factory(self) -> _TaskFactory | None:
    """
    Return a task factory or `None` if the default one is in use.
    """
    ...

  def call_soon_threadsafe(self, callback: Callable[[Unpack[_Ts]], object], *args: Unpack[_Ts], context: Context | None=None) -> Handle:
    """
    A thread-safe variant of `call_soon`. When scheduling callbacks from another thread, this function *must* be used, since `call_soon` is not thread-safe.
    """
    ...

  def run_in_executor(self, executor: Executor | None, func: Callable[[Unpack[_Ts]], _T], *args: Unpack[_Ts]) -> Future[_T]:
    """
    Arrange for *func* to be called in the specified executor passing *args* as positional arguments.
    """
    ...

  def set_default_executor(self, executor: Executor) -> None:
    """
    Set *executor* as the default executor used by `run_in_executor`. *executor* must be an instance of `concurrent.futures.ThreadPoolExecutor`, which includes `concurrent.futures.InterpreterPoolExecutor`.
    """
    ...

  async def getaddrinfo(self, host: bytes | str | None, port: bytes | str | int | None, *, family: int=0, type: int=0, proto: int=0, flags: int=0) -> list[tuple[AddressFamily, SocketKind, int, str, tuple[str, int] | tuple[str, int, int, int] | tuple[int, bytes]]]:
    """Asynchronous version of `socket.getaddrinfo`."""
    ...

  async def getnameinfo(self, sockaddr: tuple[str, int] | tuple[str, int, int, int], flags: int=0) -> tuple[str, str]:
    """Asynchronous version of `socket.getnameinfo`."""
    ...

  async def create_connection(self, protocol_factory: Callable[[], _ProtocolT], host: str=..., port: int=..., *, ssl: _SSLContext=None, family: int=0, proto: int=0, flags: int=0, sock: None=None, local_addr: tuple[str, int] | None=None, server_hostname: str | None=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None, happy_eyeballs_delay: float | None=None, interleave: int | None=None) -> tuple[Transport, _ProtocolT]:
    """Open a streaming transport connection to a given address specified by *host* and *port*."""
    ...

  async def create_connection(self, protocol_factory: Callable[[], _ProtocolT], host: None=None, port: None=None, *, ssl: _SSLContext=None, family: int=0, proto: int=0, flags: int=0, sock: socket, local_addr: None=None, server_hostname: str | None=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None, happy_eyeballs_delay: float | None=None, interleave: int | None=None) -> tuple[Transport, _ProtocolT]:
    """Open a streaming transport connection to a given address specified by *host* and *port*."""
    ...

  async def create_connection(self, protocol_factory: Callable[[], _ProtocolT], host: str=..., port: int=..., *, ssl: _SSLContext=None, family: int=0, proto: int=0, flags: int=0, sock: None=None, local_addr: tuple[str, int] | None=None, server_hostname: str | None=None, ssl_handshake_timeout: float | None=None, happy_eyeballs_delay: float | None=None, interleave: int | None=None) -> tuple[Transport, _ProtocolT]:
    """Open a streaming transport connection to a given address specified by *host* and *port*."""
    ...

  async def create_connection(self, protocol_factory: Callable[[], _ProtocolT], host: None=None, port: None=None, *, ssl: _SSLContext=None, family: int=0, proto: int=0, flags: int=0, sock: socket, local_addr: None=None, server_hostname: str | None=None, ssl_handshake_timeout: float | None=None, happy_eyeballs_delay: float | None=None, interleave: int | None=None) -> tuple[Transport, _ProtocolT]:
    """Open a streaming transport connection to a given address specified by *host* and *port*."""
    ...

  async def create_server(self, protocol_factory: _ProtocolFactory, host: str | Sequence[str] | None=None, port: int=..., *, family: int=AddressFamily.AF_UNSPEC, flags: int=AddressInfo.AI_PASSIVE, sock: None=None, backlog: int=100, ssl: _SSLContext=None, reuse_address: bool | None=None, reuse_port: bool | None=None, keep_alive: bool | None=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None, start_serving: bool=True) -> Server:
    """A coroutine which creates a TCP server bound to host and port."""
    ...

  async def create_server(self, protocol_factory: _ProtocolFactory, host: None=None, port: None=None, *, family: int=AddressFamily.AF_UNSPEC, flags: int=AddressInfo.AI_PASSIVE, sock: socket=..., backlog: int=100, ssl: _SSLContext=None, reuse_address: bool | None=None, reuse_port: bool | None=None, keep_alive: bool | None=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None, start_serving: bool=True) -> Server:
    """A coroutine which creates a TCP server bound to host and port."""
    ...

  async def create_server(self, protocol_factory: _ProtocolFactory, host: str | Sequence[str] | None=None, port: int=..., *, family: int=AddressFamily.AF_UNSPEC, flags: int=AddressInfo.AI_PASSIVE, sock: None=None, backlog: int=100, ssl: _SSLContext=None, reuse_address: bool | None=None, reuse_port: bool | None=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None, start_serving: bool=True) -> Server:
    """A coroutine which creates a TCP server bound to host and port."""
    ...

  async def create_server(self, protocol_factory: _ProtocolFactory, host: None=None, port: None=None, *, family: int=AddressFamily.AF_UNSPEC, flags: int=AddressInfo.AI_PASSIVE, sock: socket=..., backlog: int=100, ssl: _SSLContext=None, reuse_address: bool | None=None, reuse_port: bool | None=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None, start_serving: bool=True) -> Server:
    """A coroutine which creates a TCP server bound to host and port."""
    ...

  async def create_server(self, protocol_factory: _ProtocolFactory, host: str | Sequence[str] | None=None, port: int=..., *, family: int=AddressFamily.AF_UNSPEC, flags: int=AddressInfo.AI_PASSIVE, sock: None=None, backlog: int=100, ssl: _SSLContext=None, reuse_address: bool | None=None, reuse_port: bool | None=None, ssl_handshake_timeout: float | None=None, start_serving: bool=True) -> Server:
    """A coroutine which creates a TCP server bound to host and port."""
    ...

  async def create_server(self, protocol_factory: _ProtocolFactory, host: None=None, port: None=None, *, family: int=AddressFamily.AF_UNSPEC, flags: int=AddressInfo.AI_PASSIVE, sock: socket=..., backlog: int=100, ssl: _SSLContext=None, reuse_address: bool | None=None, reuse_port: bool | None=None, ssl_handshake_timeout: float | None=None, start_serving: bool=True) -> Server:
    """A coroutine which creates a TCP server bound to host and port."""
    ...

  async def start_tls(self, transport: WriteTransport, protocol: BaseProtocol, sslcontext: ssl.SSLContext, *, server_side: bool=False, server_hostname: str | None=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None) -> Transport | None:
    """Upgrade a transport to TLS."""
    ...

  async def create_unix_server(self, protocol_factory: _ProtocolFactory, path: StrPath | None=None, *, sock: socket | None=None, backlog: int=100, ssl: _SSLContext=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None, start_serving: bool=True) -> Server:
    """A coroutine which creates a UNIX Domain Socket server."""
    ...

  async def start_tls(self, transport: BaseTransport, protocol: BaseProtocol, sslcontext: ssl.SSLContext, *, server_side: bool=False, server_hostname: str | None=None, ssl_handshake_timeout: float | None=None) -> Transport | None:
    """Upgrade a transport to TLS."""
    ...

  async def create_unix_server(self, protocol_factory: _ProtocolFactory, path: StrPath | None=None, *, sock: socket | None=None, backlog: int=100, ssl: _SSLContext=None, ssl_handshake_timeout: float | None=None, start_serving: bool=True) -> Server:
    """A coroutine which creates a UNIX Domain Socket server."""
    ...

  async def connect_accepted_socket(self, protocol_factory: Callable[[], _ProtocolT], sock: socket, *, ssl: _SSLContext=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None) -> tuple[Transport, _ProtocolT]:
    """Handle an accepted connection."""
    ...

  async def connect_accepted_socket(self, protocol_factory: Callable[[], _ProtocolT], sock: socket, *, ssl: _SSLContext=None, ssl_handshake_timeout: float | None=None) -> tuple[Transport, _ProtocolT]:
    """Handle an accepted connection."""
    ...

  async def create_unix_connection(self, protocol_factory: Callable[[], _ProtocolT], path: str | None=None, *, ssl: _SSLContext=None, sock: socket | None=None, server_hostname: str | None=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None) -> tuple[Transport, _ProtocolT]:
    """Create a Unix connection."""
    ...

  async def create_unix_connection(self, protocol_factory: Callable[[], _ProtocolT], path: str | None=None, *, ssl: _SSLContext=None, sock: socket | None=None, server_hostname: str | None=None, ssl_handshake_timeout: float | None=None) -> tuple[Transport, _ProtocolT]:
    """Create a Unix connection."""
    ...

  async def sock_sendfile(self, sock: socket, file: IO[bytes], offset: int=0, count: int | None=None, *, fallback: bool | None=None) -> int:
    """Send a file using high-performance `os.sendfile` if possible. Return the total number of bytes sent."""
    ...

  async def sendfile(self, transport: WriteTransport, file: IO[bytes], offset: int=0, count: int | None=None, *, fallback: bool=True) -> int:
    """Send a file through a transport."""
    ...

  async def create_datagram_endpoint(self, protocol_factory: Callable[[], _ProtocolT], local_addr: tuple[str, int] | str | None=None, remote_addr: tuple[str, int] | str | None=None, *, family: int=0, proto: int=0, flags: int=0, reuse_address: bool | None=None, reuse_port: bool | None=None, allow_broadcast: bool | None=None, sock: socket | None=None) -> tuple[DatagramTransport, _ProtocolT]:
    """A coroutine which creates a datagram endpoint."""
    ...

  async def connect_read_pipe(self, protocol_factory: Callable[[], _ProtocolT], pipe: Any) -> tuple[ReadTransport, _ProtocolT]:
    """Register read pipe in event loop. Set the pipe to non-blocking mode."""
    ...

  async def connect_write_pipe(self, protocol_factory: Callable[[], _ProtocolT], pipe: Any) -> tuple[WriteTransport, _ProtocolT]:
    """Register write pipe in event loop."""
    ...

  async def subprocess_shell(self, protocol_factory: Callable[[], _ProtocolT], cmd: bytes | str, *, stdin: int | IO[Any] | None=-1, stdout: int | IO[Any] | None=-1, stderr: int | IO[Any] | None=-1, universal_newlines: Literal[False]=False, shell: Literal[True]=True, bufsize: Literal[0]=0, encoding: None=None, errors: None=None, text: Literal[False] | None=None, **kwargs: Any) -> tuple[SubprocessTransport, _ProtocolT]:
    """Create a subprocess from *cmd*, which can be a `str` or a"""
    ...

  async def subprocess_exec(self, protocol_factory: Callable[[], _ProtocolT], program: Any, *args: Any, stdin: int | IO[Any] | None=-1, stdout: int | IO[Any] | None=-1, stderr: int | IO[Any] | None=-1, universal_newlines: Literal[False]=False, shell: Literal[False]=False, bufsize: Literal[0]=0, encoding: None=None, errors: None=None, **kwargs: Any) -> tuple[SubprocessTransport, _ProtocolT]:
    """Create a subprocess from one or more string arguments specified by *args*."""
    ...

  def add_reader(self, fd: FileDescriptorLike, callback: Callable[[Unpack[_Ts]], Any], *args: Unpack[_Ts]) -> None:
    """
    Start monitoring the *fd* file descriptor for read availability and invoke *callback* with the specified arguments once *fd* is available for reading.
    """
    ...

  def remove_reader(self, fd: FileDescriptorLike) -> bool:
    """
    Stop monitoring the *fd* file descriptor for read availability. Returns `True` if *fd* was previously being monitored for reads.
    """
    ...

  def add_writer(self, fd: FileDescriptorLike, callback: Callable[[Unpack[_Ts]], Any], *args: Unpack[_Ts]) -> None:
    """
    Start monitoring the *fd* file descriptor for write availability and invoke *callback* with the specified arguments *args* once *fd* is available for writing.
    """
    ...

  def remove_writer(self, fd: FileDescriptorLike) -> bool:
    """
    Stop monitoring the *fd* file descriptor for write availability. Returns `True` if *fd* was previously being monitored for writes.
    """
    ...

  async def sock_recv(self, sock: socket, nbytes: int) -> bytes:
    """Receive up to *nbytes* from *sock*.  Asynchronous version of"""
    ...

  async def sock_recv_into(self, sock: socket, buf: WriteableBuffer) -> int:
    """Receive data from *sock* into the *buf* buffer.  Modeled after the blocking"""
    ...

  async def sock_sendall(self, sock: socket, data: ReadableBuffer) -> None:
    """Send *data* to the *sock* socket. Asynchronous version of"""
    ...

  async def sock_connect(self, sock: socket, address: _Address) -> None:
    """Connect *sock* to a remote socket at *address*."""
    ...

  async def sock_accept(self, sock: socket) -> tuple[socket, _RetAddress]:
    """Accept a connection.  Modeled after the blocking"""
    ...

  async def sock_recvfrom(self, sock: socket, bufsize: int) -> tuple[bytes, _RetAddress]:
    """Receive a datagram of up to *bufsize* from *sock*.  Asynchronous version of"""
    ...

  async def sock_recvfrom_into(self, sock: socket, buf: WriteableBuffer, nbytes: int=0) -> tuple[int, _RetAddress]:
    """Receive a datagram of up to *nbytes* from *sock* into *buf*. Asynchronous version of"""
    ...

  async def sock_sendto(self, sock: socket, data: ReadableBuffer, address: _Address) -> int:
    """Send a datagram from *sock* to *address*. Asynchronous version of"""
    ...

  def add_signal_handler(self, sig: int, callback: Callable[[Unpack[_Ts]], object], *args: Unpack[_Ts]) -> None:
    """
    Set *callback* as the handler for the *signum* signal, passing *args* as positional arguments.
    """
    ...

  def remove_signal_handler(self, sig: int) -> bool:
    """
    Remove the handler for the *sig* signal.
    """
    ...

  def set_exception_handler(self, handler: _ExceptionHandler | None) -> None:
    """
    Set *handler* as the new event loop exception handler.
    """
    ...

  def get_exception_handler(self) -> _ExceptionHandler | None:
    """
    Return the current exception handler, or `None` if no custom exception handler was set.
    """
    ...

  def default_exception_handler(self, context: _Context) -> None:
    """
    Default exception handler.
    """
    ...

  def call_exception_handler(self, context: _Context) -> None:
    """
    Call the current event loop exception handler.
    """
    ...

  def get_debug(self) -> bool:
    """
    Get the debug mode (`bool`) of the event loop.
    """
    ...

  def set_debug(self, enabled: bool) -> None:
    """
    Set the debug mode of the event loop.
    """
    ...

  async def shutdown_default_executor(self) -> None:
    """Schedule the shutdown of the default executor."""
    ...

AbstractEventLoopPolicy: _AbstractEventLoopPolicy
"""
Declared as `AbstractEventLoopPolicy = _AbstractEventLoopPolicy`.
"""

class BaseDefaultEventLoopPolicy:
  """
  Use `asyncio.events.BaseDefaultEventLoopPolicy` in annotations or in `isinstance(value, asyncio.events.BaseDefaultEventLoopPolicy)` for runtime classes.
  """

  def get_event_loop(self) -> AbstractEventLoop:
    """
    Get the event loop for the current context.
    """
    ...

  def set_event_loop(self, loop: AbstractEventLoop | None) -> None:
    """
    Set the event loop.
    """
    ...

  def new_event_loop(self) -> AbstractEventLoop:
    """
    Create a new event loop.
    """
    ...

  def get_child_watcher(self) -> AbstractChildWatcher:
    """
    Call `obj.get_child_watcher()` on a `BaseDefaultEventLoopPolicy` instance. The annotated result is `AbstractChildWatcher`.
    """
    ...

  def set_child_watcher(self, watcher: AbstractChildWatcher) -> None:
    """
    Call `obj.set_child_watcher(watcher)` on a `BaseDefaultEventLoopPolicy` instance. The operation returns no value.
    """
    ...

def get_event_loop_policy() -> _AbstractEventLoopPolicy:
  """
  Get the current event loop policy.
  """
  ...

def set_event_loop_policy(policy: _AbstractEventLoopPolicy | None) -> None:
  """
  Set the current event loop policy.
  """
  ...

def set_event_loop(loop: AbstractEventLoop | None) -> None:
  """
  Equivalent to calling get_event_loop_policy().set_event_loop(loop).
  """
  ...

def new_event_loop() -> AbstractEventLoop:
  """
  Equivalent to calling get_event_loop_policy().new_event_loop().
  """
  ...

def get_child_watcher() -> AbstractChildWatcher:
  """
  Equivalent to calling get_event_loop_policy().get_child_watcher().
  """
  ...

def set_child_watcher(watcher: AbstractChildWatcher) -> None:
  """
  Equivalent to calling get_event_loop_policy().set_child_watcher(watcher).
  """
  ...

def get_event_loop() -> AbstractEventLoop:
  """
  Return an asyncio event loop.
  """
  ...

def get_running_loop() -> AbstractEventLoop:
  """
  Return the running event loop.  Raise a RuntimeError if there is none.
  """
  ...
