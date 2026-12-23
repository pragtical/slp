"""
Base implementation of event loop.
"""

class Server(AbstractServer):
  """
  Abstract server returned by create_server().
  """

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
    """Start accepting connections until the coroutine is cancelled. Cancellation of `serve_forever` task causes the server to be closed."""
    ...

  sockets: tuple[socket, ...]
  """
  List of socket-like objects, `asyncio.trsock.TransportSocket`, which the server is listening on.
  """

  def close(self) -> None:
    """
    Stop serving. This leaves existing connections open.
    """
    ...

  async def wait_closed(self) -> None:
    """Wait until server is closed and all connections are dropped."""
    ...

class BaseEventLoop(AbstractEventLoop):
  """
  Abstract event loop.
  """

  def run_forever(self) -> None:
    """
    Run until stop() is called.
    """
    ...

  def run_until_complete(self, future: _AwaitableLike[_T]) -> _T:
    """
    Run until the Future is done.
    """
    ...

  def stop(self) -> None:
    """
    Stop running the event loop.
    """
    ...

  def is_running(self) -> bool:
    """
    Returns True if the event loop is running.
    """
    ...

  def is_closed(self) -> bool:
    """
    Returns True if the event loop was closed.
    """
    ...

  def close(self) -> None:
    """
    Close the event loop.
    """
    ...

  async def shutdown_asyncgens(self) -> None:
    """Shutdown all active asynchronous generators."""
    ...

  def call_soon(self, callback: Callable[[Unpack[_Ts]], object], *args: Unpack[_Ts], context: Context | None=None) -> Handle:
    """
    Arrange for a callback to be called as soon as possible.
    """
    ...

  def call_later(self, delay: float, callback: Callable[[Unpack[_Ts]], object], *args: Unpack[_Ts], context: Context | None=None) -> TimerHandle:
    """
    Arrange for a callback to be called at a given time.
    """
    ...

  def call_at(self, when: float, callback: Callable[[Unpack[_Ts]], object], *args: Unpack[_Ts], context: Context | None=None) -> TimerHandle:
    """
    Like call_later(), but uses an absolute time.
    """
    ...

  def time(self) -> float:
    """
    Return the time according to the event loop's clock.
    """
    ...

  def create_future(self) -> Future[Any]:
    """
    Create a Future object attached to the loop.
    """
    ...

  def create_task(self, coro: _CoroutineLike[_T], *, name: object=None, context: Context | None=None, eager_start: bool | None=None) -> Task[_T]:
    """
    Schedule or begin executing a coroutine object.
    """
    ...

  def create_task(self, coro: _CoroutineLike[_T], *, name: object=None, context: Context | None=None) -> Task[_T]:
    """
    Schedule or begin executing a coroutine object.
    """
    ...

  def create_task(self, coro: _CoroutineLike[_T], *, name: object=None) -> Task[_T]:
    """
    Schedule or begin executing a coroutine object.
    """
    ...

  def set_task_factory(self, factory: _TaskFactory | None) -> None:
    """
    Set a task factory that will be used by loop.create_task().
    """
    ...

  def get_task_factory(self) -> _TaskFactory | None:
    """
    Return a task factory, or None if the default one is in use.
    """
    ...

  def call_soon_threadsafe(self, callback: Callable[[Unpack[_Ts]], object], *args: Unpack[_Ts], context: Context | None=None) -> Handle:
    """
    Like call_soon(), but thread-safe.
    """
    ...

  def run_in_executor(self, executor: Executor | None, func: Callable[[Unpack[_Ts]], _T], *args: Unpack[_Ts]) -> Future[_T]:
    """
    Arrange for *func* to be called in the specified executor passing *args* as positional arguments.
    """
    ...

  def set_default_executor(self, executor: ThreadPoolExecutor) -> None:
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

  async def create_connection(self, protocol_factory: Callable[[], _ProtocolT], host: str=..., port: int=..., *, ssl: _SSLContext=None, family: int=0, proto: int=0, flags: int=0, sock: None=None, local_addr: tuple[str, int] | None=None, server_hostname: str | None=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None, happy_eyeballs_delay: float | None=None, interleave: int | None=None, all_errors: bool=False) -> tuple[Transport, _ProtocolT]:
    """Connect to a TCP server."""
    ...

  async def create_connection(self, protocol_factory: Callable[[], _ProtocolT], host: None=None, port: None=None, *, ssl: _SSLContext=None, family: int=0, proto: int=0, flags: int=0, sock: socket, local_addr: None=None, server_hostname: str | None=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None, happy_eyeballs_delay: float | None=None, interleave: int | None=None, all_errors: bool=False) -> tuple[Transport, _ProtocolT]:
    """Connect to a TCP server."""
    ...

  async def create_connection(self, protocol_factory: Callable[[], _ProtocolT], host: str=..., port: int=..., *, ssl: _SSLContext=None, family: int=0, proto: int=0, flags: int=0, sock: None=None, local_addr: tuple[str, int] | None=None, server_hostname: str | None=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None, happy_eyeballs_delay: float | None=None, interleave: int | None=None) -> tuple[Transport, _ProtocolT]:
    """Connect to a TCP server."""
    ...

  async def create_connection(self, protocol_factory: Callable[[], _ProtocolT], host: None=None, port: None=None, *, ssl: _SSLContext=None, family: int=0, proto: int=0, flags: int=0, sock: socket, local_addr: None=None, server_hostname: str | None=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None, happy_eyeballs_delay: float | None=None, interleave: int | None=None) -> tuple[Transport, _ProtocolT]:
    """Connect to a TCP server."""
    ...

  async def create_connection(self, protocol_factory: Callable[[], _ProtocolT], host: str=..., port: int=..., *, ssl: _SSLContext=None, family: int=0, proto: int=0, flags: int=0, sock: None=None, local_addr: tuple[str, int] | None=None, server_hostname: str | None=None, ssl_handshake_timeout: float | None=None, happy_eyeballs_delay: float | None=None, interleave: int | None=None) -> tuple[Transport, _ProtocolT]:
    """Connect to a TCP server."""
    ...

  async def create_connection(self, protocol_factory: Callable[[], _ProtocolT], host: None=None, port: None=None, *, ssl: _SSLContext=None, family: int=0, proto: int=0, flags: int=0, sock: socket, local_addr: None=None, server_hostname: str | None=None, ssl_handshake_timeout: float | None=None, happy_eyeballs_delay: float | None=None, interleave: int | None=None) -> tuple[Transport, _ProtocolT]:
    """Connect to a TCP server."""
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
    """Upgrade transport to TLS."""
    ...

  async def connect_accepted_socket(self, protocol_factory: Callable[[], _ProtocolT], sock: socket, *, ssl: _SSLContext=None, ssl_handshake_timeout: float | None=None, ssl_shutdown_timeout: float | None=None) -> tuple[Transport, _ProtocolT]:
    """Wrap an already accepted connection into a transport/protocol pair."""
    ...

  async def start_tls(self, transport: BaseTransport, protocol: BaseProtocol, sslcontext: ssl.SSLContext, *, server_side: bool=False, server_hostname: str | None=None, ssl_handshake_timeout: float | None=None) -> Transport | None:
    """Upgrade transport to TLS."""
    ...

  async def connect_accepted_socket(self, protocol_factory: Callable[[], _ProtocolT], sock: socket, *, ssl: _SSLContext=None, ssl_handshake_timeout: float | None=None) -> tuple[Transport, _ProtocolT]:
    """Wrap an already accepted connection into a transport/protocol pair."""
    ...

  async def sock_sendfile(self, sock: socket, file: IO[bytes], offset: int=0, count: int | None=None, *, fallback: bool | None=True) -> int:
    """Send a file using high-performance `os.sendfile` if possible. Return the total number of bytes sent."""
    ...

  async def sendfile(self, transport: WriteTransport, file: IO[bytes], offset: int=0, count: int | None=None, *, fallback: bool=True) -> int:
    """Send a file to transport."""
    ...

  async def create_datagram_endpoint(self, protocol_factory: Callable[[], _ProtocolT], local_addr: tuple[str, int] | str | None=None, remote_addr: tuple[str, int] | str | None=None, *, family: int=0, proto: int=0, flags: int=0, reuse_port: bool | None=None, allow_broadcast: bool | None=None, sock: socket | None=None) -> tuple[DatagramTransport, _ProtocolT]:
    """Create datagram connection."""
    ...

  async def create_datagram_endpoint(self, protocol_factory: Callable[[], _ProtocolT], local_addr: tuple[str, int] | str | None=None, remote_addr: tuple[str, int] | str | None=None, *, family: int=0, proto: int=0, flags: int=0, reuse_address: bool | None=..., reuse_port: bool | None=None, allow_broadcast: bool | None=None, sock: socket | None=None) -> tuple[DatagramTransport, _ProtocolT]:
    """Create datagram connection."""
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
    Set handler as the new event loop exception handler.
    """
    ...

  def get_exception_handler(self) -> _ExceptionHandler | None:
    """
    Return an exception handler, or None if the default one is in use.
    """
    ...

  def default_exception_handler(self, context: _Context) -> None:
    """
    Default exception handler.
    """
    ...

  def call_exception_handler(self, context: _Context) -> None:
    """
    Call the current event loop's exception handler.
    """
    ...

  def get_debug(self) -> bool:
    """
    Returns `self._debug`.
    """
    ...

  def set_debug(self, enabled: bool) -> None:
    """
    Set the debug mode of the event loop.
    """
    ...

  async def shutdown_default_executor(self, timeout: float | None=None) -> None:
    """Schedule the shutdown of the default executor."""
    ...

  async def shutdown_default_executor(self) -> None:
    """Schedule the shutdown of the default executor."""
    ...
