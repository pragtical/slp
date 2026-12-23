"""
Import `asyncio.trsock` for trsock support. Its public interface includes `TransportSocket`.
"""

class TransportSocket:
  """
  A socket-like wrapper for exposing real transport sockets.
  """

  family: int
  """
  Returns `self._sock.family`.
  """

  type: int
  """
  Returns `self._sock.type`.
  """

  proto: int
  """
  Returns `self._sock.proto`.
  """

  def fileno(self) -> int:
    """
    Returns `self._sock.fileno()`.
    """
    ...

  def dup(self) -> socket.socket:
    """
    Returns `self._sock.dup()`.
    """
    ...

  def get_inheritable(self) -> bool:
    """
    Returns `self._sock.get_inheritable()`.
    """
    ...

  def shutdown(self, how: int) -> None:
    """
    Delegates to `self._sock.shutdown(how)`.
    """
    ...

  def getsockopt(self, level: int, optname: int) -> int:
    """
    Returns `self._sock.getsockopt(*args, **kwargs)`.
    """
    ...

  def getsockopt(self, level: int, optname: int, buflen: int) -> bytes:
    """
    Returns `self._sock.getsockopt(*args, **kwargs)`.
    """
    ...

  def setsockopt(self, level: int, optname: int, value: int | ReadableBuffer) -> None:
    """
    Delegates to `self._sock.setsockopt(*args, **kwargs)`.
    """
    ...

  def setsockopt(self, level: int, optname: int, value: None, optlen: int) -> None:
    """
    Delegates to `self._sock.setsockopt(*args, **kwargs)`.
    """
    ...

  def getpeername(self) -> _RetAddress:
    """
    Returns `self._sock.getpeername()`.
    """
    ...

  def getsockname(self) -> _RetAddress:
    """
    Returns `self._sock.getsockname()`.
    """
    ...

  def getsockbyname(self) -> NoReturn:
    """
    Returns `self._sock.getsockbyname()`.
    """
    ...

  def settimeout(self, value: float | None) -> None:
    """
    Set a timeout on blocking socket operations. The *value* argument can be a nonnegative real number expressing seconds, or `None`. If a non-zero value is given, subsequent socket operations will raise a `timeout` exception if the timeout period *value* has elapsed before the operation has completed. If zero is given, the socket is put in non-blocking mode. If `None` is given, the socket is put in blocking mode.
    """
    ...

  def gettimeout(self) -> float | None:
    """
    Return the timeout in seconds (float) associated with socket operations, or `None` if no timeout is set. This reflects the last call to `setblocking` or `settimeout`.
    """
    ...

  def setblocking(self, flag: bool) -> None:
    """
    Set blocking or non-blocking mode of the socket: if *flag* is false, the socket is set to non-blocking, else to blocking mode.
    """
    ...

  def accept(self) -> tuple[socket.socket, _RetAddress]:
    """
    Accept a connection. The socket must be bound to an address and listening for connections. The return value is a pair `(conn, address)` where *conn* is a *new* socket object usable to send and receive data on the connection, and *address* is the address bound to the socket on the other end of the connection.
    """
    ...

  def connect(self, address: _Address) -> None:
    """
    Connect to a remote socket at *address*. The format of *address* depends on the address family --- see `socket-addresses`.
    """
    ...

  def connect_ex(self, address: _Address) -> int:
    """
    Like `connect(address)`, but return an error indicator instead of raising an exception for errors returned by the C-level `!connect` call (other problems, such as "host not found," can still raise exceptions). The error indicator is `0` if the operation succeeded, otherwise the value of the `errno` variable. This is useful to support, for example, asynchronous connects.
    """
    ...

  def bind(self, address: _Address) -> None:
    """
    Bind the socket to *address*. The socket must not already be bound. The format of *address* depends on the address family --- see `socket-addresses`.
    """
    ...

  def ioctl(self, control: int, option: int | tuple[int, int, int] | bool) -> None:
    """
    The `ioctl` method is a limited interface to the WSAIoctl system interface. Please refer to the `Win32 documentation` for more information.
    """
    ...

  def ioctl(self, control: int, option: int | tuple[int, int, int] | bool) -> NoReturn:
    """
    The `ioctl` method is a limited interface to the WSAIoctl system interface. Please refer to the `Win32 documentation` for more information.
    """
    ...

  def listen(self, backlog: int=..., /) -> None:
    """
    Enable a server to accept connections. If *backlog* is specified, it must be at least 0 (if it is lower, it is set to 0); it specifies the number of unaccepted connections that the system will allow before refusing new connections. If not specified, a default reasonable value is chosen.
    """
    ...

  def makefile(self) -> BinaryIO:
    """
    Return a `file object` associated with the socket. The exact returned type depends on the arguments given to `makefile`. These arguments are interpreted the same way as by the built-in `open` function, except the only supported *mode* values are `'r'` (default), `'w'`, `'b'`, or a combination of those.
    """
    ...

  def sendfile(self, file: BinaryIO, offset: int=0, count: int | None=None) -> int:
    """
    Send a file through a transport.
    """
    ...

  def close(self) -> None:
    """
    Finish using `TransportSocket` and release the resources associated with this instance.
    """
    ...

  def detach(self) -> int:
    """
    Put the socket object into closed state without actually closing the underlying file descriptor. The file descriptor is returned, and can be reused for other purposes.
    """
    ...

  def sendmsg_afalg(self, msg: Iterable[ReadableBuffer]=..., *, op: int, iv: Any=..., assoclen: int=..., flags: int=0) -> int:
    """
    Specialized version of `socket.sendmsg` for `AF_ALG` socket. Set mode, IV, AEAD associated data length and flags for `AF_ALG` socket.
    """
    ...

  def sendmsg_afalg(self, msg: Iterable[ReadableBuffer]=..., *, op: int, iv: Any=..., assoclen: int=..., flags: int=0) -> NoReturn:
    """
    Specialized version of `socket.sendmsg` for `AF_ALG` socket. Set mode, IV, AEAD associated data length and flags for `AF_ALG` socket.
    """
    ...

  def sendmsg(self, buffers: Iterable[ReadableBuffer], ancdata: Iterable[_CMSG]=..., flags: int=0, address: _Address | None=None, /) -> int:
    """
    Send normal and ancillary data to the socket, gathering the non-ancillary data from a series of buffers and concatenating it into a single message. The *buffers* argument specifies the non-ancillary data as an iterable of `bytes-like objects` (e.g. `bytes` objects); the operating system may set a limit (`os.sysconf` value `SC_IOV_MAX`) on the number of buffers that can be used.
    """
    ...

  def sendto(self, data: ReadableBuffer, address: _Address) -> int:
    """
    Send the *data* bytes to the remote peer given by *addr* (a transport-dependent target address). If *addr* is `None`, the data is sent to the target address given on transport creation.
    """
    ...

  def sendto(self, data: ReadableBuffer, flags: int, address: _Address) -> int:
    """
    Send the *data* bytes to the remote peer given by *addr* (a transport-dependent target address). If *addr* is `None`, the data is sent to the target address given on transport creation.
    """
    ...

  def send(self, data: ReadableBuffer, flags: int=0) -> int:
    """
    Send data to the socket. The socket must be connected to a remote socket. The optional *flags* argument has the same meaning as for `recv`. Returns the number of bytes sent. Applications are responsible for checking that all data has been sent; if only some of the data was transmitted, the application needs to attempt delivery of the remaining data. For further information on this topic, consult the `socket-howto`.
    """
    ...

  def sendall(self, data: ReadableBuffer, flags: int=0) -> None:
    """
    Send data to the socket. The socket must be connected to a remote socket. The optional *flags* argument has the same meaning as for `recv`. Unlike `send`, this method continues to send data from *bytes* until either all data has been sent or an error occurs. `None` is returned on success. On error, an exception is raised, and there is no way to determine how much data, if any, was successfully sent.
    """
    ...

  def set_inheritable(self, inheritable: bool) -> None:
    """
    Set the `inheritable flag` of the socket's file descriptor or socket's handle.
    """
    ...

  def share(self, process_id: int) -> bytes:
    """
    Share for `TransportSocket`. For a `TransportSocket` instance, call `obj.share(process_id)`.
    """
    ...

  def share(self, process_id: int) -> NoReturn:
    """
    Share for `TransportSocket`. For a `TransportSocket` instance, call `obj.share(process_id)`.
    """
    ...

  def recv_into(self, buffer: _WriteBuffer, nbytes: int=0, flags: int=0) -> int:
    """
    Receive up to *nbytes* bytes from the socket, storing the data into a buffer rather than creating a new bytestring. If *nbytes* is not specified (or 0), receive up to the size available in the given buffer. Returns the number of bytes received. See the Unix manual page `recv(2)` for the meaning of the optional argument *flags*; it defaults to zero.
    """
    ...

  def recvfrom_into(self, buffer: _WriteBuffer, nbytes: int=0, flags: int=0) -> tuple[int, _RetAddress]:
    """
    Receive data from the socket, writing it into *buffer* instead of creating a new bytestring. The return value is a pair `(nbytes, address)` where *nbytes* is the number of bytes received and *address* is the address of the socket sending the data. See the Unix manual page `recv(2)` for the meaning of the optional argument *flags*; it defaults to zero.
    """
    ...

  def recvmsg_into(self, buffers: Iterable[_WriteBuffer], ancbufsize: int=0, flags: int=0, /) -> tuple[int, list[_CMSG], int, Any]:
    """
    Receive normal data and ancillary data from the socket, behaving as `recvmsg` would, but scatter the non-ancillary data into a series of buffers instead of returning a new bytes object. The *buffers* argument must be an iterable of objects that export writable buffers (e.g. `bytearray` objects); these will be filled with successive chunks of the non-ancillary data until it has all been written or there are no more buffers.
    """
    ...

  def recvmsg(self, bufsize: int, ancbufsize: int=0, flags: int=0, /) -> tuple[bytes, list[_CMSG], int, Any]:
    """
    Receive normal data (up to *bufsize* bytes) and ancillary data from the socket. The *ancbufsize* argument sets the size in bytes of the internal buffer used to receive the ancillary data; it defaults to 0, meaning that no ancillary data will be received. Appropriate buffer sizes for ancillary data can be calculated using `CMSG_SPACE` or `CMSG_LEN`, and items which do not fit into the buffer might be truncated or discarded.
    """
    ...

  def recvfrom(self, bufsize: int, flags: int=0) -> tuple[bytes, _RetAddress]:
    """
    Receive data from the socket. The return value is a pair `(bytes, address)` where *bytes* is a bytes object representing the data received and *address* is the address of the socket sending the data. See the Unix manual page `recv(2)` for the meaning of the optional argument *flags*; it defaults to zero. The format of *address* depends on the address family --- see `socket-addresses`.
    """
    ...

  def recv(self, bufsize: int, flags: int=0) -> bytes:
    """
    Receive data from the socket. The return value is a bytes object representing the data received. The maximum amount of data to be received at once is specified by *bufsize*. A returned empty bytes object indicates that the client has disconnected. See the Unix manual page `recv(2)` for the meaning of the optional argument *flags*; it defaults to zero.
    """
    ...
