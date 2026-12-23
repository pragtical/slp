"""
Removed in Python 3.12. Basic infrastructure for asynchronous socket service clients and servers.
"""

socket_map: _MapType
"""
Access `asyncore.socket_map` as a `_MapType` value after importing `asyncore`.
"""

class ExitNow(Exception):
  """
  Extends `Exception` for exit now. Refer to it as `asyncore.ExitNow` in annotations and type checks.
  """

def read(obj: Any) -> None:
  """
  Read data from the input configured on `asyncore`.
  """
  ...

def write(obj: Any) -> None:
  """
  Send data to the output configured on `asyncore`.
  """
  ...

def readwrite(obj: Any, flags: int) -> None:
  """
  Readwrite for `asyncore`. Call `asyncore.readwrite(obj, flags)`.
  """
  ...

def poll(timeout: float=0.0, map: _MapType | None=None) -> None:
  """
  Poll for `asyncore`. Call `asyncore.poll(timeout, map)`.
  """
  ...

def poll2(timeout: float=0.0, map: _MapType | None=None) -> None:
  """
  Poll2 for `asyncore`. Call `asyncore.poll2(timeout, map)`.
  """
  ...

poll3: poll2
"""
Declared as `poll3 = poll2`.
"""

def loop(timeout: float=30.0, use_poll: bool=False, map: _MapType | None=None, count: int | None=None) -> None:
  """
  Enter a polling loop that terminates after count passes or all open channels have been closed. All arguments are optional. The *count* parameter defaults to `None`, resulting in the loop terminating only when all channels have been closed. The *timeout* argument sets the timeout parameter for the appropriate `select.select` or `select.poll` call, measured in seconds; the default is 30 seconds.
  """
  ...

class dispatcher:
  """
  The `dispatcher` class is a thin wrapper around a low-level socket object. To make it more useful, it has a few methods for event-handling which are called from the asynchronous loop. Otherwise, it can be treated as a normal non-blocking socket object.
  """

  debug: bool
  """
  Read `value.debug` on a `dispatcher` instance. The annotated type is `bool`.
  """

  connected: bool
  """
  Read `value.connected` on a `dispatcher` instance. The annotated type is `bool`.
  """

  accepting: bool
  """
  Read `value.accepting` on a `dispatcher` instance. The annotated type is `bool`.
  """

  connecting: bool
  """
  Read `value.connecting` on a `dispatcher` instance. The annotated type is `bool`.
  """

  closing: bool
  """
  Read `value.closing` on a `dispatcher` instance. The annotated type is `bool`.
  """

  ignore_log_types: frozenset[str]
  """
  Read `value.ignore_log_types` on a `dispatcher` instance. The annotated type is `frozenset[str]`.
  """

  socket: _Socket | None
  """
  Read `value.socket` on a `dispatcher` instance. Handle `None` before using the value.
  """

  def add_channel(self, map: _MapType | None=None) -> None:
    """
    Register channel for `dispatcher`.
    """
    ...

  def del_channel(self, map: _MapType | None=None) -> None:
    """
    Del channel for `dispatcher`. For a `dispatcher` instance, call `obj.del_channel(map)`.
    """
    ...

  def create_socket(self, family: int=..., type: int=...) -> None:
    """
    This is identical to the creation of a normal socket, and will use the same options for creation. Refer to the `socket` documentation for information on creating sockets.
    """
    ...

  def set_socket(self, sock: _Socket, map: _MapType | None=None) -> None:
    """
    Set socket for `dispatcher`.
    """
    ...

  def set_reuse_addr(self) -> None:
    """
    Set reuse address for `dispatcher`.
    """
    ...

  def readable(self) -> bool:
    """
    Called each time around the asynchronous loop to determine whether a channel's socket should be added to the list on which read events can occur. The default method simply returns `True`, indicating that by default, all channels will be interested in read events.
    """
    ...

  def writable(self) -> bool:
    """
    Called each time around the asynchronous loop to determine whether a channel's socket should be added to the list on which write events can occur. The default method simply returns `True`, indicating that by default, all channels will be interested in write events.
    """
    ...

  def listen(self, num: int) -> None:
    """
    Listen for connections made to the socket. The *backlog* argument specifies the maximum number of queued connections and should be at least 1; the maximum value is system-dependent (usually 5).
    """
    ...

  def bind(self, addr: tuple[Any, ...] | str) -> None:
    """
    Bind the socket to *address*. The socket must not already be bound. (The format of *address* depends on the address family --- refer to the `socket` documentation for more information.) To mark the socket as re-usable (setting the `SO_REUSEADDR` option), call the `dispatcher` object's `set_reuse_addr` method.
    """
    ...

  def connect(self, address: tuple[Any, ...] | str) -> None:
    """
    As with the normal socket object, *address* is a tuple with the first element the host to connect to, and the second the port number.
    """
    ...

  def accept(self) -> tuple[_Socket, Any] | None:
    """
    Accept a connection. The socket must be bound to an address and listening for connections. The return value can be either `None` or a pair `(conn, address)` where *conn* is a *new* socket object usable to send and receive data on the connection, and *address* is the address bound to the socket on the other end of the connection.
    """
    ...

  def send(self, data: ReadableBuffer) -> int:
    """
    Send *data* to the remote end-point of the socket.
    """
    ...

  def recv(self, buffer_size: int) -> bytes:
    """
    Read at most *buffer_size* bytes from the socket's remote end-point. An empty bytes object implies that the channel has been closed from the other end.
    """
    ...

  def close(self) -> None:
    """
    Close the socket. All future operations on the socket object will fail. The remote end-point will receive no more data (after queued data is flushed). Sockets are automatically closed when they are garbage-collected.
    """
    ...

  def log(self, message: Any) -> None:
    """
    Delegates to `sys.stderr.write('log: %s\\n' % str(message))`.
    """
    ...

  def log_info(self, message: Any, type: str='info') -> None:
    """
    Log info for `dispatcher`. For a `dispatcher` instance, call `obj.log_info(message, type)`.
    """
    ...

  def handle_read_event(self) -> None:
    """
    Handle read event for `dispatcher`.
    """
    ...

  def handle_connect_event(self) -> None:
    """
    Handle connect event for `dispatcher`.
    """
    ...

  def handle_write_event(self) -> None:
    """
    Handle write event for `dispatcher`.
    """
    ...

  def handle_expt_event(self) -> None:
    """
    Handle expt event for `dispatcher`.
    """
    ...

  def handle_error(self) -> None:
    """
    Called when an exception is raised and not otherwise handled. The default version prints a condensed traceback.
    """
    ...

  def handle_expt(self) -> None:
    """
    Delegates to `self.log_info('unhandled incoming priority event', 'warning')`.
    """
    ...

  def handle_read(self) -> None:
    """
    Delegates to `self.log_info('unhandled read event', 'warning')`.
    """
    ...

  def handle_write(self) -> None:
    """
    Delegates to `self.log_info('unhandled write event', 'warning')`.
    """
    ...

  def handle_connect(self) -> None:
    """
    Delegates to `self.log_info('unhandled connect event', 'warning')`.
    """
    ...

  def handle_accept(self) -> None:
    """
    Called on listening channels (passive openers) when a connection can be established with a new remote endpoint that has issued a `connect` call for the local endpoint. Deprecated in version 3.2; use `handle_accepted` instead.
    """
    ...

  def handle_close(self) -> None:
    """
    Called when the socket is closed.
    """
    ...

