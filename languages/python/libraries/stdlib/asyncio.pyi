"""
Asynchronous I/O.
"""

AbstractEventLoopPolicy: _AbstractEventLoopPolicy
"""
Declared as `AbstractEventLoopPolicy = _AbstractEventLoopPolicy`.
"""

DefaultEventLoopPolicy: _DefaultEventLoopPolicy
"""
Declared as `DefaultEventLoopPolicy = _DefaultEventLoopPolicy`.
"""

WindowsProactorEventLoopPolicy: _WindowsProactorEventLoopPolicy
"""
Declared as `WindowsProactorEventLoopPolicy = _WindowsProactorEventLoopPolicy`.
"""

WindowsSelectorEventLoopPolicy: _WindowsSelectorEventLoopPolicy
"""
Declared as `WindowsSelectorEventLoopPolicy = _WindowsSelectorEventLoopPolicy`.
"""

DefaultEventLoopPolicy: _DefaultEventLoopPolicy
"""
Declared as `DefaultEventLoopPolicy = _DefaultEventLoopPolicy`.
"""

class Server(AbstractServer):
  """
  Use `asyncio.Server` in annotations or in `isinstance(value, asyncio.Server)` for runtime classes. Base types: `AbstractServer`.
  """

  def close_clients(self) -> None:
    """
    Close all existing incoming client connections.
    """
    ...

  def abort_clients(self) -> None:
    """
    Close all existing incoming client connections immediately, without waiting for pending operations to complete.
    """
    ...

  def get_loop(self) -> AbstractEventLoop:
    """
    Return the event loop associated with the server object.
    """
    ...

  def is_serving(self) -> bool:
    """
    Return `True` if the server is accepting new connections.
    """
    ...

  async def start_serving(self) -> None:
    """Start accepting connections."""
    ...

  async def serve_forever(self) -> None:
    """Start accepting connections until the coroutine is cancelled. Cancellation of `serve_forever` task causes the server to be closed."""
    ...

  sockets: tuple[socket, ...]
  """
  List of socket-like objects, `asyncio.trsock.TransportSocket`, which the server is listening on.
  """

  def close(self) -> None:
    """
    Stop serving: close listening sockets and set the `sockets` attribute to `None`.
    """
    ...

  async def wait_closed(self) -> None:
    """Wait until the `close` method completes and all active connections have finished."""
    ...

