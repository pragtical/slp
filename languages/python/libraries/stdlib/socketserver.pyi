"""
Generic socket server classes.
"""

class BaseServer:
  """
  Base class for server classes.
  """

  server_address: _Address
  """
  The address on which the server is listening.  The format of addresses varies depending on the protocol family; see the documentation for the `socket` module for details.  For internet protocols, this is a tuple containing a string giving the address, and an integer port number: `('127.0.0.1', 80)`, for example.
  """

  timeout: float | None
  """
  Timeout duration, measured in seconds, or `None` if no timeout is desired.  If `handle_request` receives no incoming requests within the timeout period, the `handle_timeout` method is called.
  """

  RequestHandlerClass: Callable[[Any, _RetAddress, Self], BaseRequestHandler]
  """
  The user-provided request handler class; an instance of this class is created for each request.
  """

  def handle_request(self) -> None:
    """
    Handle one request, possibly blocking.
    """
    ...

  def serve_forever(self, poll_interval: float=0.5) -> None:
    """
    Handle one request at a time until shutdown.
    """
    ...

  def shutdown(self) -> None:
    """
    Stops the serve_forever loop.
    """
    ...

  def server_close(self) -> None:
    """
    Called to clean-up the server.
    """
    ...

  def finish_request(self, request: _RequestType, client_address: _RetAddress) -> None:
    """
    Finish one request by instantiating RequestHandlerClass.
    """
    ...

  def get_request(self) -> tuple[Any, Any]:
    """
    Must accept a request from the socket, and return a 2-tuple containing the *new* socket object to be used to communicate with the client, and the client's address.
    """
    ...

  def handle_error(self, request: _RequestType, client_address: _RetAddress) -> None:
    """
    Handle an error gracefully. May be overridden.
    """
    ...

  def handle_timeout(self) -> None:
    """
    Called if no new request arrives within self.timeout.
    """
    ...

  def process_request(self, request: _RequestType, client_address: _RetAddress) -> None:
    """
    Call finish_request.
    """
    ...

  def server_activate(self) -> None:
    """
    Called by constructor to activate the server.
    """
    ...

  def verify_request(self, request: _RequestType, client_address: _RetAddress) -> bool:
    """
    Verify the request. May be overridden.
    """
    ...

  def service_actions(self) -> None:
    """
    Called by the serve_forever() loop.
    """
    ...

  def shutdown_request(self, request: _RequestType) -> None:
    """
    Called to shutdown and close an individual request.
    """
    ...

  def close_request(self, request: _RequestType) -> None:
    """
    Called to clean up an individual request.
    """
    ...

class TCPServer(BaseServer):
  """
  Base class for various socket-based server classes.
  """

  address_family: int
  """
  Read `value.address_family` on a `TCPServer` instance. The annotated type is `int`.
  """

  socket: _socket
  """
  Read `value.socket` on a `TCPServer` instance. The annotated type is `_socket`.
  """

  allow_reuse_address: bool
  """
  Read `value.allow_reuse_address` on a `TCPServer` instance. The annotated type is `bool`.
  """

  request_queue_size: int
  """
  Read `value.request_queue_size` on a `TCPServer` instance. The annotated type is `int`.
  """

  socket_type: int
  """
  Read `value.socket_type` on a `TCPServer` instance. The annotated type is `int`.
  """

  allow_reuse_port: bool
  """
  Read `value.allow_reuse_port` on a `TCPServer` instance. The annotated type is `bool`.
  """

  server_address: _AfInetAddress | _AfInet6Address
  """
  Read `value.server_address` on a `TCPServer` instance. The annotated type is `_AfInetAddress | _AfInet6Address`.
  """

  def fileno(self) -> int:
    """
    Return socket file number.
    """
    ...

  def get_request(self) -> tuple[_socket, _RetAddress]:
    """
    Get the request and client address from the socket.
    """
    ...

  def server_bind(self) -> None:
    """
    Called by constructor to bind the socket.
    """
    ...

class UDPServer(TCPServer):
  """
  UDP server class.
  """

  max_packet_size: ClassVar[int]
  """
  Class attribute. Access it on the class with `socketserver.UDPServer.max_packet_size`.
  """

  def get_request(self) -> tuple[tuple[bytes, _socket], _RetAddress]:
    """
    Get the request and client address from the socket.
    """
    ...