class dispatcher_with_send(dispatcher):
  """
  A `dispatcher` subclass which adds simple buffered output capability, useful for simple clients. For more sophisticated usage use `asynchat.async_chat`.
  """

  def initiate_send(self) -> None:
    """
    Initiate send using `dispatcher_with_send`. Use `asyncore.dispatcher_with_send.initiate_send` from `asyncore`.
    """
    ...

def compact_traceback() -> tuple[tuple[str, str, str], type, type, str]:
  """
  Extract a compact error location, exception type and message for the asynchronous dispatcher’s log.
  """
  ...

def close_all(map: _MapType | None=None, ignore_all: bool=False) -> None:
  """
  Close every channel in the supplied socket map and remove it from the event loop.
  """
  ...

class file_wrapper:
  """
  A file_wrapper takes an integer file descriptor and calls `os.dup` to duplicate the handle so that the original handle may be closed independently of the file_wrapper. This class implements sufficient methods to emulate a socket for use by the `file_dispatcher` class.
  """

  fd: int
  """
  Read `value.fd` on a `file_wrapper` instance. The annotated type is `int`.
  """

  def recv(self, bufsize: int, flags: int=...) -> bytes:
    """
    Read at most *buffer_size* bytes from the socket's remote end-point. An empty bytes object implies that the channel has been closed from the other end.
    """
    ...

  def send(self, data: bytes, flags: int=...) -> int:
    """
    Send *data* to the remote end-point of the socket.
    """
    ...

  def getsockopt(self, level: int, optname: int, buflen: None=None) -> int:
    """
    Getsockopt for `file_wrapper`. For a `file_wrapper` instance, call `obj.getsockopt(level, optname, buflen)`.
    """
    ...

  def getsockopt(self, level: int, optname: int, buflen: int) -> bytes:
    """
    Getsockopt for `file_wrapper`. For a `file_wrapper` instance, call `obj.getsockopt(level, optname, buflen)`.
    """
    ...

  def read(self, bufsize: int, flags: int=...) -> bytes:
    """
    Read data from the input configured on `file_wrapper`.
    """
    ...

  def write(self, data: bytes, flags: int=...) -> int:
    """
    Send data to the output configured on `file_wrapper`.
    """
    ...

  def close(self) -> None:
    """
    Close the socket. All future operations on the socket object will fail. The remote end-point will receive no more data (after queued data is flushed). Sockets are automatically closed when they are garbage-collected.
    """
    ...

  def fileno(self) -> int:
    """
    Return the integer file descriptor used by the underlying resource. It remains owned by the object.
    """
    ...

class file_dispatcher(dispatcher):
  """
  A file_dispatcher takes a file descriptor or `file object` along with an optional map argument and wraps it for use with the `poll` or `loop` functions. If provided a file object or anything with a `fileno` method, that method will be called and passed to the `file_wrapper` constructor.
  """

  def set_file(self, fd: int) -> None:
    """
    Set file for `file_dispatcher`.
    """
    ...