class BaseEventLoop(AbstractEventLoop):
  """
  Use `asyncio.BaseEventLoop` in annotations or in `isinstance(value, asyncio.BaseEventLoop)` for runtime classes. Base types: `AbstractEventLoop`.
  """

  def run_forever(self) -> None:
    """
    Run the event loop until `stop` is called.
    """
    ...

  def run_until_complete(self, future: _AwaitableLike[_T]) -> _T:
    """
    Run until the *future* (an instance of `Future`) has completed.
    """
    ...

  def stop(self) -> None:
    """
    Stop the event loop.
    """
    ...

  def is_running(self) -> bool:
    """
    Return `True` if the event loop is currently running.
    """
    ...

  def is_closed(self) -> bool:
    """
    Return `True` if the event loop was closed.
    """
    ...

  def close(self) -> None:
    """
    Close the event loop.
    """
    ...

  async def shutdown_asyncgens(self) -> None:
    """Schedule all currently open `asynchronous generator` objects to close with an `agen.aclose` call.  After calling this method, the event loop will issue a warning if a new asynchronous generator is iterated. This should be used to reliably finalize all scheduled asynchronous generators."""
    ...

  def call_soon(self, callback: Callable[[Unpack[_Ts]], object], *args: Unpack[_Ts], context: Context | None=None) -> Handle:
    """
    Schedule the *callback* `callback` to be called with *args* arguments at the next iteration of the event loop.
    """
    ...

  def call_later(self, delay: float, callback: Callable[[Unpack[_Ts]], object], *args: Unpack[_Ts], context: Context | None=None) -> TimerHandle:
    """
    Schedule *callback* to be called after the given *delay* number of seconds (can be either an int or a float).
    """
    ...

  def call_at(self, when: float, callback: Callable[[Unpack[_Ts]], object], *args: Unpack[_Ts], context: Context | None=None) -> TimerHandle:
    """
    Schedule *callback* to be called at the given absolute timestamp *when* (an int or a float), using the same time reference as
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

  def create_task(self, coro: _CoroutineLike[_T], *, name: object=None, context: Context | None=None, eager_start: bool | None=None) -> Task[_T]:
    """
    Schedule the execution of coroutine *coro*. Return a `Task` object.
    """
    ...

  def create_task(self, coro: _CoroutineLike[_T], *, name: object=None, context: Context | None=None) -> Task[_T]:
    """
    Schedule the execution of coroutine *coro*. Return a `Task` object.
    """
    ...

  def create_task(self, coro: _CoroutineLike[_T], *, name: object=None) -> Task[_T]:
    """
    Schedule the execution of coroutine *coro*. Return a `Task` object.
    """
    ...

  def set_task_factory(self, factory: _TaskFactory | None) -> None:
    """
    Set a task factory that will be used by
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
    Call `obj.run_in_executor(executor, func)` on a `BaseEventLoop` instance. The annotated result is `Future[_T]`.
    """
    ...

  def set_default_executor(self, executor: ThreadPoolExecutor) -> None:
    """
    Set *executor* as the default executor used by `run_in_executor`. *executor* must be an instance of
    """
    ...

  async def getaddrinfo(self, host: bytes | str | None, port: bytes | str | int | None, *, family: int=0, type: int=0, proto: int=0, flags: int=0) -> list[tuple[AddressFamily, SocketKind, int, str, tuple[str, int] | tuple[str, int, int, int] | tuple[int, bytes]]]:
    """Asynchronous version of `socket.getaddrinfo`."""
    ...

  async def getnameinfo(self, sockaddr: tuple[str, int] | tuple[str, int, int, int], flags: int=0) -> tuple[str, str]:
    """Asynchronous version of `socket.getnameinfo`."""
    ...

  async def create_connection(self, protocol_factory: Callable[[], _ProtocolT], host: str=..., port: int=..., *, ssl: _SSLContext=None, family: int=0, proto: int=0, flags: int=0, sock: None=None, local_addr: tuple[str, int] | None=None, server_hostname: str | None=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None, happy_eyeballs_delay: float | None=None, interleave: int | None=None, all_errors: bool=False) -> tuple[Transport, _ProtocolT]:
    """Open a streaming transport connection to a given address specified by *host* and *port*."""
    ...

  async def create_connection(self, protocol_factory: Callable[[], _ProtocolT], host: None=None, port: None=None, *, ssl: _SSLContext=None, family: int=0, proto: int=0, flags: int=0, sock: socket, local_addr: None=None, server_hostname: str | None=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None, happy_eyeballs_delay: float | None=None, interleave: int | None=None, all_errors: bool=False) -> tuple[Transport, _ProtocolT]:
    """Open a streaming transport connection to a given address specified by *host* and *port*."""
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

  async def create_server(self, protocol_factory: _ProtocolFactory, host: str | Sequence[str] | None=None, port: int=..., *, family: int=0, flags: int=1, sock: None=None, backlog: int=100, ssl: _SSLContext=None, reuse_address: bool | None=None, reuse_port: bool | None=None, keep_alive: bool | None=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None, start_serving: bool=True) -> Server:
    """Call `await obj.create_server(protocol_factory, host, port, family, flags, sock, backlog, ssl, reuse_address, reuse_port, keep_alive, ssl_handshake_timeout, ssl_shutdown_timeout, start_serving)` on a `BaseEventLoop` instance. The annotated result is `Server`."""
    ...

  async def create_server(self, protocol_factory: _ProtocolFactory, host: None=None, port: None=None, *, family: int=0, flags: int=1, sock: socket=..., backlog: int=100, ssl: _SSLContext=None, reuse_address: bool | None=None, reuse_port: bool | None=None, keep_alive: bool | None=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None, start_serving: bool=True) -> Server:
    """Call `await obj.create_server(protocol_factory, host, port, family, flags, sock, backlog, ssl, reuse_address, reuse_port, keep_alive, ssl_handshake_timeout, ssl_shutdown_timeout, start_serving)` on a `BaseEventLoop` instance. The annotated result is `Server`."""
    ...

  async def create_server(self, protocol_factory: _ProtocolFactory, host: str | Sequence[str] | None=None, port: int=..., *, family: int=AddressFamily.AF_UNSPEC, flags: int=AddressInfo.AI_PASSIVE, sock: None=None, backlog: int=100, ssl: _SSLContext=None, reuse_address: bool | None=None, reuse_port: bool | None=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None, start_serving: bool=True) -> Server:
    """Call `await obj.create_server(protocol_factory, host, port, family, flags, sock, backlog, ssl, reuse_address, reuse_port, ssl_handshake_timeout, ssl_shutdown_timeout, start_serving)` on a `BaseEventLoop` instance. The annotated result is `Server`."""
    ...

  async def create_server(self, protocol_factory: _ProtocolFactory, host: None=None, port: None=None, *, family: int=AddressFamily.AF_UNSPEC, flags: int=AddressInfo.AI_PASSIVE, sock: socket=..., backlog: int=100, ssl: _SSLContext=None, reuse_address: bool | None=None, reuse_port: bool | None=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None, start_serving: bool=True) -> Server:
    """Call `await obj.create_server(protocol_factory, host, port, family, flags, sock, backlog, ssl, reuse_address, reuse_port, ssl_handshake_timeout, ssl_shutdown_timeout, start_serving)` on a `BaseEventLoop` instance. The annotated result is `Server`."""
    ...

  async def create_server(self, protocol_factory: _ProtocolFactory, host: str | Sequence[str] | None=None, port: int=..., *, family: int=AddressFamily.AF_UNSPEC, flags: int=AddressInfo.AI_PASSIVE, sock: None=None, backlog: int=100, ssl: _SSLContext=None, reuse_address: bool | None=None, reuse_port: bool | None=None, ssl_handshake_timeout: float | None=None, start_serving: bool=True) -> Server:
    """Call `await obj.create_server(protocol_factory, host, port, family, flags, sock, backlog, ssl, reuse_address, reuse_port, ssl_handshake_timeout, start_serving)` on a `BaseEventLoop` instance. The annotated result is `Server`."""
    ...

  async def create_server(self, protocol_factory: _ProtocolFactory, host: None=None, port: None=None, *, family: int=AddressFamily.AF_UNSPEC, flags: int=AddressInfo.AI_PASSIVE, sock: socket=..., backlog: int=100, ssl: _SSLContext=None, reuse_address: bool | None=None, reuse_port: bool | None=None, ssl_handshake_timeout: float | None=None, start_serving: bool=True) -> Server:
    """Call `await obj.create_server(protocol_factory, host, port, family, flags, sock, backlog, ssl, reuse_address, reuse_port, ssl_handshake_timeout, start_serving)` on a `BaseEventLoop` instance. The annotated result is `Server`."""
    ...

  async def start_tls(self, transport: BaseTransport, protocol: BaseProtocol, sslcontext: ssl.SSLContext, *, server_side: bool=False, server_hostname: str | None=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None) -> Transport | None:
    """Upgrade an existing transport-based connection to TLS."""
    ...

  async def connect_accepted_socket(self, protocol_factory: Callable[[], _ProtocolT], sock: socket, *, ssl: _SSLContext=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None) -> tuple[Transport, _ProtocolT]:
    """Wrap an already accepted connection into a transport/protocol pair."""
    ...

  async def start_tls(self, transport: BaseTransport, protocol: BaseProtocol, sslcontext: ssl.SSLContext, *, server_side: bool=False, server_hostname: str | None=None, ssl_handshake_timeout: float | None=None) -> Transport | None:
    """Upgrade an existing transport-based connection to TLS."""
    ...

  async def connect_accepted_socket(self, protocol_factory: Callable[[], _ProtocolT], sock: socket, *, ssl: _SSLContext=None, ssl_handshake_timeout: float | None=None) -> tuple[Transport, _ProtocolT]:
    """Wrap an already accepted connection into a transport/protocol pair."""
    ...

  async def sock_sendfile(self, sock: socket, file: IO[bytes], offset: int=0, count: int | None=None, *, fallback: bool | None=True) -> int:
    """Send a file using high-performance `os.sendfile` if possible. Return the total number of bytes sent."""
    ...

  async def sendfile(self, transport: WriteTransport, file: IO[bytes], offset: int=0, count: int | None=None, *, fallback: bool=True) -> int:
    """Send a *file* over a *transport*.  Return the total number of bytes sent."""
    ...

  async def create_datagram_endpoint(self, protocol_factory: Callable[[], _ProtocolT], local_addr: tuple[str, int] | str | None=None, remote_addr: tuple[str, int] | str | None=None, *, family: int=0, proto: int=0, flags: int=0, reuse_port: bool | None=None, allow_broadcast: bool | None=None, sock: socket | None=None) -> tuple[DatagramTransport, _ProtocolT]:
    """Create a datagram connection."""
    ...

  async def create_datagram_endpoint(self, protocol_factory: Callable[[], _ProtocolT], local_addr: tuple[str, int] | str | None=None, remote_addr: tuple[str, int] | str | None=None, *, family: int=0, proto: int=0, flags: int=0, reuse_address: bool | None=..., reuse_port: bool | None=None, allow_broadcast: bool | None=None, sock: socket | None=None) -> tuple[DatagramTransport, _ProtocolT]:
    """Create a datagram connection."""
    ...

  async def connect_read_pipe(self, protocol_factory: Callable[[], _ProtocolT], pipe: Any) -> tuple[ReadTransport, _ProtocolT]:
    """Register the read end of *pipe* in the event loop."""
    ...

  async def connect_write_pipe(self, protocol_factory: Callable[[], _ProtocolT], pipe: Any) -> tuple[WriteTransport, _ProtocolT]:
    """Register the write end of *pipe* in the event loop."""
    ...

  async def subprocess_shell(self, protocol_factory: Callable[[], _ProtocolT], cmd: bytes | str, *, stdin: int | IO[Any] | None=-1, stdout: int | IO[Any] | None=-1, stderr: int | IO[Any] | None=-1, universal_newlines: Literal[False]=False, shell: Literal[True]=True, bufsize: Literal[0]=0, encoding: None=None, errors: None=None, text: Literal[False] | None=None, **kwargs: Any) -> tuple[SubprocessTransport, _ProtocolT]:
    """Create a subprocess from *cmd*, which can be a `str` or a"""
    ...

  async def subprocess_exec(self, protocol_factory: Callable[[], _ProtocolT], program: Any, *args: Any, stdin: int | IO[Any] | None=-1, stdout: int | IO[Any] | None=-1, stderr: int | IO[Any] | None=-1, universal_newlines: Literal[False]=False, shell: Literal[False]=False, bufsize: Literal[0]=0, encoding: None=None, errors: None=None, text: Literal[False] | None=None, **kwargs: Any) -> tuple[SubprocessTransport, _ProtocolT]:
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

  def add_signal_handler(self, sig: int, callback: Callable[[Unpack[_Ts]], Any], *args: Unpack[_Ts]) -> None:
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

  async def shutdown_default_executor(self, timeout: float | None=None) -> None:
    """Schedule the closure of the default executor and wait for it to join all of the threads in the `concurrent.futures.ThreadPoolExecutor`. Once this method has been called, using the default executor with `loop.run_in_executor` will raise a `RuntimeError`."""
    ...

  async def shutdown_default_executor(self) -> None:
    """Schedule the closure of the default executor and wait for it to join all of the threads in the `concurrent.futures.ThreadPoolExecutor`. Once this method has been called, using the default executor with `loop.run_in_executor` will raise a `RuntimeError`."""
    ...

def coroutine(func: _FunctionT) -> _FunctionT:
  """
  Call `asyncio.coroutine(func)`. The annotated result is `_FunctionT`.
  """
  ...

def iscoroutine(obj: object) -> TypeIs[Coroutine[Any, Any, Any]]:
  """
  Return `True` if *obj* is a coroutine object.
  """
  ...

def iscoroutinefunction(func: Callable[..., Coroutine[Any, Any, Any]]) -> bool:
  """
  Call `asyncio.iscoroutinefunction(func)`. The annotated result is `bool`.
  """
  ...

def iscoroutinefunction(func: Callable[_P, Awaitable[_T]]) -> TypeGuard[Callable[_P, Coroutine[Any, Any, _T]]]:
  """
  Call `asyncio.iscoroutinefunction(func)`. The annotated result is `TypeGuard[Callable[_P, Coroutine[Any, Any, _T]]]`.
  """
  ...

def iscoroutinefunction(func: Callable[_P, object]) -> TypeGuard[Callable[_P, Coroutine[Any, Any, Any]]]:
  """
  Call `asyncio.iscoroutinefunction(func)`. The annotated result is `TypeGuard[Callable[_P, Coroutine[Any, Any, Any]]]`.
  """
  ...

def iscoroutinefunction(func: object) -> TypeGuard[Callable[..., Coroutine[Any, Any, Any]]]:
  """
  Call `asyncio.iscoroutinefunction(func)`. The annotated result is `TypeGuard[Callable[..., Coroutine[Any, Any, Any]]]`.
  """
  ...

def iscoroutinefunction(func: Callable[..., Coroutine[Any, Any, Any]]) -> bool:
  """
  Call `asyncio.iscoroutinefunction(func)`. The annotated result is `bool`.
  """
  ...

def iscoroutinefunction(func: Callable[_P, Awaitable[_T]]) -> TypeGuard[Callable[_P, Coroutine[Any, Any, _T]]]:
  """
  Call `asyncio.iscoroutinefunction(func)`. The annotated result is `TypeGuard[Callable[_P, Coroutine[Any, Any, _T]]]`.
  """
  ...

def iscoroutinefunction(func: Callable[_P, object]) -> TypeGuard[Callable[_P, Coroutine[Any, Any, Any]]]:
  """
  Call `asyncio.iscoroutinefunction(func)`. The annotated result is `TypeGuard[Callable[_P, Coroutine[Any, Any, Any]]]`.
  """
  ...

def iscoroutinefunction(func: object) -> TypeGuard[Callable[..., Coroutine[Any, Any, Any]]]:
  """
  Call `asyncio.iscoroutinefunction(func)`. The annotated result is `TypeGuard[Callable[..., Coroutine[Any, Any, Any]]]`.
  """
  ...

class Handle:
  """
  A callback wrapper object returned by `loop.call_soon`,
  """

  def cancel(self) -> None:
    """
    Cancel the callback.  If the callback has already been canceled or executed, this method has no effect.
    """
    ...

  def cancelled(self) -> bool:
    """
    Return `True` if the callback was cancelled.
    """
    ...

  def get_context(self) -> Context:
    """
    Return the `contextvars.Context` object associated with the handle.
    """
    ...

class TimerHandle(Handle):
  """
  A callback wrapper object returned by `loop.call_later`, and `loop.call_at`.
  """

  def when(self) -> float:
    """
    Return a scheduled callback time as `float` seconds.
    """
    ...

class AbstractServer:
  """
  Use `asyncio.AbstractServer` in annotations or in `isinstance(value, asyncio.AbstractServer)` for runtime classes.
  """

  def close(self) -> None:
    """
    Call `obj.close()` on a `AbstractServer` instance. The operation returns no value.
    """
    ...

  def close_clients(self) -> None:
    """
    Call `obj.close_clients()` on a `AbstractServer` instance. The operation returns no value.
    """
    ...

  def abort_clients(self) -> None:
    """
    Call `obj.abort_clients()` on a `AbstractServer` instance. The operation returns no value.
    """
    ...

  def get_loop(self) -> AbstractEventLoop:
    """
    Call `obj.get_loop()` on a `AbstractServer` instance. The annotated result is `AbstractEventLoop`.
    """
    ...

  def is_serving(self) -> bool:
    """
    Call `obj.is_serving()` on a `AbstractServer` instance. The annotated result is `bool`.
    """
    ...

  async def start_serving(self) -> None:
    """Call `await obj.start_serving()` on a `AbstractServer` instance. The operation returns no value."""
    ...

  async def serve_forever(self) -> None:
    """Call `await obj.serve_forever()` on a `AbstractServer` instance. The operation returns no value."""
    ...

  async def wait_closed(self) -> None:
    """Call `await obj.wait_closed()` on a `AbstractServer` instance. The operation returns no value."""
    ...

class AbstractEventLoop:
  """
  Abstract base class for asyncio-compliant event loops.
  """

  slow_callback_duration: float
  """
  This attribute can be used to set the minimum execution duration in seconds that is considered "slow". When debug mode is enabled, "slow" callbacks are logged.
  """

  def run_forever(self) -> None:
    """
    Run the event loop until `stop` is called.
    """
    ...

  def run_until_complete(self, future: _AwaitableLike[_T]) -> _T:
    """
    Run until the *future* (an instance of `Future`) has completed.
    """
    ...

  def stop(self) -> None:
    """
    Stop the event loop.
    """
    ...

  def is_running(self) -> bool:
    """
    Return `True` if the event loop is currently running.
    """
    ...

  def is_closed(self) -> bool:
    """
    Return `True` if the event loop was closed.
    """
    ...

  def close(self) -> None:
    """
    Close the event loop.
    """
    ...

  async def shutdown_asyncgens(self) -> None:
    """Schedule all currently open `asynchronous generator` objects to close with an `agen.aclose` call.  After calling this method, the event loop will issue a warning if a new asynchronous generator is iterated. This should be used to reliably finalize all scheduled asynchronous generators."""
    ...

  def call_soon(self, callback: Callable[[Unpack[_Ts]], object], *args: Unpack[_Ts], context: Context | None=None) -> Handle:
    """
    Schedule the *callback* `callback` to be called with *args* arguments at the next iteration of the event loop.
    """
    ...

  def call_later(self, delay: float, callback: Callable[[Unpack[_Ts]], object], *args: Unpack[_Ts], context: Context | None=None) -> TimerHandle:
    """
    Schedule *callback* to be called after the given *delay* number of seconds (can be either an int or a float).
    """
    ...

  def call_at(self, when: float, callback: Callable[[Unpack[_Ts]], object], *args: Unpack[_Ts], context: Context | None=None) -> TimerHandle:
    """
    Schedule *callback* to be called at the given absolute timestamp *when* (an int or a float), using the same time reference as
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
    Schedule the execution of coroutine *coro*. Return a `Task` object.
    """
    ...

  def create_task(self, coro: _CoroutineLike[_T], *, name: str | None=None, context: Context | None=None) -> Task[_T]:
    """
    Schedule the execution of coroutine *coro*. Return a `Task` object.
    """
    ...

  def create_task(self, coro: _CoroutineLike[_T], *, name: str | None=None) -> Task[_T]:
    """
    Schedule the execution of coroutine *coro*. Return a `Task` object.
    """
    ...

  def set_task_factory(self, factory: _TaskFactory | None) -> None:
    """
    Set a task factory that will be used by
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
    Call `obj.run_in_executor(executor, func)` on a `AbstractEventLoop` instance. The annotated result is `Future[_T]`.
    """
    ...

  def set_default_executor(self, executor: Executor) -> None:
    """
    Set *executor* as the default executor used by `run_in_executor`. *executor* must be an instance of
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
    """Call `await obj.create_server(protocol_factory, host, port, family, flags, sock, backlog, ssl, reuse_address, reuse_port, keep_alive, ssl_handshake_timeout, ssl_shutdown_timeout, start_serving)` on a `AbstractEventLoop` instance. The annotated result is `Server`."""
    ...

  async def create_server(self, protocol_factory: _ProtocolFactory, host: None=None, port: None=None, *, family: int=AddressFamily.AF_UNSPEC, flags: int=AddressInfo.AI_PASSIVE, sock: socket=..., backlog: int=100, ssl: _SSLContext=None, reuse_address: bool | None=None, reuse_port: bool | None=None, keep_alive: bool | None=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None, start_serving: bool=True) -> Server:
    """Call `await obj.create_server(protocol_factory, host, port, family, flags, sock, backlog, ssl, reuse_address, reuse_port, keep_alive, ssl_handshake_timeout, ssl_shutdown_timeout, start_serving)` on a `AbstractEventLoop` instance. The annotated result is `Server`."""
    ...

  async def create_server(self, protocol_factory: _ProtocolFactory, host: str | Sequence[str] | None=None, port: int=..., *, family: int=AddressFamily.AF_UNSPEC, flags: int=AddressInfo.AI_PASSIVE, sock: None=None, backlog: int=100, ssl: _SSLContext=None, reuse_address: bool | None=None, reuse_port: bool | None=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None, start_serving: bool=True) -> Server:
    """Call `await obj.create_server(protocol_factory, host, port, family, flags, sock, backlog, ssl, reuse_address, reuse_port, ssl_handshake_timeout, ssl_shutdown_timeout, start_serving)` on a `AbstractEventLoop` instance. The annotated result is `Server`."""
    ...

  async def create_server(self, protocol_factory: _ProtocolFactory, host: None=None, port: None=None, *, family: int=AddressFamily.AF_UNSPEC, flags: int=AddressInfo.AI_PASSIVE, sock: socket=..., backlog: int=100, ssl: _SSLContext=None, reuse_address: bool | None=None, reuse_port: bool | None=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None, start_serving: bool=True) -> Server:
    """Call `await obj.create_server(protocol_factory, host, port, family, flags, sock, backlog, ssl, reuse_address, reuse_port, ssl_handshake_timeout, ssl_shutdown_timeout, start_serving)` on a `AbstractEventLoop` instance. The annotated result is `Server`."""
    ...

  async def create_server(self, protocol_factory: _ProtocolFactory, host: str | Sequence[str] | None=None, port: int=..., *, family: int=AddressFamily.AF_UNSPEC, flags: int=AddressInfo.AI_PASSIVE, sock: None=None, backlog: int=100, ssl: _SSLContext=None, reuse_address: bool | None=None, reuse_port: bool | None=None, ssl_handshake_timeout: float | None=None, start_serving: bool=True) -> Server:
    """Call `await obj.create_server(protocol_factory, host, port, family, flags, sock, backlog, ssl, reuse_address, reuse_port, ssl_handshake_timeout, start_serving)` on a `AbstractEventLoop` instance. The annotated result is `Server`."""
    ...

  async def create_server(self, protocol_factory: _ProtocolFactory, host: None=None, port: None=None, *, family: int=AddressFamily.AF_UNSPEC, flags: int=AddressInfo.AI_PASSIVE, sock: socket=..., backlog: int=100, ssl: _SSLContext=None, reuse_address: bool | None=None, reuse_port: bool | None=None, ssl_handshake_timeout: float | None=None, start_serving: bool=True) -> Server:
    """Call `await obj.create_server(protocol_factory, host, port, family, flags, sock, backlog, ssl, reuse_address, reuse_port, ssl_handshake_timeout, start_serving)` on a `AbstractEventLoop` instance. The annotated result is `Server`."""
    ...

  async def start_tls(self, transport: WriteTransport, protocol: BaseProtocol, sslcontext: ssl.SSLContext, *, server_side: bool=False, server_hostname: str | None=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None) -> Transport | None:
    """Upgrade an existing transport-based connection to TLS."""
    ...

  async def create_unix_server(self, protocol_factory: _ProtocolFactory, path: StrPath | None=None, *, sock: socket | None=None, backlog: int=100, ssl: _SSLContext=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None, start_serving: bool=True) -> Server:
    """Similar to `loop.create_server` but works with the"""
    ...

  async def start_tls(self, transport: BaseTransport, protocol: BaseProtocol, sslcontext: ssl.SSLContext, *, server_side: bool=False, server_hostname: str | None=None, ssl_handshake_timeout: float | None=None) -> Transport | None:
    """Upgrade an existing transport-based connection to TLS."""
    ...

  async def create_unix_server(self, protocol_factory: _ProtocolFactory, path: StrPath | None=None, *, sock: socket | None=None, backlog: int=100, ssl: _SSLContext=None, ssl_handshake_timeout: float | None=None, start_serving: bool=True) -> Server:
    """Similar to `loop.create_server` but works with the"""
    ...

  async def connect_accepted_socket(self, protocol_factory: Callable[[], _ProtocolT], sock: socket, *, ssl: _SSLContext=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None) -> tuple[Transport, _ProtocolT]:
    """Wrap an already accepted connection into a transport/protocol pair."""
    ...

  async def connect_accepted_socket(self, protocol_factory: Callable[[], _ProtocolT], sock: socket, *, ssl: _SSLContext=None, ssl_handshake_timeout: float | None=None) -> tuple[Transport, _ProtocolT]:
    """Wrap an already accepted connection into a transport/protocol pair."""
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
    """Send a *file* over a *transport*.  Return the total number of bytes sent."""
    ...

  async def create_datagram_endpoint(self, protocol_factory: Callable[[], _ProtocolT], local_addr: tuple[str, int] | str | None=None, remote_addr: tuple[str, int] | str | None=None, *, family: int=0, proto: int=0, flags: int=0, reuse_address: bool | None=None, reuse_port: bool | None=None, allow_broadcast: bool | None=None, sock: socket | None=None) -> tuple[DatagramTransport, _ProtocolT]:
    """Create a datagram connection."""
    ...

  async def connect_read_pipe(self, protocol_factory: Callable[[], _ProtocolT], pipe: Any) -> tuple[ReadTransport, _ProtocolT]:
    """Register the read end of *pipe* in the event loop."""
    ...

  async def connect_write_pipe(self, protocol_factory: Callable[[], _ProtocolT], pipe: Any) -> tuple[WriteTransport, _ProtocolT]:
    """Register the write end of *pipe* in the event loop."""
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
    """Schedule the closure of the default executor and wait for it to join all of the threads in the `concurrent.futures.ThreadPoolExecutor`. Once this method has been called, using the default executor with `loop.run_in_executor` will raise a `RuntimeError`."""
    ...