class UnixStreamServer(TCPServer):
  """
  These more infrequently used classes are similar to the TCP and UDP classes, but use Unix domain sockets; they're not available on non-Unix platforms.  The parameters are the same as for
  """

  server_address: _AfUnixAddress
  """
  Read `value.server_address` on a `UnixStreamServer` instance. The annotated type is `_AfUnixAddress`.
  """

class UnixDatagramServer(UDPServer):
  """
  These more infrequently used classes are similar to the TCP and UDP classes, but use Unix domain sockets; they're not available on non-Unix platforms. The parameters are the same as for `TCPServer`.
  """

  server_address: _AfUnixAddress
  """
  Read `value.server_address` on a `UnixDatagramServer` instance. The annotated type is `_AfUnixAddress`.
  """

class ForkingMixIn:
  """
  Forking and threading versions of each type of server can be created using these mix-in classes. For instance, `ThreadingUDPServer` is created as follows.
  """

  timeout: float | None
  """
  Read `value.timeout` on a `ForkingMixIn` instance. Handle `None` before using the value.
  """

  active_children: set[int] | None
  """
  Read `value.active_children` on a `ForkingMixIn` instance. Handle `None` before using the value.
  """

  max_children: int
  """
  Specify how many child processes will exist to handle requests at a time for `ForkingMixIn`.  If the limit is reached, new requests will wait until one child process has finished.
  """

  block_on_close: bool
  """
  Read `value.block_on_close` on a `ForkingMixIn` instance. The annotated type is `bool`.
  """

  def collect_children(self, *, blocking: bool=False) -> None:
    """
    Collect children using `ForkingMixIn`. Supply `blocking` to select the input.
    """
    ...

  def handle_timeout(self) -> None:
    """
    This function is called when the `timeout` attribute has been set to a value other than `None` and the timeout period has passed with no requests being received. The default action for forking servers is to collect the status of any child processes that have exited, while in threading servers this method does nothing.
    """
    ...

  def service_actions(self) -> None:
    """
    This is called in the `serve_forever` loop. This method can be overridden by subclasses or mixin classes to perform actions specific to a given service, such as cleanup actions.
    """
    ...

  def process_request(self, request: _RequestType, client_address: _RetAddress) -> None:
    """
    Calls `finish_request` to create an instance of the `RequestHandlerClass`. If desired, this function can create a new process or thread to handle the request; the `ForkingMixIn` and `ThreadingMixIn` classes do this.
    """
    ...

  def server_close(self) -> None:
    """
    Clean up the server. May be overridden.
    """
    ...

class ThreadingMixIn:
  """
  Mix-in class to handle each request in a new thread.
  """

  daemon_threads: bool
  """
  Read `value.daemon_threads` on a `ThreadingMixIn` instance. The annotated type is `bool`.
  """

  block_on_close: bool
  """
  Read `value.block_on_close` on a `ThreadingMixIn` instance. The annotated type is `bool`.
  """

  def process_request_thread(self, request: _RequestType, client_address: _RetAddress) -> None:
    """
    Same as in BaseServer but as a thread.
    """
    ...

  def process_request(self, request: _RequestType, client_address: _RetAddress) -> None:
    """
    Start a new thread to process the request.
    """
    ...

  def server_close(self) -> None:
    """
    Clean up the server. May be overridden.
    """
    ...

class ForkingTCPServer(ForkingMixIn, TCPServer):
  """
  These classes are pre-defined using the mix-in classes.
  """

class ForkingUDPServer(ForkingMixIn, UDPServer):
  """
  Extends `ForkingMixIn, UDPServer` for forking UDP server. Refer to it as `socketserver.ForkingUDPServer` in annotations and type checks.
  """

class ForkingUnixStreamServer(ForkingMixIn, UnixStreamServer):
  """
  Extends `ForkingMixIn, UnixStreamServer` for forking unix stream server. Refer to it as `socketserver.ForkingUnixStreamServer` in annotations and type checks.
  """