class BaseDefaultEventLoopPolicy:
  """
  Use `asyncio.BaseDefaultEventLoopPolicy` in annotations or in `isinstance(value, asyncio.BaseDefaultEventLoopPolicy)` for runtime classes.
  """

  def get_event_loop(self) -> AbstractEventLoop:
    """
    Call `obj.get_event_loop()` on a `BaseDefaultEventLoopPolicy` instance. The annotated result is `AbstractEventLoop`.
    """
    ...

  def set_event_loop(self, loop: AbstractEventLoop | None) -> None:
    """
    Call `obj.set_event_loop(loop)` on a `BaseDefaultEventLoopPolicy` instance. The operation returns no value.
    """
    ...

  def new_event_loop(self) -> AbstractEventLoop:
    """
    Call `obj.new_event_loop()` on a `BaseDefaultEventLoopPolicy` instance. The annotated result is `AbstractEventLoop`.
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
  Return the current process-wide policy.
  """
  ...

def set_event_loop_policy(policy: _AbstractEventLoopPolicy | None) -> None:
  """
  Set the current process-wide policy to *policy*.
  """
  ...

def set_event_loop(loop: AbstractEventLoop | None) -> None:
  """
  Set *loop* as the current event loop for the current OS thread.
  """
  ...

def new_event_loop() -> AbstractEventLoop:
  """
  Create and return a new event loop object.
  """
  ...

def get_child_watcher() -> AbstractChildWatcher:
  """
  Call `asyncio.get_child_watcher()`. The annotated result is `AbstractChildWatcher`.
  """
  ...

def set_child_watcher(watcher: AbstractChildWatcher) -> None:
  """
  Call `asyncio.set_child_watcher(watcher)`. The operation returns no value.
  """
  ...

def get_event_loop() -> AbstractEventLoop:
  """
  Get the current event loop.
  """
  ...

def get_running_loop() -> AbstractEventLoop:
  """
  Return the running event loop in the current OS thread.
  """
  ...

class CancelledError(BaseException):
  """
  The operation has been cancelled.
  """

class TimeoutError(Exception):
  """
  A deprecated alias of `TimeoutError`, raised when the operation has exceeded the given deadline.
  """

class InvalidStateError(Exception):
  """
  Invalid internal state of `Task` or `Future`.
  """

class SendfileNotAvailableError(RuntimeError):
  """
  The "sendfile" syscall is not available for the given socket or file type.
  """

class IncompleteReadError(EOFError):
  """
  The requested read operation did not complete fully.
  """

  expected: int | None
  """
  The total number (`int`) of expected bytes.
  """

  partial: bytes
  """
  A string of `bytes` read before the end of stream was reached.
  """

class LimitOverrunError(Exception):
  """
  Reached the buffer size limit while looking for a separator.
  """

  consumed: int
  """
  The total number of to be consumed bytes.
  """

class BrokenBarrierError(RuntimeError):
  """
  This exception, a subclass of `RuntimeError`, is raised when the
  """

def wrap_future(future: _ConcurrentFuture[_T] | Future[_T], *, loop: AbstractEventLoop | None=None) -> Future[_T]:
  """
  Wrap a `concurrent.futures.Future` object in a
  """
  ...

class Future:
  """
  A Future represents an eventual result of an asynchronous operation.  Not thread-safe.
  """

  def get_loop(self) -> AbstractEventLoop:
    """
    Return the event loop the Future object is bound to.
    """
    ...

  def add_done_callback(self, fn: Callable[[Self], object], /, *, context: Context | None=None) -> None:
    """
    Add a callback to be run when the Future is *done*.
    """
    ...

  def cancel(self, msg: Any | None=None) -> bool:
    """
    Cancel the Future and schedule callbacks.
    """
    ...

  def cancelled(self) -> bool:
    """
    Return `True` if the Future was *cancelled*.
    """
    ...

  def done(self) -> bool:
    """
    Return `True` if the Future is *done*.
    """
    ...

  def result(self) -> _T:
    """
    Return the result of the Future.
    """
    ...

  def exception(self) -> BaseException | None:
    """
    Return the exception that was set on this Future.
    """
    ...

  def remove_done_callback(self, fn: Callable[[Self], object], /) -> int:
    """
    Remove *callback* from the callbacks list.
    """
    ...

  def set_result(self, result: _T, /) -> None:
    """
    Mark the Future as *done* and set its result.
    """
    ...

  def set_exception(self, exception: type | BaseException, /) -> None:
    """
    Mark the Future as *done* and set an exception.
    """
    ...

def isfuture(obj: object) -> TypeIs[Future[Any]]:
  """
  Call `asyncio.isfuture(obj)`. The annotated result is `TypeIs[Future[Any]]`.
  """
  ...

class Lock(_LoopBoundMixin):
  """
  Implements a mutex lock for asyncio tasks.  Not thread-safe.
  """

  def locked(self) -> bool:
    """
    Return `True` if the lock is *locked*.
    """
    ...

  async def acquire(self) -> Literal[True]:
    """Acquire the lock."""
    ...

  def release(self) -> None:
    """
    Release the lock.
    """
    ...

class Event(_LoopBoundMixin):
  """
  An event object.  Not thread-safe.
  """

  def is_set(self) -> bool:
    """
    Return `True` if the event is set.
    """
    ...

  def set(self) -> None:
    """
    Call `obj.set()` on a `Event` instance. The operation returns no value.
    """
    ...

  def clear(self) -> None:
    """
    Clear (unset) the event.
    """
    ...

  async def wait(self) -> Literal[True]:
    """Wait until the event is set."""
    ...

class Condition(_LoopBoundMixin):
  """
  A Condition object.  Not thread-safe.
  """

  def locked(self) -> bool:
    """
    Return `True` if the underlying lock is acquired.
    """
    ...

  async def acquire(self) -> Literal[True]:
    """Acquire the underlying lock."""
    ...

  def release(self) -> None:
    """
    Release the underlying lock.
    """
    ...

  async def wait(self) -> Literal[True]:
    """Wait until notified."""
    ...

  async def wait_for(self, predicate: Callable[[], _T]) -> _T:
    """Wait until a predicate becomes *true*."""
    ...

  def notify(self, n: int=1) -> None:
    """
    Wake up *n* tasks (1 by default) waiting on this condition.  If fewer than *n* tasks are waiting they are all awakened.
    """
    ...

  def notify_all(self) -> None:
    """
    Wake up all tasks waiting on this condition.
    """
    ...

class Semaphore(_LoopBoundMixin):
  """
  A Semaphore object.  Not thread-safe.
  """

  def locked(self) -> bool:
    """
    Returns `True` if semaphore can not be acquired immediately.
    """
    ...

  async def acquire(self) -> Literal[True]:
    """Acquire a semaphore."""
    ...

  def release(self) -> None:
    """
    Release a semaphore, incrementing the internal counter by one. Can wake up a task waiting to acquire the semaphore.
    """
    ...

class BoundedSemaphore(Semaphore):
  """
  A bounded semaphore object.  Not thread-safe.
  """

class Barrier(_LoopBoundMixin):
  """
  A barrier object.  Not thread-safe.
  """

  async def wait(self) -> int:
    """Pass the barrier. When all the tasks party to the barrier have called this function, they are all unblocked simultaneously."""
    ...

  async def abort(self) -> None:
    """Put the barrier into a broken state.  This causes any active or future calls to `Barrier.wait` to fail with the `BrokenBarrierError`. Use this for example if one of the tasks needs to abort, to avoid infinite waiting tasks."""
    ...

  async def reset(self) -> None:
    """Return the barrier to the default, empty state.  Any tasks waiting on it will receive the `BrokenBarrierError` exception."""
    ...

  parties: int
  """
  The number of tasks required to pass the barrier.
  """

  n_waiting: int
  """
  The number of tasks currently waiting in the barrier while filling.
  """

  broken: bool
  """
  A boolean that is `True` if the barrier is in the broken state.
  """

class BaseProtocol:
  """
  Base protocol with methods that all protocols share.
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
    Called when the transport's buffer goes over the high watermark.
    """
    ...

  def resume_writing(self) -> None:
    """
    Called when the transport's buffer drains below the low watermark.
    """
    ...

class Protocol(BaseProtocol):
  """
  The base class for implementing streaming protocols (TCP, Unix sockets, etc).
  """

  def data_received(self, data: bytes) -> None:
    """
    Called when some data is received.  *data* is a non-empty bytes object containing the incoming data.
    """
    ...

  def eof_received(self) -> bool | None:
    """
    Called when the other end signals it won't send any more data (for example by calling transport.write_eof(), if the other end also uses asyncio).
    """
    ...

class BufferedProtocol(BaseProtocol):
  """
  A base class for implementing streaming protocols with manual control of the receive buffer.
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
    See the documentation of the protocol.eof_received() method.
    """
    ...

class DatagramProtocol(BaseProtocol):
  """
  The base class for implementing datagram (UDP) protocols.
  """

  def connection_made(self, transport: transports.DatagramTransport) -> None:
    """
    Call `obj.connection_made(transport)` on a `DatagramProtocol` instance. The operation returns no value.
    """
    ...

  def datagram_received(self, data: bytes, addr: tuple[str | Any, int]) -> None:
    """
    Called when a datagram is received.  *data* is a bytes object containing the incoming data.  *addr* is the address of the peer sending the data; the exact format depends on the transport.
    """
    ...

  def error_received(self, exc: Exception) -> None:
    """
    Called when a previous send or receive operation raises an
    """
    ...

class SubprocessProtocol(BaseProtocol):
  """
  The base class for implementing protocols communicating with child processes (unidirectional pipes).
  """

  def pipe_data_received(self, fd: int, data: bytes) -> None:
    """
    Called when the child process writes data into its stdout or stderr pipe.
    """
    ...

  def pipe_connection_lost(self, fd: int, exc: Exception | None) -> None:
    """
    Called when one of the pipes communicating with the child process is closed.
    """
    ...

  def process_exited(self) -> None:
    """
    Called when the child process has exited.
    """
    ...

class QueueEmpty(Exception):
  """
  This exception is raised when the `Queue.get_nowait` method is called on an empty queue.
  """

class QueueFull(Exception):
  """
  Exception raised when the `Queue.put_nowait` method is called on a queue that has reached its *maxsize*.
  """

class QueueShutDown(Exception):
  """
  Exception raised when `Queue.put`, `Queue.put_nowait`,
  """

class Queue(_LoopBoundMixin):
  """
  A first in, first out (FIFO) queue.
  """

  def qsize(self) -> int:
    """
    Return the number of items in the queue.
    """
    ...

  maxsize: int
  """
  Number of items allowed in the queue.
  """

  def empty(self) -> bool:
    """
    Return `True` if the queue is empty, `False` otherwise.
    """
    ...

  def full(self) -> bool:
    """
    Return `True` if there are `maxsize` items in the queue.
    """
    ...

  async def put(self, item: _T) -> None:
    """Put an item into the queue. If the queue is full, wait until a free slot is available before adding the item."""
    ...

  def put_nowait(self, item: _T) -> None:
    """
    Put an item into the queue without blocking.
    """
    ...

  async def get(self) -> _T:
    """Remove and return an item from the queue. If queue is empty, wait until an item is available."""
    ...

  def get_nowait(self) -> _T:
    """
    Return an item if one is immediately available, else raise
    """
    ...

  async def join(self) -> None:
    """Block until all items in the queue have been received and processed."""
    ...

  def task_done(self) -> None:
    """
    Indicate that a formerly enqueued work item is complete.
    """
    ...

  def shutdown(self, immediate: bool=False) -> None:
    """
    Put a `Queue` instance into a shutdown mode.
    """
    ...

class PriorityQueue:
  """
  A variant of `Queue`; retrieves entries in priority order (lowest first).
  """

class LifoQueue:
  """
  A variant of `Queue` that retrieves most recently added entries first (last in, first out).
  """

class Runner:
  """
  A context manager that simplifies *multiple* async function calls in the same context.
  """

  def close(self) -> None:
    """
    Close the runner.
    """
    ...

  def get_loop(self) -> AbstractEventLoop:
    """
    Return the event loop associated with the runner instance.
    """
    ...

  def run(self, coro: Awaitable[_T], *, context: Context | None=None) -> _T:
    """
    Execute *coro* in the embedded event loop.
    """
    ...

  def run(self, coro: Coroutine[Any, Any, _T], *, context: Context | None=None) -> _T:
    """
    Execute *coro* in the embedded event loop.
    """
    ...

def run(main: Awaitable[_T], *, debug: bool | None=None, loop_factory: Callable[[], AbstractEventLoop] | None=None) -> _T:
  """
  Execute *coro* in an asyncio event loop and return the result.
  """
  ...

def run(main: Coroutine[Any, Any, _T], *, debug: bool | None=None, loop_factory: Callable[[], AbstractEventLoop] | None=None) -> _T:
  """
  Execute *coro* in an asyncio event loop and return the result.
  """
  ...

def run(main: Coroutine[Any, Any, _T], *, debug: bool | None=None) -> _T:
  """
  Execute *coro* in an asyncio event loop and return the result.
  """
  ...

async def open_connection(host: str | None=None, port: int | str | None=None, *, limit: int=65536, ssl_handshake_timeout: float | None=None, **kwds: Any) -> tuple[StreamReader, StreamWriter]:
  """
  Establish a network connection and return a pair of `(reader, writer)` objects.
  """
  ...

async def start_server(client_connected_cb: _ClientConnectedCallback, host: str | Sequence[str] | None=None, port: int | str | None=None, *, limit: int=65536, ssl_handshake_timeout: float | None=None, **kwds: Any) -> Server:
  """
  Start a socket server.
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
  Use `asyncio.FlowControlMixin` in annotations or in `isinstance(value, asyncio.FlowControlMixin)` for runtime classes.
  """

class StreamReaderProtocol(FlowControlMixin):
  """
  Use `asyncio.StreamReaderProtocol` in annotations or in `isinstance(value, asyncio.StreamReaderProtocol)` for runtime classes. Base types: `FlowControlMixin`.
  """