class ForkingUnixDatagramServer(ForkingMixIn, UnixDatagramServer):
  """
  Extends `ForkingMixIn, UnixDatagramServer` for forking unix datagram server. Refer to it as `socketserver.ForkingUnixDatagramServer` in annotations and type checks.
  """

class ThreadingTCPServer(ThreadingMixIn, TCPServer):
  """
  Extends `ThreadingMixIn, TCPServer` for threading TCP server. Refer to it as `socketserver.ThreadingTCPServer` in annotations and type checks.
  """

class ThreadingUDPServer(ThreadingMixIn, UDPServer):
  """
  Extends `ThreadingMixIn, UDPServer` for threading UDP server. Refer to it as `socketserver.ThreadingUDPServer` in annotations and type checks.
  """

class ThreadingUnixStreamServer(ThreadingMixIn, UnixStreamServer):
  """
  Extends `ThreadingMixIn, UnixStreamServer` for threading unix stream server. Refer to it as `socketserver.ThreadingUnixStreamServer` in annotations and type checks.
  """

class ThreadingUnixDatagramServer(ThreadingMixIn, UnixDatagramServer):
  """
  Extends `ThreadingMixIn, UnixDatagramServer` for threading unix datagram server. Refer to it as `socketserver.ThreadingUnixDatagramServer` in annotations and type checks.
  """

class BaseRequestHandler:
  """
  Base class for request handler classes.
  """

  request: Any
  """
  The *new* `socket.socket` object to be used to communicate with the client.
  """

  client_address: _RetAddress
  """
  Client address returned by `BaseServer.get_request`.
  """

  server: BaseServer
  """
  Read `value.server` on a `BaseRequestHandler` instance. The annotated type is `BaseServer`.
  """

  def setup(self) -> None:
    """
    Called before the `handle` method to perform any initialization actions required.  The default implementation does nothing.
    """
    ...

  def handle(self) -> None:
    """
    This function must do all the work required to service a request.  The default implementation does nothing.  Several instance attributes are available to it; the request is available as `request`; the client address as `client_address`; and the server instance as
    """
    ...

  def finish(self) -> None:
    """
    Called after the `handle` method to perform any clean-up actions required.  The default implementation does nothing.  If `setup` raises an exception, this function will not be called.
    """
    ...

class StreamRequestHandler(BaseRequestHandler):
  """
  Define self.rfile and self.wfile for stream sockets.
  """

  rbufsize: ClassVar[int]
  """
  Class attribute. Access it on the class with `socketserver.StreamRequestHandler.rbufsize`.
  """

  wbufsize: ClassVar[int]
  """
  Class attribute. Access it on the class with `socketserver.StreamRequestHandler.wbufsize`.
  """

  timeout: ClassVar[float | None]
  """
  Read `value.timeout` on a `StreamRequestHandler` instance. Handle `None` before using the value.
  """

  disable_nagle_algorithm: ClassVar[bool]
  """
  Class attribute. Access it on the class with `socketserver.StreamRequestHandler.disable_nagle_algorithm`.
  """

  connection: Any
  """
  Read `value.connection` on a `StreamRequestHandler` instance. The annotated type is `Any`.
  """

  rfile: BufferedIOBase
  """
  A file object from which receives the request is read. Support the `io.BufferedIOBase` readable interface.
  """

  wfile: BufferedIOBase
  """
  A file object to which the reply is written. Support the `io.BufferedIOBase` writable interface
  """

class DatagramRequestHandler(BaseRequestHandler):
  """
  Define self.rfile and self.wfile for datagram sockets.
  """

  packet: bytes
  """
  Read `value.packet` on a `DatagramRequestHandler` instance. The annotated type is `bytes`.
  """

  socket: _socket
  """
  Read `value.socket` on a `DatagramRequestHandler` instance. The annotated type is `_socket`.
  """

  rfile: BufferedIOBase
  """
  Read `value.rfile` on a `DatagramRequestHandler` instance. The annotated type is `BufferedIOBase`.
  """

  wfile: BufferedIOBase
  """
  Read `value.wfile` on a `DatagramRequestHandler` instance. The annotated type is `BufferedIOBase`.
  """