class StreamWriter:
  """
  Represents a writer object that provides APIs to write data to the IO stream.
  """

  transport: transports.WriteTransport
  """
  Return the underlying asyncio transport.
  """

  def write(self, data: bytes | bytearray | memoryview) -> None:
    """
    The method attempts to write the *data* to the underlying socket immediately. If that fails, the data is queued in an internal write buffer until it can be sent.
    """
    ...

  def writelines(self, data: Iterable[bytes | bytearray | memoryview]) -> None:
    """
    The method writes a list (or any iterable) of bytes to the underlying socket immediately. If that fails, the data is queued in an internal write buffer until it can be sent.
    """
    ...

  def write_eof(self) -> None:
    """
    Close the write end of the stream after the buffered write data is flushed.
    """
    ...

  def can_write_eof(self) -> bool:
    """
    Return `True` if the underlying transport supports the `write_eof` method, `False` otherwise.
    """
    ...

  def close(self) -> None:
    """
    The method closes the stream and the underlying socket.
    """
    ...

  def is_closing(self) -> bool:
    """
    Return `True` if the stream is closed or in the process of being closed.
    """
    ...

  async def wait_closed(self) -> None:
    """Wait until the stream is closed."""
    ...

  def get_extra_info(self, name: str, default: Any=None) -> Any:
    """
    Access optional transport information; see
    """
    ...

  async def drain(self) -> None:
    """Call `await obj.drain()` on a `StreamWriter` instance. The operation returns no value."""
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
    Call `obj.exception()` on a `StreamReader` instance. Check for `None` before using the result.
    """
    ...

  def set_exception(self, exc: Exception) -> None:
    """
    Call `obj.set_exception(exc)` on a `StreamReader` instance. The operation returns no value.
    """
    ...

  def set_transport(self, transport: transports.BaseTransport) -> None:
    """
    Call `obj.set_transport(transport)` on a `StreamReader` instance. The operation returns no value.
    """
    ...

  def feed_eof(self) -> None:
    """
    Acknowledge the EOF.
    """
    ...

  def at_eof(self) -> bool:
    """
    Return `True` if the buffer is empty and `feed_eof` was called.
    """
    ...

  def feed_data(self, data: Iterable[SupportsIndex]) -> None:
    """
    Call `obj.feed_data(data)` on a `StreamReader` instance. The operation returns no value.
    """
    ...

  async def readline(self) -> bytes:
    """Call `await obj.readline()` on a `StreamReader` instance. The annotated result is `bytes`."""
    ...

  async def readuntil(self, separator: _ReaduntilBuffer | tuple[_ReaduntilBuffer, ...]=b'\n') -> bytes:
    """Read data from the stream until *separator* is found."""
    ...

  async def readuntil(self, separator: _ReaduntilBuffer=b'\n') -> bytes:
    """Read data from the stream until *separator* is found."""
    ...

  async def read(self, n: int=-1) -> bytes:
    """Read up to *n* bytes from the stream."""
    ...

  async def readexactly(self, n: int) -> bytes:
    """Read exactly *n* bytes."""
    ...

PIPE: int
"""
Reference `asyncio.PIPE` by name instead of assuming a particular numeric value. Check availability with `hasattr(asyncio, 'PIPE')` on other platforms.
"""

STDOUT: int
"""
Reference `asyncio.STDOUT` by name instead of assuming a particular numeric value. Check availability with `hasattr(asyncio, 'STDOUT')` on other platforms.
"""

DEVNULL: int
"""
Reference `asyncio.DEVNULL` by name instead of assuming a particular numeric value. Check availability with `hasattr(asyncio, 'DEVNULL')` on other platforms.
"""

class SubprocessStreamProtocol:
  """
  Use `asyncio.SubprocessStreamProtocol` in annotations or in `isinstance(value, asyncio.SubprocessStreamProtocol)` for runtime classes.
  """

  stdin: streams.StreamWriter | None
  """
  Read `value.stdin` on a `SubprocessStreamProtocol` instance. Handle `None` before using the value.
  """

  stdout: streams.StreamReader | None
  """
  Read `value.stdout` on a `SubprocessStreamProtocol` instance. Handle `None` before using the value.
  """

  stderr: streams.StreamReader | None
  """
  Read `value.stderr` on a `SubprocessStreamProtocol` instance. Handle `None` before using the value.
  """

  def pipe_data_received(self, fd: int, data: bytes | str) -> None:
    """
    Call `obj.pipe_data_received(fd, data)` on a `SubprocessStreamProtocol` instance. The operation returns no value.
    """
    ...

class Process:
  """
  Use `asyncio.Process` in annotations or in `isinstance(value, asyncio.Process)` for runtime classes.
  """

  stdin: streams.StreamWriter | None
  """
  Read `value.stdin` on a `Process` instance. Handle `None` before using the value.
  """

  stdout: streams.StreamReader | None
  """
  Read `value.stdout` on a `Process` instance. Handle `None` before using the value.
  """

  stderr: streams.StreamReader | None
  """
  Read `value.stderr` on a `Process` instance. Handle `None` before using the value.
  """

  pid: int
  """
  Read `value.pid` on a `Process` instance. The annotated type is `int`.
  """

  returncode: int | None
  """
  Read `value.returncode` on a `Process` instance. Handle `None` before using the value.
  """

  async def wait(self) -> int:
    """Call `await obj.wait()` on a `Process` instance. The annotated result is `int`."""
    ...

  def send_signal(self, signal: int) -> None:
    """
    Call `obj.send_signal(signal)` on a `Process` instance. The operation returns no value.
    """
    ...

  def terminate(self) -> None:
    """
    Call `obj.terminate()` on a `Process` instance. The operation returns no value.
    """
    ...

  def kill(self) -> None:
    """
    Call `obj.kill()` on a `Process` instance. The operation returns no value.
    """
    ...

  async def communicate(self, input: bytes | bytearray | memoryview | None=None) -> tuple[bytes, bytes]:
    """Call `await obj.communicate(input)` on a `Process` instance. The annotated result is `tuple[bytes, bytes]`."""
    ...

async def create_subprocess_shell(cmd: str | bytes, stdin: int | IO[Any] | None=None, stdout: int | IO[Any] | None=None, stderr: int | IO[Any] | None=None, limit: int=65536, *, universal_newlines: Literal[False]=False, shell: Literal[True]=True, bufsize: Literal[0]=0, encoding: None=None, errors: None=None, text: Literal[False] | None=None, executable: StrOrBytesPath | None=None, preexec_fn: Callable[[], Any] | None=None, close_fds: bool=True, cwd: StrOrBytesPath | None=None, env: subprocess._ENV | None=None, startupinfo: Any | None=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), group: None | str | int=None, extra_groups: None | Collection[str | int]=None, user: None | str | int=None, umask: int=-1, process_group: int | None=None, pipesize: int=-1) -> Process:
  """
  Run the *cmd* shell command.
  """
  ...

async def create_subprocess_exec(program: StrOrBytesPath, *args: StrOrBytesPath, stdin: int | IO[Any] | None=None, stdout: int | IO[Any] | None=None, stderr: int | IO[Any] | None=None, limit: int=65536, universal_newlines: Literal[False]=False, shell: Literal[False]=False, bufsize: Literal[0]=0, encoding: None=None, errors: None=None, text: Literal[False] | None=None, executable: StrOrBytesPath | None=None, preexec_fn: Callable[[], Any] | None=None, close_fds: bool=True, cwd: StrOrBytesPath | None=None, env: subprocess._ENV | None=None, startupinfo: Any | None=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), group: None | str | int=None, extra_groups: None | Collection[str | int]=None, user: None | str | int=None, umask: int=-1, process_group: int | None=None, pipesize: int=-1) -> Process:
  """
  Create a subprocess.
  """
  ...

async def create_subprocess_shell(cmd: str | bytes, stdin: int | IO[Any] | None=None, stdout: int | IO[Any] | None=None, stderr: int | IO[Any] | None=None, limit: int=65536, *, universal_newlines: Literal[False]=False, shell: Literal[True]=True, bufsize: Literal[0]=0, encoding: None=None, errors: None=None, text: Literal[False] | None=None, executable: StrOrBytesPath | None=None, preexec_fn: Callable[[], Any] | None=None, close_fds: bool=True, cwd: StrOrBytesPath | None=None, env: subprocess._ENV | None=None, startupinfo: Any | None=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), group: None | str | int=None, extra_groups: None | Collection[str | int]=None, user: None | str | int=None, umask: int=-1, pipesize: int=-1) -> Process:
  """
  Run the *cmd* shell command.
  """
  ...

async def create_subprocess_exec(program: StrOrBytesPath, *args: StrOrBytesPath, stdin: int | IO[Any] | None=None, stdout: int | IO[Any] | None=None, stderr: int | IO[Any] | None=None, limit: int=65536, universal_newlines: Literal[False]=False, shell: Literal[False]=False, bufsize: Literal[0]=0, encoding: None=None, errors: None=None, text: Literal[False] | None=None, executable: StrOrBytesPath | None=None, preexec_fn: Callable[[], Any] | None=None, close_fds: bool=True, cwd: StrOrBytesPath | None=None, env: subprocess._ENV | None=None, startupinfo: Any | None=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), group: None | str | int=None, extra_groups: None | Collection[str | int]=None, user: None | str | int=None, umask: int=-1, pipesize: int=-1) -> Process:
  """
  Create a subprocess.
  """
  ...

FIRST_COMPLETED: concurrent.futures.FIRST_COMPLETED
"""
Declared as `FIRST_COMPLETED = concurrent.futures.FIRST_COMPLETED`. Use the symbolic name because values can differ between platforms or releases.
"""

FIRST_EXCEPTION: concurrent.futures.FIRST_EXCEPTION
"""
Declared as `FIRST_EXCEPTION = concurrent.futures.FIRST_EXCEPTION`. Use the symbolic name because values can differ between platforms or releases.
"""

ALL_COMPLETED: concurrent.futures.ALL_COMPLETED
"""
Declared as `ALL_COMPLETED = concurrent.futures.ALL_COMPLETED`. Use the symbolic name because values can differ between platforms or releases.
"""

def as_completed(fs: Iterable[_FutureLike[_T]], *, timeout: float | None=None) -> _SyncAndAsyncIterator[_T]:
  """
  Run awaitable objects in the *aws* iterable concurrently. The returned object can be iterated to obtain the results of the awaitables as they finish.
  """
  ...

def as_completed(fs: Iterable[_FutureLike[_T]], *, timeout: float | None=None) -> Iterator[Future[_T]]:
  """
  Run awaitable objects in the *aws* iterable concurrently. The returned object can be iterated to obtain the results of the awaitables as they finish.
  """
  ...

def ensure_future(coro_or_future: _FT, *, loop: AbstractEventLoop | None=None) -> _FT:
  """
  Call `asyncio.ensure_future(coro_or_future, loop)`. The annotated result is `_FT`.
  """
  ...

def ensure_future(coro_or_future: Awaitable[_T], *, loop: AbstractEventLoop | None=None) -> Task[_T]:
  """
  Call `asyncio.ensure_future(coro_or_future, loop)`. The annotated result is `Task[_T]`.
  """
  ...

def gather(coro_or_future1: _FutureLike[_T1], /, *, return_exceptions: Literal[False]=False) -> Future[tuple[_T1]]:
  """
  Call `asyncio.gather(coro_or_future1, return_exceptions)`. The annotated result is `Future[tuple[_T1]]`.
  """
  ...

def gather(coro_or_future1: _FutureLike[_T1], coro_or_future2: _FutureLike[_T2], /, *, return_exceptions: Literal[False]=False) -> Future[tuple[_T1, _T2]]:
  """
  Call `asyncio.gather(coro_or_future1, coro_or_future2, return_exceptions)`. The annotated result is `Future[tuple[_T1, _T2]]`.
  """
  ...

def gather(coro_or_future1: _FutureLike[_T1], coro_or_future2: _FutureLike[_T2], coro_or_future3: _FutureLike[_T3], /, *, return_exceptions: Literal[False]=False) -> Future[tuple[_T1, _T2, _T3]]:
  """
  Call `asyncio.gather(coro_or_future1, coro_or_future2, coro_or_future3, return_exceptions)`. The annotated result is `Future[tuple[_T1, _T2, _T3]]`.
  """
  ...

def gather(coro_or_future1: _FutureLike[_T1], coro_or_future2: _FutureLike[_T2], coro_or_future3: _FutureLike[_T3], coro_or_future4: _FutureLike[_T4], /, *, return_exceptions: Literal[False]=False) -> Future[tuple[_T1, _T2, _T3, _T4]]:
  """
  Call `asyncio.gather(coro_or_future1, coro_or_future2, coro_or_future3, coro_or_future4, return_exceptions)`. The annotated result is `Future[tuple[_T1, _T2, _T3, _T4]]`.
  """
  ...

def gather(coro_or_future1: _FutureLike[_T1], coro_or_future2: _FutureLike[_T2], coro_or_future3: _FutureLike[_T3], coro_or_future4: _FutureLike[_T4], coro_or_future5: _FutureLike[_T5], /, *, return_exceptions: Literal[False]=False) -> Future[tuple[_T1, _T2, _T3, _T4, _T5]]:
  """
  Call `asyncio.gather(coro_or_future1, coro_or_future2, coro_or_future3, coro_or_future4, coro_or_future5, return_exceptions)`. The annotated result is `Future[tuple[_T1, _T2, _T3, _T4, _T5]]`.
  """
  ...

def gather(coro_or_future1: _FutureLike[_T1], coro_or_future2: _FutureLike[_T2], coro_or_future3: _FutureLike[_T3], coro_or_future4: _FutureLike[_T4], coro_or_future5: _FutureLike[_T5], coro_or_future6: _FutureLike[_T6], /, *, return_exceptions: Literal[False]=False) -> Future[tuple[_T1, _T2, _T3, _T4, _T5, _T6]]:
  """
  Call `asyncio.gather(coro_or_future1, coro_or_future2, coro_or_future3, coro_or_future4, coro_or_future5, coro_or_future6, return_exceptions)`. The annotated result is `Future[tuple[_T1, _T2, _T3, _T4, _T5, _T6]]`.
  """
  ...

def gather(*coros_or_futures: _FutureLike[_T], return_exceptions: Literal[False]=False) -> Future[list[_T]]:
  """
  Call `asyncio.gather(return_exceptions)`. The annotated result is `Future[list[_T]]`.
  """
  ...

def gather(coro_or_future1: _FutureLike[_T1], /, *, return_exceptions: bool) -> Future[tuple[_T1 | BaseException]]:
  """
  Call `asyncio.gather(coro_or_future1, return_exceptions)`. The annotated result is `Future[tuple[_T1 | BaseException]]`.
  """
  ...

def gather(coro_or_future1: _FutureLike[_T1], coro_or_future2: _FutureLike[_T2], /, *, return_exceptions: bool) -> Future[tuple[_T1 | BaseException, _T2 | BaseException]]:
  """
  Call `asyncio.gather(coro_or_future1, coro_or_future2, return_exceptions)`. The annotated result is `Future[tuple[_T1 | BaseException, _T2 | BaseException]]`.
  """
  ...

def gather(coro_or_future1: _FutureLike[_T1], coro_or_future2: _FutureLike[_T2], coro_or_future3: _FutureLike[_T3], /, *, return_exceptions: bool) -> Future[tuple[_T1 | BaseException, _T2 | BaseException, _T3 | BaseException]]:
  """
  Call `asyncio.gather(coro_or_future1, coro_or_future2, coro_or_future3, return_exceptions)`. The annotated result is `Future[tuple[_T1 | BaseException, _T2 | BaseException, _T3 | BaseException]]`.
  """
  ...

def gather(coro_or_future1: _FutureLike[_T1], coro_or_future2: _FutureLike[_T2], coro_or_future3: _FutureLike[_T3], coro_or_future4: _FutureLike[_T4], /, *, return_exceptions: bool) -> Future[tuple[_T1 | BaseException, _T2 | BaseException, _T3 | BaseException, _T4 | BaseException]]:
  """
  Call `asyncio.gather(coro_or_future1, coro_or_future2, coro_or_future3, coro_or_future4, return_exceptions)`. The annotated result is `Future[tuple[_T1 | BaseException, _T2 | BaseException, _T3 | BaseException, _T4 | BaseException]]`.
  """
  ...

def gather(coro_or_future1: _FutureLike[_T1], coro_or_future2: _FutureLike[_T2], coro_or_future3: _FutureLike[_T3], coro_or_future4: _FutureLike[_T4], coro_or_future5: _FutureLike[_T5], /, *, return_exceptions: bool) -> Future[tuple[_T1 | BaseException, _T2 | BaseException, _T3 | BaseException, _T4 | BaseException, _T5 | BaseException]]:
  """
  Call `asyncio.gather(coro_or_future1, coro_or_future2, coro_or_future3, coro_or_future4, coro_or_future5, return_exceptions)`. The annotated result is `Future[tuple[_T1 | BaseException, _T2 | BaseException, _T3 | BaseException, _T4 | BaseException, _T5 | BaseException]]`.
  """
  ...

def gather(coro_or_future1: _FutureLike[_T1], coro_or_future2: _FutureLike[_T2], coro_or_future3: _FutureLike[_T3], coro_or_future4: _FutureLike[_T4], coro_or_future5: _FutureLike[_T5], coro_or_future6: _FutureLike[_T6], /, *, return_exceptions: bool) -> Future[tuple[_T1 | BaseException, _T2 | BaseException, _T3 | BaseException, _T4 | BaseException, _T5 | BaseException, _T6 | BaseException]]:
  """
  Call `asyncio.gather(coro_or_future1, coro_or_future2, coro_or_future3, coro_or_future4, coro_or_future5, coro_or_future6, return_exceptions)`. The annotated result is `Future[tuple[_T1 | BaseException, _T2 | BaseException, _T3 | BaseException, _T4 | BaseException, _T5 | BaseException, _T6 | BaseException]]`.
  """
  ...

def gather(*coros_or_futures: _FutureLike[_T], return_exceptions: bool) -> Future[list[_T | BaseException]]:
  """
  Call `asyncio.gather(return_exceptions)`. The annotated result is `Future[list[_T | BaseException]]`.
  """
  ...

def run_coroutine_threadsafe(coro: Coroutine[Any, Any, _T], loop: AbstractEventLoop) -> concurrent.futures.Future[_T]:
  """
  Submit a coroutine to the given event loop.  Thread-safe.
  """
  ...

def shield(arg: _FutureLike[_T]) -> Future[_T]:
  """
  Call `asyncio.shield(arg)`. The annotated result is `Future[_T]`.
  """
  ...

async def sleep(delay: float) -> None:
  """
  Block for *delay* seconds.
  """
  ...

async def sleep(delay: float, result: _T) -> _T:
  """
  Block for *delay* seconds.
  """
  ...

async def wait_for(fut: _FutureLike[_T], timeout: float | None) -> _T:
  """
  Wait for the *aw* awaitable to complete with a timeout.
  """
  ...

async def wait(fs: Iterable[_FT], *, timeout: float | None=None, return_when: str='ALL_COMPLETED') -> tuple[set[_FT], set[_FT]]:
  """
  Run `asyncio.Future` and `asyncio.Task` instances in the *aws* iterable concurrently and block until the condition specified by *return_when*.
  """
  ...

async def wait(fs: Iterable[_FT], *, timeout: float | None=None, return_when: str='ALL_COMPLETED') -> tuple[set[_FT], set[_FT]]:
  """
  Run `asyncio.Future` and `asyncio.Task` instances in the *aws* iterable concurrently and block until the condition specified by *return_when*.
  """
  ...

async def wait(fs: Iterable[Awaitable[_T]], *, timeout: float | None=None, return_when: str='ALL_COMPLETED') -> tuple[set[Task[_T]], set[Task[_T]]]:
  """
  Run `asyncio.Future` and `asyncio.Task` instances in the *aws* iterable concurrently and block until the condition specified by *return_when*.
  """
  ...

def all_tasks(loop: AbstractEventLoop | None=None) -> set[Task[Any]]:
  """
  Return a set of not yet finished `Task` objects run by the loop.
  """
  ...

def create_task(coro: _CoroutineLike[_T], *, name: str | None=None, context: Context | None=None, eager_start: bool | None=None) -> Task[_T]:
  """
  Wrap the *coro* coroutine into a `Task` and schedule its execution.  Return the Task object.
  """
  ...

def create_task(coro: _CoroutineLike[_T], *, name: str | None=None, context: Context | None=None) -> Task[_T]:
  """
  Wrap the *coro* coroutine into a `Task` and schedule its execution.  Return the Task object.
  """
  ...

def create_task(coro: _CoroutineLike[_T], *, name: str | None=None) -> Task[_T]:
  """
  Wrap the *coro* coroutine into a `Task` and schedule its execution.  Return the Task object.
  """
  ...

def current_task(loop: AbstractEventLoop | None=None) -> Task[Any] | None:
  """
  Return the currently running `Task` instance, or `None` if no task is running.
  """
  ...

def eager_task_factory(loop: AbstractEventLoop | None, coro: _TaskCompatibleCoro[_T_co], *, name: str | None=None, context: Context | None=None, eager_start: bool=True) -> Task[_T_co]:
  """
  A task factory for eager task execution.
  """
  ...

def eager_task_factory(loop: AbstractEventLoop | None, coro: _TaskCompatibleCoro[_T_co], *, name: str | None=None, context: Context | None=None) -> Task[_T_co]:
  """
  A task factory for eager task execution.
  """
  ...

def create_eager_task_factory(custom_task_constructor: _CustomTaskConstructor[_TaskT_co]) -> _EagerTaskFactoryType[_TaskT_co]:
  """
  Create an eager task factory, similar to `eager_task_factory`, using the provided *custom_task_constructor* when creating a new task instead of the default `Task`.
  """
  ...

class Task:
  """
  A Future-like object that runs a Python
  """

  def get_coro(self) -> _TaskCompatibleCoro[_T_co] | None:
    """
    Return the coroutine object wrapped by the `Task`.
    """
    ...

  def get_coro(self) -> _TaskCompatibleCoro[_T_co]:
    """
    Return the coroutine object wrapped by the `Task`.
    """
    ...

  def get_name(self) -> str:
    """
    Return the name of the Task.
    """
    ...

  def set_name(self, value: object, /) -> None:
    """
    Set the name of the Task.
    """
    ...

  def get_context(self) -> Context:
    """
    Return the `contextvars.Context` object associated with the task.
    """
    ...

  def get_stack(self, *, limit: int | None=None) -> list[FrameType]:
    """
    Return the list of stack frames for this Task.
    """
    ...

  def print_stack(self, *, limit: int | None=None, file: TextIO | None=None) -> None:
    """
    Print the stack or traceback for this Task.
    """
    ...

  def cancelling(self) -> int:
    """
    Return the number of pending cancellation requests to this Task, i.e., the number of calls to `cancel` less the number of
    """
    ...

  def uncancel(self) -> int:
    """
    Decrement the count of cancellation requests to this Task.
    """
    ...

async def to_thread(func: Callable[_P, _R], /, *args: _P.args, **kwargs: _P.kwargs) -> _R:
  """
  Asynchronously run function *func* in a separate thread.
  """
  ...

class BaseTransport:
  """
  Base class for all transports.  Contains methods that all asyncio transports share.
  """

  def get_extra_info(self, name: str, default: Any=None) -> Any:
    """
    Return information about the transport or underlying resources it uses.
    """
    ...

  def is_closing(self) -> bool:
    """
    Return `True` if the transport is closing or is closed.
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
  A base transport for read-only connections.
  """

  def is_reading(self) -> bool:
    """
    Return `True` if the transport is receiving new data.
    """
    ...

  def pause_reading(self) -> None:
    """
    Pause the receiving end of the transport.  No data will be passed to the protocol's protocol.data_received() method until `resume_reading` is called.
    """
    ...

  def resume_reading(self) -> None:
    """
    Resume the receiving end.  The protocol's
    """
    ...

class WriteTransport(BaseTransport):
  """
  A base transport for write-only connections.
  """

  def set_write_buffer_limits(self, high: int | None=None, low: int | None=None) -> None:
    """
    Set the *high* and *low* watermarks for write flow control.
    """
    ...

  def get_write_buffer_size(self) -> int:
    """
    Return the current size of the output buffer used by the transport.
    """
    ...

  def get_write_buffer_limits(self) -> tuple[int, int]:
    """
    Get the *high* and *low* watermarks for write flow control. Return a tuple `(low, high)` where *low* and *high* are positive number of bytes.
    """
    ...

  def write(self, data: bytes | bytearray | memoryview[Any]) -> None:
    """
    Write some *data* bytes to the transport.
    """
    ...

  def writelines(self, list_of_data: Iterable[bytes | bytearray | memoryview[Any]]) -> None:
    """
    Write a list (or any iterable) of data bytes to the transport. This is functionally equivalent to calling `write` on each element yielded by the iterable, but may be implemented more efficiently.
    """
    ...

  def write_eof(self) -> None:
    """
    Close the write end of the transport after flushing all buffered data. Data may still be received.
    """
    ...

  def can_write_eof(self) -> bool:
    """
    Return `True` if the transport supports
    """
    ...

  def abort(self) -> None:
    """
    Close the transport immediately, without waiting for pending operations to complete.  Buffered data will be lost.  No more data will be received. The protocol's protocol.connection_lost() method will eventually be called with `None` as its argument.
    """
    ...

class Transport(ReadTransport, WriteTransport):
  """
  Interface representing a bidirectional transport, such as a TCP connection.
  """

class DatagramTransport(BaseTransport):
  """
  A transport for datagram (UDP) connections.
  """

  def sendto(self, data: bytes | bytearray | memoryview, addr: _Address | None=None) -> None:
    """
    Send the *data* bytes to the remote peer given by *addr* (a transport-dependent target address).  If *addr* is `None`, the data is sent to the target address given on transport creation.
    """
    ...

  def abort(self) -> None:
    """
    Close the transport immediately, without waiting for pending operations to complete.  Buffered data will be lost. No more data will be received.  The protocol's
    """
    ...

class SubprocessTransport(BaseTransport):
  """
  An abstraction to represent a connection between a parent and its child OS process.
  """

  def get_pid(self) -> int:
    """
    Return the subprocess process id as an integer.
    """
    ...

  def get_returncode(self) -> int | None:
    """
    Return the subprocess return code as an integer or `None` if it hasn't returned, which is similar to the
    """
    ...

  def get_pipe_transport(self, fd: int) -> BaseTransport | None:
    """
    Call `obj.get_pipe_transport(fd)` on a `SubprocessTransport` instance. Check for `None` before using the result.
    """
    ...

  def send_signal(self, signal: int) -> None:
    """
    Send the *signal* number to the subprocess, as in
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

class FrameCallGraphEntry:
  """
  Use `asyncio.FrameCallGraphEntry` in annotations or in `isinstance(value, asyncio.FrameCallGraphEntry)` for runtime classes.
  """

  frame: FrameType
  """
  Read `value.frame` on a `FrameCallGraphEntry` instance. The annotated type is `FrameType`.
  """

class FutureCallGraph:
  """
  Use `asyncio.FutureCallGraph` in annotations or in `isinstance(value, asyncio.FutureCallGraph)` for runtime classes.
  """

  future: Future[Any]
  """
  Read `value.future` on a `FutureCallGraph` instance. The annotated type is `Future[Any]`.
  """

  call_stack: tuple[FrameCallGraphEntry, ...]
  """
  Read `value.call_stack` on a `FutureCallGraph` instance. The annotated type is `tuple[FrameCallGraphEntry, ...]`.
  """

  awaited_by: tuple[FutureCallGraph, ...]
  """
  Read `value.awaited_by` on a `FutureCallGraph` instance. The annotated type is `tuple[FutureCallGraph, ...]`.
  """

def capture_call_graph(future: None=None, /, *, depth: int=1, limit: int | None=None) -> FutureCallGraph | None:
  """
  Capture the async call graph for the current task or the provided
  """
  ...

def capture_call_graph(future: Future[Any], /, *, depth: int=1, limit: int | None=None) -> FutureCallGraph | None:
  """
  Capture the async call graph for the current task or the provided
  """
  ...

def format_call_graph(future: Future[Any] | None=None, /, *, depth: int=1, limit: int | None=None) -> str:
  """
  Like `print_call_graph`, but returns a string. If *future* is `None` and there's no current task, the function returns an empty string.
  """
  ...

def print_call_graph(future: Future[Any] | None=None, /, *, file: SupportsWrite[str] | None=None, depth: int=1, limit: int | None=None) -> None:
  """
  Print the async call graph for the current task or the provided
  """
  ...

class TaskGroup:
  """
  An asynchronous context manager holding a group of tasks. Tasks can be added to the group using `create_task`. All tasks are awaited when the context manager exits.
  """

  def create_task(self, coro: _CoroutineLike[_T], *, name: str | None=None, context: Context | None=None, eager_start: bool | None=None) -> Task[_T]:
    """
    Create a task in this task group. The signature matches that of `asyncio.create_task`. If the task group is inactive (e.g. not yet entered, already finished, or in the process of shutting down), we will close the given `coro` and raise `RuntimeError`.
    """
    ...

  def create_task(self, coro: _CoroutineLike[_T], *, name: str | None=None, context: Context | None=None) -> Task[_T]:
    """
    Create a task in this task group. The signature matches that of `asyncio.create_task`. If the task group is inactive (e.g. not yet entered, already finished, or in the process of shutting down), we will close the given `coro` and raise `RuntimeError`.
    """
    ...

  def cancel(self) -> None:
    """
    Call `obj.cancel()` on a `TaskGroup` instance. The operation returns no value.
    """
    ...

class Timeout:
  """
  An asynchronous context manager for cancelling overdue coroutines.
  """

  def when(self) -> float | None:
    """
    Return the current deadline, or `None` if the current deadline is not set.
    """
    ...

  def reschedule(self, when: float | None) -> None:
    """
    Reschedule the timeout.
    """
    ...

  def expired(self) -> bool:
    """
    Return whether the context manager has exceeded its deadline (expired).
    """
    ...

def timeout(delay: float | None) -> Timeout:
  """
  Return an asynchronous context manager that can be used to limit the amount of time spent waiting on something.
  """
  ...

def timeout_at(when: float | None) -> Timeout:
  """
  Similar to `asyncio.timeout`, except *when* is the absolute time to stop waiting, or `None`.
  """
  ...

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
Reference `asyncio.CONNECT_PIPE_INIT_DELAY` by name instead of assuming a particular numeric value. Check availability with `hasattr(asyncio, 'CONNECT_PIPE_INIT_DELAY')` on other platforms.
"""

CONNECT_PIPE_MAX_DELAY: float
"""
Reference `asyncio.CONNECT_PIPE_MAX_DELAY` by name instead of assuming a particular numeric value. Check availability with `hasattr(asyncio, 'CONNECT_PIPE_MAX_DELAY')` on other platforms.
"""

class PipeServer:
  """
  Use `asyncio.PipeServer` in annotations or in `isinstance(value, asyncio.PipeServer)` for runtime classes.
  """

  def closed(self) -> bool:
    """
    Call `obj.closed()` on a `PipeServer` instance. The annotated result is `bool`.
    """
    ...

  def close(self) -> None:
    """
    Call `obj.close()` on a `PipeServer` instance. The operation returns no value.
    """
    ...

class ProactorEventLoop:
  """
  A subclass of `AbstractEventLoop` for Windows that uses "I/O Completion Ports" (IOCP).
  """

  async def create_pipe_connection(self, protocol_factory: Callable[[], streams.StreamReaderProtocol], address: str) -> tuple[proactor_events._ProactorDuplexPipeTransport, streams.StreamReaderProtocol]:
    """Call `await obj.create_pipe_connection(protocol_factory, address)` on a `ProactorEventLoop` instance. The annotated result is `tuple[proactor_events._ProactorDuplexPipeTransport, streams.StreamReaderProtocol]`."""
    ...

  async def start_serving_pipe(self, protocol_factory: Callable[[], streams.StreamReaderProtocol], address: str) -> list[PipeServer]:
    """Call `await obj.start_serving_pipe(protocol_factory, address)` on a `ProactorEventLoop` instance. The annotated result is `list[PipeServer]`."""
    ...

class IocpProactor:
  """
  Use `asyncio.IocpProactor` in annotations or in `isinstance(value, asyncio.IocpProactor)` for runtime classes.
  """

  def set_loop(self, loop: events.AbstractEventLoop) -> None:
    """
    Call `obj.set_loop(loop)` on a `IocpProactor` instance. The operation returns no value.
    """
    ...

  def select(self, timeout: int | None=None) -> list[futures.Future[Any]]:
    """
    Call `obj.select(timeout)` on a `IocpProactor` instance. The annotated result is `list[futures.Future[Any]]`.
    """
    ...

  def recv(self, conn: socket.socket, nbytes: int, flags: int=0) -> futures.Future[bytes]:
    """
    Call `obj.recv(conn, nbytes, flags)` on a `IocpProactor` instance. The annotated result is `futures.Future[bytes]`.
    """
    ...

  def recv_into(self, conn: socket.socket, buf: WriteableBuffer, flags: int=0) -> futures.Future[Any]:
    """
    Call `obj.recv_into(conn, buf, flags)` on a `IocpProactor` instance. The annotated result is `futures.Future[Any]`.
    """
    ...

  def recvfrom(self, conn: socket.socket, nbytes: int, flags: int=0) -> futures.Future[tuple[bytes, socket._RetAddress]]:
    """
    Call `obj.recvfrom(conn, nbytes, flags)` on a `IocpProactor` instance. The annotated result is `futures.Future[tuple[bytes, socket._RetAddress]]`.
    """
    ...

  def sendto(self, conn: socket.socket, buf: ReadableBuffer, flags: int=0, addr: socket._Address | None=None) -> futures.Future[int]:
    """
    Call `obj.sendto(conn, buf, flags, addr)` on a `IocpProactor` instance. The annotated result is `futures.Future[int]`.
    """
    ...

  def send(self, conn: socket.socket, buf: WriteableBuffer, flags: int=0) -> futures.Future[Any]:
    """
    Call `obj.send(conn, buf, flags)` on a `IocpProactor` instance. The annotated result is `futures.Future[Any]`.
    """
    ...

  def accept(self, listener: socket.socket) -> futures.Future[Any]:
    """
    Call `obj.accept(listener)` on a `IocpProactor` instance. The annotated result is `futures.Future[Any]`.
    """
    ...

  def connect(self, conn: socket.socket, address: tuple[Incomplete, Incomplete] | tuple[Incomplete, Incomplete, Incomplete, Incomplete]) -> futures.Future[Any]:
    """
    Call `obj.connect(conn, address)` on a `IocpProactor` instance. The annotated result is `futures.Future[Any]`.
    """
    ...

  def sendfile(self, sock: socket.socket, file: IO[bytes], offset: int, count: int) -> futures.Future[Any]:
    """
    Call `obj.sendfile(sock, file, offset, count)` on a `IocpProactor` instance. The annotated result is `futures.Future[Any]`.
    """
    ...

  def accept_pipe(self, pipe: socket.socket) -> futures.Future[Any]:
    """
    Call `obj.accept_pipe(pipe)` on a `IocpProactor` instance. The annotated result is `futures.Future[Any]`.
    """
    ...

  async def connect_pipe(self, address: str) -> windows_utils.PipeHandle:
    """Call `await obj.connect_pipe(address)` on a `IocpProactor` instance. The annotated result is `windows_utils.PipeHandle`."""
    ...

  def wait_for_handle(self, handle: windows_utils.PipeHandle, timeout: int | None=None) -> bool:
    """
    Call `obj.wait_for_handle(handle, timeout)` on a `IocpProactor` instance. The annotated result is `bool`.
    """
    ...

  def close(self) -> None:
    """
    Call `obj.close()` on a `IocpProactor` instance. The operation returns no value.
    """
    ...

  def recvfrom_into(self, conn: socket.socket, buf: WriteableBuffer, flags: int=0) -> futures.Future[tuple[int, socket._RetAddress]]:
    """
    Call `obj.recvfrom_into(conn, buf, flags)` on a `IocpProactor` instance. The annotated result is `futures.Future[tuple[int, socket._RetAddress]]`.
    """
    ...

SelectorEventLoop: _WindowsSelectorEventLoop
"""
Declared as `SelectorEventLoop = _WindowsSelectorEventLoop`.
"""

EventLoop: ProactorEventLoop
"""
Declared as `EventLoop = ProactorEventLoop`.
"""

class AbstractChildWatcher:
  """
  Use `asyncio.AbstractChildWatcher` in annotations or in `isinstance(value, asyncio.AbstractChildWatcher)` for runtime classes.
  """

  def add_child_handler(self, pid: int, callback: Callable[[int, int, Unpack[_Ts]], object], *args: Unpack[_Ts]) -> None:
    """
    Call `obj.add_child_handler(pid, callback)` on a `AbstractChildWatcher` instance. The operation returns no value.
    """
    ...

  def remove_child_handler(self, pid: int) -> bool:
    """
    Call `obj.remove_child_handler(pid)` on a `AbstractChildWatcher` instance. The annotated result is `bool`.
    """
    ...

  def attach_loop(self, loop: events.AbstractEventLoop | None) -> None:
    """
    Call `obj.attach_loop(loop)` on a `AbstractChildWatcher` instance. The operation returns no value.
    """
    ...

  def close(self) -> None:
    """
    Call `obj.close()` on a `AbstractChildWatcher` instance. The operation returns no value.
    """
    ...

  def is_active(self) -> bool:
    """
    Call `obj.is_active()` on a `AbstractChildWatcher` instance. The annotated result is `bool`.
    """
    ...

class AbstractChildWatcher:
  """
  Use `asyncio.AbstractChildWatcher` in annotations or in `isinstance(value, asyncio.AbstractChildWatcher)` for runtime classes.
  """

  def add_child_handler(self, pid: int, callback: Callable[[int, int, Unpack[_Ts]], object], *args: Unpack[_Ts]) -> None:
    """
    Call `obj.add_child_handler(pid, callback)` on a `AbstractChildWatcher` instance. The operation returns no value.
    """
    ...

  def remove_child_handler(self, pid: int) -> bool:
    """
    Call `obj.remove_child_handler(pid)` on a `AbstractChildWatcher` instance. The annotated result is `bool`.
    """
    ...

  def attach_loop(self, loop: events.AbstractEventLoop | None) -> None:
    """
    Call `obj.attach_loop(loop)` on a `AbstractChildWatcher` instance. The operation returns no value.
    """
    ...

  def close(self) -> None:
    """
    Call `obj.close()` on a `AbstractChildWatcher` instance. The operation returns no value.
    """
    ...

  def is_active(self) -> bool:
    """
    Call `obj.is_active()` on a `AbstractChildWatcher` instance. The annotated result is `bool`.
    """
    ...

class BaseChildWatcher(AbstractChildWatcher):
  """
  Use `asyncio.BaseChildWatcher` in annotations or in `isinstance(value, asyncio.BaseChildWatcher)` for runtime classes. Base types: `AbstractChildWatcher`.
  """

  def close(self) -> None:
    """
    Call `obj.close()` on a `BaseChildWatcher` instance. The operation returns no value.
    """
    ...

  def is_active(self) -> bool:
    """
    Call `obj.is_active()` on a `BaseChildWatcher` instance. The annotated result is `bool`.
    """
    ...

  def attach_loop(self, loop: events.AbstractEventLoop | None) -> None:
    """
    Call `obj.attach_loop(loop)` on a `BaseChildWatcher` instance. The operation returns no value.
    """
    ...

class SafeChildWatcher(BaseChildWatcher):
  """
  Use `asyncio.SafeChildWatcher` in annotations or in `isinstance(value, asyncio.SafeChildWatcher)` for runtime classes. Base types: `BaseChildWatcher`.
  """

  def add_child_handler(self, pid: int, callback: Callable[[int, int, Unpack[_Ts]], object], *args: Unpack[_Ts]) -> None:
    """
    Call `obj.add_child_handler(pid, callback)` on a `SafeChildWatcher` instance. The operation returns no value.
    """
    ...

  def remove_child_handler(self, pid: int) -> bool:
    """
    Call `obj.remove_child_handler(pid)` on a `SafeChildWatcher` instance. The annotated result is `bool`.
    """
    ...

class FastChildWatcher(BaseChildWatcher):
  """
  Use `asyncio.FastChildWatcher` in annotations or in `isinstance(value, asyncio.FastChildWatcher)` for runtime classes. Base types: `BaseChildWatcher`.
  """

  def add_child_handler(self, pid: int, callback: Callable[[int, int, Unpack[_Ts]], object], *args: Unpack[_Ts]) -> None:
    """
    Call `obj.add_child_handler(pid, callback)` on a `FastChildWatcher` instance. The operation returns no value.
    """
    ...

  def remove_child_handler(self, pid: int) -> bool:
    """
    Call `obj.remove_child_handler(pid)` on a `FastChildWatcher` instance. The annotated result is `bool`.
    """
    ...

class BaseChildWatcher(AbstractChildWatcher):
  """
  Use `asyncio.BaseChildWatcher` in annotations or in `isinstance(value, asyncio.BaseChildWatcher)` for runtime classes. Base types: `AbstractChildWatcher`.
  """

  def close(self) -> None:
    """
    Call `obj.close()` on a `BaseChildWatcher` instance. The operation returns no value.
    """
    ...

  def is_active(self) -> bool:
    """
    Call `obj.is_active()` on a `BaseChildWatcher` instance. The annotated result is `bool`.
    """
    ...

  def attach_loop(self, loop: events.AbstractEventLoop | None) -> None:
    """
    Call `obj.attach_loop(loop)` on a `BaseChildWatcher` instance. The operation returns no value.
    """
    ...

class SafeChildWatcher(BaseChildWatcher):
  """
  Use `asyncio.SafeChildWatcher` in annotations or in `isinstance(value, asyncio.SafeChildWatcher)` for runtime classes. Base types: `BaseChildWatcher`.
  """

  def add_child_handler(self, pid: int, callback: Callable[[int, int, Unpack[_Ts]], object], *args: Unpack[_Ts]) -> None:
    """
    Call `obj.add_child_handler(pid, callback)` on a `SafeChildWatcher` instance. The operation returns no value.
    """
    ...

  def remove_child_handler(self, pid: int) -> bool:
    """
    Call `obj.remove_child_handler(pid)` on a `SafeChildWatcher` instance. The annotated result is `bool`.
    """
    ...

class FastChildWatcher(BaseChildWatcher):
  """
  Use `asyncio.FastChildWatcher` in annotations or in `isinstance(value, asyncio.FastChildWatcher)` for runtime classes. Base types: `BaseChildWatcher`.
  """

  def add_child_handler(self, pid: int, callback: Callable[[int, int, Unpack[_Ts]], object], *args: Unpack[_Ts]) -> None:
    """
    Call `obj.add_child_handler(pid, callback)` on a `FastChildWatcher` instance. The operation returns no value.
    """
    ...

  def remove_child_handler(self, pid: int) -> bool:
    """
    Call `obj.remove_child_handler(pid)` on a `FastChildWatcher` instance. The annotated result is `bool`.
    """
    ...

class MultiLoopChildWatcher(AbstractChildWatcher):
  """
  Use `asyncio.MultiLoopChildWatcher` in annotations or in `isinstance(value, asyncio.MultiLoopChildWatcher)` for runtime classes. Base types: `AbstractChildWatcher`.
  """

  def is_active(self) -> bool:
    """
    Call `obj.is_active()` on a `MultiLoopChildWatcher` instance. The annotated result is `bool`.
    """
    ...

  def close(self) -> None:
    """
    Call `obj.close()` on a `MultiLoopChildWatcher` instance. The operation returns no value.
    """
    ...

  def add_child_handler(self, pid: int, callback: Callable[[int, int, Unpack[_Ts]], object], *args: Unpack[_Ts]) -> None:
    """
    Call `obj.add_child_handler(pid, callback)` on a `MultiLoopChildWatcher` instance. The operation returns no value.
    """
    ...

  def remove_child_handler(self, pid: int) -> bool:
    """
    Call `obj.remove_child_handler(pid)` on a `MultiLoopChildWatcher` instance. The annotated result is `bool`.
    """
    ...

  def attach_loop(self, loop: events.AbstractEventLoop | None) -> None:
    """
    Call `obj.attach_loop(loop)` on a `MultiLoopChildWatcher` instance. The operation returns no value.
    """
    ...

class ThreadedChildWatcher(AbstractChildWatcher):
  """
  Use `asyncio.ThreadedChildWatcher` in annotations or in `isinstance(value, asyncio.ThreadedChildWatcher)` for runtime classes. Base types: `AbstractChildWatcher`.
  """

  def is_active(self) -> Literal[True]:
    """
    Call `obj.is_active()` on a `ThreadedChildWatcher` instance. The annotated result is `Literal[True]`.
    """
    ...

  def close(self) -> None:
    """
    Call `obj.close()` on a `ThreadedChildWatcher` instance. The operation returns no value.
    """
    ...

  def add_child_handler(self, pid: int, callback: Callable[[int, int, Unpack[_Ts]], object], *args: Unpack[_Ts]) -> None:
    """
    Call `obj.add_child_handler(pid, callback)` on a `ThreadedChildWatcher` instance. The operation returns no value.
    """
    ...

  def remove_child_handler(self, pid: int) -> bool:
    """
    Call `obj.remove_child_handler(pid)` on a `ThreadedChildWatcher` instance. The annotated result is `bool`.
    """
    ...

  def attach_loop(self, loop: events.AbstractEventLoop | None) -> None:
    """
    Call `obj.attach_loop(loop)` on a `ThreadedChildWatcher` instance. The operation returns no value.
    """
    ...

class PidfdChildWatcher(AbstractChildWatcher):
  """
  Use `asyncio.PidfdChildWatcher` in annotations or in `isinstance(value, asyncio.PidfdChildWatcher)` for runtime classes. Base types: `AbstractChildWatcher`.
  """

  def is_active(self) -> bool:
    """
    Call `obj.is_active()` on a `PidfdChildWatcher` instance. The annotated result is `bool`.
    """
    ...

  def close(self) -> None:
    """
    Call `obj.close()` on a `PidfdChildWatcher` instance. The operation returns no value.
    """
    ...

  def attach_loop(self, loop: events.AbstractEventLoop | None) -> None:
    """
    Call `obj.attach_loop(loop)` on a `PidfdChildWatcher` instance. The operation returns no value.
    """
    ...

  def add_child_handler(self, pid: int, callback: Callable[[int, int, Unpack[_Ts]], object], *args: Unpack[_Ts]) -> None:
    """
    Call `obj.add_child_handler(pid, callback)` on a `PidfdChildWatcher` instance. The operation returns no value.
    """
    ...

  def remove_child_handler(self, pid: int) -> bool:
    """
    Call `obj.remove_child_handler(pid)` on a `PidfdChildWatcher` instance. The annotated result is `bool`.
    """
    ...

class MultiLoopChildWatcher(AbstractChildWatcher):
  """
  Use `asyncio.MultiLoopChildWatcher` in annotations or in `isinstance(value, asyncio.MultiLoopChildWatcher)` for runtime classes. Base types: `AbstractChildWatcher`.
  """

  def is_active(self) -> bool:
    """
    Call `obj.is_active()` on a `MultiLoopChildWatcher` instance. The annotated result is `bool`.
    """
    ...

  def close(self) -> None:
    """
    Call `obj.close()` on a `MultiLoopChildWatcher` instance. The operation returns no value.
    """
    ...

  def add_child_handler(self, pid: int, callback: Callable[[int, int, Unpack[_Ts]], object], *args: Unpack[_Ts]) -> None:
    """
    Call `obj.add_child_handler(pid, callback)` on a `MultiLoopChildWatcher` instance. The operation returns no value.
    """
    ...

  def remove_child_handler(self, pid: int) -> bool:
    """
    Call `obj.remove_child_handler(pid)` on a `MultiLoopChildWatcher` instance. The annotated result is `bool`.
    """
    ...

  def attach_loop(self, loop: events.AbstractEventLoop | None) -> None:
    """
    Call `obj.attach_loop(loop)` on a `MultiLoopChildWatcher` instance. The operation returns no value.
    """
    ...

class ThreadedChildWatcher(AbstractChildWatcher):
  """
  Use `asyncio.ThreadedChildWatcher` in annotations or in `isinstance(value, asyncio.ThreadedChildWatcher)` for runtime classes. Base types: `AbstractChildWatcher`.
  """

  def is_active(self) -> Literal[True]:
    """
    Call `obj.is_active()` on a `ThreadedChildWatcher` instance. The annotated result is `Literal[True]`.
    """
    ...

  def close(self) -> None:
    """
    Call `obj.close()` on a `ThreadedChildWatcher` instance. The operation returns no value.
    """
    ...

  def add_child_handler(self, pid: int, callback: Callable[[int, int, Unpack[_Ts]], object], *args: Unpack[_Ts]) -> None:
    """
    Call `obj.add_child_handler(pid, callback)` on a `ThreadedChildWatcher` instance. The operation returns no value.
    """
    ...

  def remove_child_handler(self, pid: int) -> bool:
    """
    Call `obj.remove_child_handler(pid)` on a `ThreadedChildWatcher` instance. The annotated result is `bool`.
    """
    ...

  def attach_loop(self, loop: events.AbstractEventLoop | None) -> None:
    """
    Call `obj.attach_loop(loop)` on a `ThreadedChildWatcher` instance. The operation returns no value.
    """
    ...

class PidfdChildWatcher(AbstractChildWatcher):
  """
  Use `asyncio.PidfdChildWatcher` in annotations or in `isinstance(value, asyncio.PidfdChildWatcher)` for runtime classes. Base types: `AbstractChildWatcher`.
  """

  def is_active(self) -> bool:
    """
    Call `obj.is_active()` on a `PidfdChildWatcher` instance. The annotated result is `bool`.
    """
    ...

  def close(self) -> None:
    """
    Call `obj.close()` on a `PidfdChildWatcher` instance. The operation returns no value.
    """
    ...

  def attach_loop(self, loop: events.AbstractEventLoop | None) -> None:
    """
    Call `obj.attach_loop(loop)` on a `PidfdChildWatcher` instance. The operation returns no value.
    """
    ...

  def add_child_handler(self, pid: int, callback: Callable[[int, int, Unpack[_Ts]], object], *args: Unpack[_Ts]) -> None:
    """
    Call `obj.add_child_handler(pid, callback)` on a `PidfdChildWatcher` instance. The operation returns no value.
    """
    ...

  def remove_child_handler(self, pid: int) -> bool:
    """
    Call `obj.remove_child_handler(pid)` on a `PidfdChildWatcher` instance. The annotated result is `bool`.
    """
    ...
