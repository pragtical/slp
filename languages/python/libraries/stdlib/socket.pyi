"""
This module provides socket operations and some related functions. On Unix, it supports IP (Internet Protocol) and Unix domain sockets. On other systems, it only supports IP. Functions specific for a socket are available as methods of the socket object.
"""

EBADF: int
"""
Reference `socket.EBADF` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'EBADF')` on other platforms.
"""

EAGAIN: int
"""
Reference `socket.EAGAIN` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'EAGAIN')` on other platforms.
"""

EWOULDBLOCK: int
"""
Reference `socket.EWOULDBLOCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'EWOULDBLOCK')` on other platforms.
"""

error: OSError
"""
Declared as `error = OSError`.
"""

class herror(error):
  """
  Base class for I/O related errors.
  """

class gaierror(error):
  """
  Base class for I/O related errors.
  """

timeout: TimeoutError
"""
Declared as `timeout = TimeoutError`.
"""

class AddressFamily(IntEnum):
  """
  An enumeration.
  """

  AF_INET: int
  """
  Declared as `AF_INET = 2`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_INET6: int
  """
  Declared as `AF_INET6 = 10`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_APPLETALK: int
  """
  Declared as `AF_APPLETALK = 5`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_IPX: int
  """
  Declared as `AF_IPX = 4`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_SNA: int
  """
  Declared as `AF_SNA = 22`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_UNSPEC: int
  """
  Declared as `AF_UNSPEC = 0`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_IRDA: int
  """
  Declared as `AF_IRDA = 23`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_ROUTE: int
  """
  Declared as `AF_ROUTE = 16`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_UNIX: int
  """
  Declared as `AF_UNIX = 1`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_SYSTEM: int
  """
  Declared as `AF_SYSTEM = 32`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_ASH: int
  """
  Declared as `AF_ASH = 18`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_ATMPVC: int
  """
  Declared as `AF_ATMPVC = 8`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_ATMSVC: int
  """
  Declared as `AF_ATMSVC = 20`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_AX25: int
  """
  Declared as `AF_AX25 = 3`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_BRIDGE: int
  """
  Declared as `AF_BRIDGE = 7`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_ECONET: int
  """
  Declared as `AF_ECONET = 19`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_KEY: int
  """
  Declared as `AF_KEY = 15`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_LLC: int
  """
  Declared as `AF_LLC = 26`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_NETBEUI: int
  """
  Declared as `AF_NETBEUI = 13`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_NETROM: int
  """
  Declared as `AF_NETROM = 6`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_PPPOX: int
  """
  Declared as `AF_PPPOX = 24`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_ROSE: int
  """
  Declared as `AF_ROSE = 11`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_SECURITY: int
  """
  Declared as `AF_SECURITY = 14`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_WANPIPE: int
  """
  Declared as `AF_WANPIPE = 25`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_X25: int
  """
  Declared as `AF_X25 = 9`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_CAN: int
  """
  Declared as `AF_CAN = 29`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_PACKET: int
  """
  Declared as `AF_PACKET = 17`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_RDS: int
  """
  Declared as `AF_RDS = 21`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_TIPC: int
  """
  Declared as `AF_TIPC = 30`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_ALG: int
  """
  Declared as `AF_ALG = 38`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_NETLINK: int
  """
  Declared as `AF_NETLINK = 16`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_VSOCK: int
  """
  Declared as `AF_VSOCK = 40`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_QIPCRTR: int
  """
  Declared as `AF_QIPCRTR = 42`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_LINK: int
  """
  Declared as `AF_LINK = 33`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_BLUETOOTH: int
  """
  Declared as `AF_BLUETOOTH = 32`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_HYPERV: int
  """
  Declared as `AF_HYPERV = 34`. Use the symbolic name because values can differ between platforms or releases.
  """

  AF_DIVERT: int
  """
  Declared as `AF_DIVERT = 44`. Use the symbolic name because values can differ between platforms or releases.
  """

AF_INET: AddressFamily.AF_INET
"""
Declared as `AF_INET = AddressFamily.AF_INET`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_INET6: AddressFamily.AF_INET6
"""
Declared as `AF_INET6 = AddressFamily.AF_INET6`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_APPLETALK: AddressFamily.AF_APPLETALK
"""
Declared as `AF_APPLETALK = AddressFamily.AF_APPLETALK`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_DECnet: int
"""
Declared as `AF_DECnet = 12`.
"""

AF_IPX: AddressFamily.AF_IPX
"""
Declared as `AF_IPX = AddressFamily.AF_IPX`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_SNA: AddressFamily.AF_SNA
"""
Declared as `AF_SNA = AddressFamily.AF_SNA`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_UNSPEC: AddressFamily.AF_UNSPEC
"""
Declared as `AF_UNSPEC = AddressFamily.AF_UNSPEC`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_IRDA: AddressFamily.AF_IRDA
"""
Declared as `AF_IRDA = AddressFamily.AF_IRDA`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_ROUTE: AddressFamily.AF_ROUTE
"""
Declared as `AF_ROUTE = AddressFamily.AF_ROUTE`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_UNIX: AddressFamily.AF_UNIX
"""
Declared as `AF_UNIX = AddressFamily.AF_UNIX`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_SYSTEM: AddressFamily.AF_SYSTEM
"""
Declared as `AF_SYSTEM = AddressFamily.AF_SYSTEM`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_ASH: AddressFamily.AF_ASH
"""
Declared as `AF_ASH = AddressFamily.AF_ASH`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_ATMPVC: AddressFamily.AF_ATMPVC
"""
Declared as `AF_ATMPVC = AddressFamily.AF_ATMPVC`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_ATMSVC: AddressFamily.AF_ATMSVC
"""
Declared as `AF_ATMSVC = AddressFamily.AF_ATMSVC`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_AX25: AddressFamily.AF_AX25
"""
Declared as `AF_AX25 = AddressFamily.AF_AX25`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_BRIDGE: AddressFamily.AF_BRIDGE
"""
Declared as `AF_BRIDGE = AddressFamily.AF_BRIDGE`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_ECONET: AddressFamily.AF_ECONET
"""
Declared as `AF_ECONET = AddressFamily.AF_ECONET`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_KEY: AddressFamily.AF_KEY
"""
Declared as `AF_KEY = AddressFamily.AF_KEY`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_LLC: AddressFamily.AF_LLC
"""
Declared as `AF_LLC = AddressFamily.AF_LLC`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_NETBEUI: AddressFamily.AF_NETBEUI
"""
Declared as `AF_NETBEUI = AddressFamily.AF_NETBEUI`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_NETROM: AddressFamily.AF_NETROM
"""
Declared as `AF_NETROM = AddressFamily.AF_NETROM`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_PPPOX: AddressFamily.AF_PPPOX
"""
Declared as `AF_PPPOX = AddressFamily.AF_PPPOX`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_ROSE: AddressFamily.AF_ROSE
"""
Declared as `AF_ROSE = AddressFamily.AF_ROSE`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_SECURITY: AddressFamily.AF_SECURITY
"""
Declared as `AF_SECURITY = AddressFamily.AF_SECURITY`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_WANPIPE: AddressFamily.AF_WANPIPE
"""
Declared as `AF_WANPIPE = AddressFamily.AF_WANPIPE`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_X25: AddressFamily.AF_X25
"""
Declared as `AF_X25 = AddressFamily.AF_X25`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_CAN: AddressFamily.AF_CAN
"""
Declared as `AF_CAN = AddressFamily.AF_CAN`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_PACKET: AddressFamily.AF_PACKET
"""
Declared as `AF_PACKET = AddressFamily.AF_PACKET`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_RDS: AddressFamily.AF_RDS
"""
Declared as `AF_RDS = AddressFamily.AF_RDS`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_TIPC: AddressFamily.AF_TIPC
"""
Declared as `AF_TIPC = AddressFamily.AF_TIPC`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_ALG: AddressFamily.AF_ALG
"""
Declared as `AF_ALG = AddressFamily.AF_ALG`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_NETLINK: AddressFamily.AF_NETLINK
"""
Declared as `AF_NETLINK = AddressFamily.AF_NETLINK`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_VSOCK: AddressFamily.AF_VSOCK
"""
Declared as `AF_VSOCK = AddressFamily.AF_VSOCK`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_QIPCRTR: AddressFamily.AF_QIPCRTR
"""
Declared as `AF_QIPCRTR = AddressFamily.AF_QIPCRTR`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_LINK: AddressFamily.AF_LINK
"""
Declared as `AF_LINK = AddressFamily.AF_LINK`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_BLUETOOTH: AddressFamily.AF_BLUETOOTH
"""
Declared as `AF_BLUETOOTH = AddressFamily.AF_BLUETOOTH`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_HYPERV: AddressFamily.AF_HYPERV
"""
Declared as `AF_HYPERV = AddressFamily.AF_HYPERV`. Use the symbolic name because values can differ between platforms or releases.
"""

AF_DIVERT: AddressFamily.AF_DIVERT
"""
Declared as `AF_DIVERT = AddressFamily.AF_DIVERT`. Use the symbolic name because values can differ between platforms or releases.
"""

class SocketKind(IntEnum):
  """
  An enumeration.
  """

  SOCK_STREAM: int
  """
  Declared as `SOCK_STREAM = 1`. Use the symbolic name because values can differ between platforms or releases.
  """

  SOCK_DGRAM: int
  """
  Declared as `SOCK_DGRAM = 2`. Use the symbolic name because values can differ between platforms or releases.
  """

  SOCK_RAW: int
  """
  Declared as `SOCK_RAW = 3`. Use the symbolic name because values can differ between platforms or releases.
  """

  SOCK_RDM: int
  """
  Declared as `SOCK_RDM = 4`. Use the symbolic name because values can differ between platforms or releases.
  """

  SOCK_SEQPACKET: int
  """
  Declared as `SOCK_SEQPACKET = 5`. Use the symbolic name because values can differ between platforms or releases.
  """

  SOCK_CLOEXEC: int
  """
  Declared as `SOCK_CLOEXEC = 524288`. Use the symbolic name because values can differ between platforms or releases.
  """

  SOCK_NONBLOCK: int
  """
  Declared as `SOCK_NONBLOCK = 2048`. Use the symbolic name because values can differ between platforms or releases.
  """

SOCK_STREAM: SocketKind.SOCK_STREAM
"""
Declared as `SOCK_STREAM = SocketKind.SOCK_STREAM`. Use the symbolic name because values can differ between platforms or releases.
"""

SOCK_DGRAM: SocketKind.SOCK_DGRAM
"""
Declared as `SOCK_DGRAM = SocketKind.SOCK_DGRAM`. Use the symbolic name because values can differ between platforms or releases.
"""

SOCK_RAW: SocketKind.SOCK_RAW
"""
Declared as `SOCK_RAW = SocketKind.SOCK_RAW`. Use the symbolic name because values can differ between platforms or releases.
"""

SOCK_RDM: SocketKind.SOCK_RDM
"""
Declared as `SOCK_RDM = SocketKind.SOCK_RDM`. Use the symbolic name because values can differ between platforms or releases.
"""

SOCK_SEQPACKET: SocketKind.SOCK_SEQPACKET
"""
Declared as `SOCK_SEQPACKET = SocketKind.SOCK_SEQPACKET`. Use the symbolic name because values can differ between platforms or releases.
"""

SOCK_CLOEXEC: SocketKind.SOCK_CLOEXEC
"""
Declared as `SOCK_CLOEXEC = SocketKind.SOCK_CLOEXEC`. Use the symbolic name because values can differ between platforms or releases.
"""

SOCK_NONBLOCK: SocketKind.SOCK_NONBLOCK
"""
Declared as `SOCK_NONBLOCK = SocketKind.SOCK_NONBLOCK`. Use the symbolic name because values can differ between platforms or releases.
"""

class MsgFlag(IntFlag):
  """
  An enumeration.
  """

  MSG_CTRUNC: int
  """
  Declared as `MSG_CTRUNC = 8`. Use the symbolic name because values can differ between platforms or releases.
  """

  MSG_DONTROUTE: int
  """
  Declared as `MSG_DONTROUTE = 4`. Use the symbolic name because values can differ between platforms or releases.
  """

  MSG_OOB: int
  """
  Declared as `MSG_OOB = 1`. Use the symbolic name because values can differ between platforms or releases.
  """

  MSG_PEEK: int
  """
  Declared as `MSG_PEEK = 2`. Use the symbolic name because values can differ between platforms or releases.
  """

  MSG_TRUNC: int
  """
  Declared as `MSG_TRUNC = 32`. Use the symbolic name because values can differ between platforms or releases.
  """

  MSG_WAITALL: int
  """
  Declared as `MSG_WAITALL = 256`. Use the symbolic name because values can differ between platforms or releases.
  """

  MSG_BCAST: int
  """
  Declared as `MSG_BCAST = 1024`. Use the symbolic name because values can differ between platforms or releases.
  """

  MSG_MCAST: int
  """
  Declared as `MSG_MCAST = 2048`. Use the symbolic name because values can differ between platforms or releases.
  """

  MSG_ERRQUEUE: int
  """
  Declared as `MSG_ERRQUEUE = 8192`. Use the symbolic name because values can differ between platforms or releases.
  """

  MSG_CMSG_CLOEXEC: int
  """
  Declared as `MSG_CMSG_CLOEXEC = 1073741821`. Use the symbolic name because values can differ between platforms or releases.
  """

  MSG_CONFIRM: int
  """
  Declared as `MSG_CONFIRM = 2048`. Use the symbolic name because values can differ between platforms or releases.
  """

  MSG_FASTOPEN: int
  """
  Declared as `MSG_FASTOPEN = 536870912`. Use the symbolic name because values can differ between platforms or releases.
  """

  MSG_MORE: int
  """
  Declared as `MSG_MORE = 32768`. Use the symbolic name because values can differ between platforms or releases.
  """

  MSG_NOTIFICATION: int
  """
  Declared as `MSG_NOTIFICATION = 8192`. Use the symbolic name because values can differ between platforms or releases.
  """

  MSG_DONTWAIT: int
  """
  Declared as `MSG_DONTWAIT = 64`. Use the symbolic name because values can differ between platforms or releases.
  """

  MSG_EOR: int
  """
  Declared as `MSG_EOR = 128`. Use the symbolic name because values can differ between platforms or releases.
  """

  MSG_NOSIGNAL: int
  """
  Declared as `MSG_NOSIGNAL = 16384`. Use the symbolic name because values can differ between platforms or releases.
  """

  MSG_EOF: int
  """
  Declared as `MSG_EOF = 256`. Use the symbolic name because values can differ between platforms or releases.
  """

MSG_CTRUNC: MsgFlag.MSG_CTRUNC
"""
Declared as `MSG_CTRUNC = MsgFlag.MSG_CTRUNC`. Use the symbolic name because values can differ between platforms or releases.
"""

MSG_DONTROUTE: MsgFlag.MSG_DONTROUTE
"""
Declared as `MSG_DONTROUTE = MsgFlag.MSG_DONTROUTE`. Use the symbolic name because values can differ between platforms or releases.
"""

MSG_OOB: MsgFlag.MSG_OOB
"""
Declared as `MSG_OOB = MsgFlag.MSG_OOB`. Use the symbolic name because values can differ between platforms or releases.
"""

MSG_PEEK: MsgFlag.MSG_PEEK
"""
Declared as `MSG_PEEK = MsgFlag.MSG_PEEK`. Use the symbolic name because values can differ between platforms or releases.
"""

MSG_TRUNC: MsgFlag.MSG_TRUNC
"""
Declared as `MSG_TRUNC = MsgFlag.MSG_TRUNC`. Use the symbolic name because values can differ between platforms or releases.
"""

MSG_WAITALL: MsgFlag.MSG_WAITALL
"""
Declared as `MSG_WAITALL = MsgFlag.MSG_WAITALL`. Use the symbolic name because values can differ between platforms or releases.
"""

MSG_BCAST: MsgFlag.MSG_BCAST
"""
Declared as `MSG_BCAST = MsgFlag.MSG_BCAST`. Use the symbolic name because values can differ between platforms or releases.
"""

MSG_MCAST: MsgFlag.MSG_MCAST
"""
Declared as `MSG_MCAST = MsgFlag.MSG_MCAST`. Use the symbolic name because values can differ between platforms or releases.
"""

MSG_ERRQUEUE: MsgFlag.MSG_ERRQUEUE
"""
Declared as `MSG_ERRQUEUE = MsgFlag.MSG_ERRQUEUE`. Use the symbolic name because values can differ between platforms or releases.
"""

MSG_DONTWAIT: MsgFlag.MSG_DONTWAIT
"""
Declared as `MSG_DONTWAIT = MsgFlag.MSG_DONTWAIT`. Use the symbolic name because values can differ between platforms or releases.
"""

MSG_EOR: MsgFlag.MSG_EOR
"""
Declared as `MSG_EOR = MsgFlag.MSG_EOR`. Use the symbolic name because values can differ between platforms or releases.
"""

MSG_NOSIGNAL: MsgFlag.MSG_NOSIGNAL
"""
Declared as `MSG_NOSIGNAL = MsgFlag.MSG_NOSIGNAL`. Use the symbolic name because values can differ between platforms or releases.
"""

MSG_CMSG_CLOEXEC: MsgFlag.MSG_CMSG_CLOEXEC
"""
Declared as `MSG_CMSG_CLOEXEC = MsgFlag.MSG_CMSG_CLOEXEC`. Use the symbolic name because values can differ between platforms or releases.
"""

MSG_CONFIRM: MsgFlag.MSG_CONFIRM
"""
Declared as `MSG_CONFIRM = MsgFlag.MSG_CONFIRM`. Use the symbolic name because values can differ between platforms or releases.
"""

MSG_FASTOPEN: MsgFlag.MSG_FASTOPEN
"""
Declared as `MSG_FASTOPEN = MsgFlag.MSG_FASTOPEN`. Use the symbolic name because values can differ between platforms or releases.
"""

MSG_MORE: MsgFlag.MSG_MORE
"""
Declared as `MSG_MORE = MsgFlag.MSG_MORE`. Use the symbolic name because values can differ between platforms or releases.
"""

MSG_NOTIFICATION: MsgFlag.MSG_NOTIFICATION
"""
Declared as `MSG_NOTIFICATION = MsgFlag.MSG_NOTIFICATION`. Use the symbolic name because values can differ between platforms or releases.
"""

MSG_EOF: MsgFlag.MSG_EOF
"""
Declared as `MSG_EOF = MsgFlag.MSG_EOF`. Use the symbolic name because values can differ between platforms or releases.
"""

class AddressInfo(IntFlag):
  """
  An enumeration.
  """

  AI_ADDRCONFIG: int
  """
  Declared as `AI_ADDRCONFIG = 32`. Use the symbolic name because values can differ between platforms or releases.
  """

  AI_ALL: int
  """
  Declared as `AI_ALL = 16`. Use the symbolic name because values can differ between platforms or releases.
  """

  AI_CANONNAME: int
  """
  Declared as `AI_CANONNAME = 2`. Use the symbolic name because values can differ between platforms or releases.
  """

  AI_NUMERICHOST: int
  """
  Declared as `AI_NUMERICHOST = 4`. Use the symbolic name because values can differ between platforms or releases.
  """

  AI_NUMERICSERV: int
  """
  Declared as `AI_NUMERICSERV = 1024`. Use the symbolic name because values can differ between platforms or releases.
  """

  AI_PASSIVE: int
  """
  Declared as `AI_PASSIVE = 1`. Use the symbolic name because values can differ between platforms or releases.
  """

  AI_V4MAPPED: int
  """
  Declared as `AI_V4MAPPED = 8`. Use the symbolic name because values can differ between platforms or releases.
  """

  AI_DEFAULT: int
  """
  Declared as `AI_DEFAULT = 1536`. Use the symbolic name because values can differ between platforms or releases.
  """

  AI_MASK: int
  """
  Declared as `AI_MASK = 5127`. Use the symbolic name because values can differ between platforms or releases.
  """

  AI_V4MAPPED_CFG: int
  """
  Declared as `AI_V4MAPPED_CFG = 512`. Use the symbolic name because values can differ between platforms or releases.
  """

AI_ADDRCONFIG: AddressInfo.AI_ADDRCONFIG
"""
Declared as `AI_ADDRCONFIG = AddressInfo.AI_ADDRCONFIG`. Use the symbolic name because values can differ between platforms or releases.
"""

AI_ALL: AddressInfo.AI_ALL
"""
Declared as `AI_ALL = AddressInfo.AI_ALL`. Use the symbolic name because values can differ between platforms or releases.
"""

AI_CANONNAME: AddressInfo.AI_CANONNAME
"""
Declared as `AI_CANONNAME = AddressInfo.AI_CANONNAME`. Use the symbolic name because values can differ between platforms or releases.
"""

AI_NUMERICHOST: AddressInfo.AI_NUMERICHOST
"""
Declared as `AI_NUMERICHOST = AddressInfo.AI_NUMERICHOST`. Use the symbolic name because values can differ between platforms or releases.
"""

AI_NUMERICSERV: AddressInfo.AI_NUMERICSERV
"""
Declared as `AI_NUMERICSERV = AddressInfo.AI_NUMERICSERV`. Use the symbolic name because values can differ between platforms or releases.
"""

AI_PASSIVE: AddressInfo.AI_PASSIVE
"""
Declared as `AI_PASSIVE = AddressInfo.AI_PASSIVE`. Use the symbolic name because values can differ between platforms or releases.
"""

AI_V4MAPPED: AddressInfo.AI_V4MAPPED
"""
Declared as `AI_V4MAPPED = AddressInfo.AI_V4MAPPED`. Use the symbolic name because values can differ between platforms or releases.
"""

AI_DEFAULT: AddressInfo.AI_DEFAULT
"""
Declared as `AI_DEFAULT = AddressInfo.AI_DEFAULT`. Use the symbolic name because values can differ between platforms or releases.
"""

AI_MASK: AddressInfo.AI_MASK
"""
Declared as `AI_MASK = AddressInfo.AI_MASK`. Use the symbolic name because values can differ between platforms or releases.
"""

AI_V4MAPPED_CFG: AddressInfo.AI_V4MAPPED_CFG
"""
Declared as `AI_V4MAPPED_CFG = AddressInfo.AI_V4MAPPED_CFG`. Use the symbolic name because values can differ between platforms or releases.
"""

errorTab: dict[int, str]
"""
Access `socket.errorTab` as a `dict[int, str]` value after importing `socket`.
"""

class socket:
  """
  A subclass of _socket.socket adding the makefile() method.
  """

  def dup(self) -> socket:
    """
    Duplicate the socket. Return a new socket object connected to the same system resource. The new socket is non-inheritable.
    """
    ...

  def accept(self) -> tuple[socket, _RetAddress]:
    """
    Wait for an incoming connection. Return a new socket representing the connection, and the address of the client. For IP sockets, the address info is a pair (hostaddr, port).
    """
    ...

  def makefile(self, mode: Literal['b', 'rb', 'br', 'wb', 'bw', 'rwb', 'rbw', 'wrb', 'wbr', 'brw', 'bwr'], buffering: Literal[0], *, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> SocketIO:
    """
    The arguments are as for io.open() after the filename, except the only supported mode values are 'r' (default), 'w', 'b', or a combination of those.
    """
    ...

  def makefile(self, mode: Literal['rwb', 'rbw', 'wrb', 'wbr', 'brw', 'bwr'], buffering: Literal[-1, 1] | None=None, *, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> BufferedRWPair:
    """
    The arguments are as for io.open() after the filename, except the only supported mode values are 'r' (default), 'w', 'b', or a combination of those.
    """
    ...

  def makefile(self, mode: Literal['rb', 'br'], buffering: Literal[-1, 1] | None=None, *, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> BufferedReader:
    """
    The arguments are as for io.open() after the filename, except the only supported mode values are 'r' (default), 'w', 'b', or a combination of those.
    """
    ...

  def makefile(self, mode: Literal['wb', 'bw'], buffering: Literal[-1, 1] | None=None, *, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> BufferedWriter:
    """
    The arguments are as for io.open() after the filename, except the only supported mode values are 'r' (default), 'w', 'b', or a combination of those.
    """
    ...

  def makefile(self, mode: Literal['b', 'rb', 'br', 'wb', 'bw', 'rwb', 'rbw', 'wrb', 'wbr', 'brw', 'bwr'], buffering: int, *, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> IOBase:
    """
    The arguments are as for io.open() after the filename, except the only supported mode values are 'r' (default), 'w', 'b', or a combination of those.
    """
    ...

  def makefile(self, mode: Literal['r', 'w', 'rw', 'wr', '']='r', buffering: int | None=None, *, encoding: str | None=None, errors: str | None=None, newline: str | None=None) -> TextIOWrapper:
    """
    The arguments are as for io.open() after the filename, except the only supported mode values are 'r' (default), 'w', 'b', or a combination of those.
    """
    ...

  def sendfile(self, file: _SendableFile, offset: int=0, count: int | None=None) -> int:
    """
    Send a file until EOF is reached by using high-performance os.sendfile() and return the total number of bytes which were sent. *file* must be a regular file object opened in binary mode. If os.sendfile() is not available (e.g. Windows) or file is not a regular file socket.send() will be used instead. *offset* tells from where to start reading the file.
    """
    ...

  family: AddressFamily
  """
  The socket family.
  """

  type: SocketKind
  """
  The socket type.
  """

  def get_inheritable(self) -> bool:
    """
    Get the inheritable flag of the socket
    """
    ...

  def set_inheritable(self, inheritable: bool) -> None:
    """
    Set the inheritable flag of the socket
    """
    ...

def fromfd(fd: SupportsIndex, family: AddressFamily | int, type: SocketKind | int, proto: int=0) -> socket:
  """
  Create a socket object from a duplicate of the given file descriptor. The remaining arguments are the same as for socket().
  """
  ...

def send_fds(sock: socket, buffers: Iterable[ReadableBuffer], fds: Iterable[int], flags: Unused=0, address: Unused=None) -> int:
  """
  Send the list of file descriptors fds over an AF_UNIX socket.
  """
  ...

def recv_fds(sock: socket, bufsize: int, maxfds: int, flags: int=0) -> tuple[bytes, list[int], int, Any]:
  """
  Receive up to maxfds file descriptors returning the message data and a list containing the descriptors.
  """
  ...

def fromshare(info: bytes) -> socket:
  """
  Instantiate a socket from data obtained from the `socket.share` method.  The socket is assumed to be in blocking mode.
  """
  ...

def socketpair(family: int=..., type: int=..., proto: int=0) -> tuple[socket, socket]:
  """
  Build a pair of connected socket objects using the given address family, socket type, and protocol number.  Address family, socket type, and protocol number are as for the `socket.socket` function. The default family is `AF_UNIX` if defined on the platform; otherwise, the default is `AF_INET`.
  """
  ...

def socketpair(family: int | AddressFamily | None=None, type: SocketKind | int=..., proto: int=0) -> tuple[socket, socket]:
  """
  Build a pair of connected socket objects using the given address family, socket type, and protocol number.  Address family, socket type, and protocol number are as for the `socket.socket` function. The default family is `AF_UNIX` if defined on the platform; otherwise, the default is `AF_INET`.
  """
  ...

class SocketIO(RawIOBase):
  """
  Raw I/O implementation for stream sockets.
  """

  def readinto(self, b: WriteableBuffer) -> int | None:
    """
    Read up to len(b) bytes into the writable buffer *b* and return the number of bytes read. If the socket is non-blocking and no bytes are available, None is returned.
    """
    ...

  def write(self, b: ReadableBuffer) -> int | None:
    """
    Write the given bytes or bytearray object *b* to the socket and return the number of bytes written. This can be less than len(b) if not all data could be written. If the socket is non-blocking and no bytes could be written None is returned.
    """
    ...

  name: int
  """
  Name exposed by `SocketIO`. Read it from the instance as `obj.name`.
  """

  mode: Literal['rb', 'wb', 'rwb']
  """
  Returns `self._mode`.
  """

def getfqdn(name: str='') -> str:
  """
  Get fully qualified domain name from name.
  """
  ...

def create_connection(address: tuple[str | None, bytes | str | int | None], timeout: float | None=..., source_address: _Address | None=None, *, all_errors: bool=False) -> socket:
  """
  Connect to *address* and return the socket object.
  """
  ...

def create_connection(address: tuple[str | None, int], timeout: float | None=..., source_address: _Address | None=None) -> socket:
  """
  Connect to *address* and return the socket object.
  """
  ...

def has_dualstack_ipv6() -> bool:
  """
  Return True if the platform supports creating a SOCK_STREAM socket which can handle both AF_INET and AF_INET6 (IPv4 / IPv6) connections.
  """
  ...

def create_server(address: _Address, *, family: int=..., backlog: int | None=None, reuse_port: bool=False, dualstack_ipv6: bool=False) -> socket:
  """
  Convenience function which creates a SOCK_STREAM type socket bound to *address* (a 2-tuple (host, port)) and return the socket object.
  """
  ...

def getaddrinfo(host: bytes | str | None, port: bytes | str | int | None, family: int=0, type: int=0, proto: int=0, flags: int=0) -> list[tuple[AddressFamily, SocketKind, int, str, tuple[str, int] | tuple[str, int, int, int] | tuple[int, bytes]]]:
  """
  Resolve host and port into list of address info entries.
  """
  ...

CAPI: CapsuleType
"""
Reference `socket.CAPI` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAPI')` on other platforms.
"""

EAI_AGAIN: int
"""
Reference `socket.EAI_AGAIN` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'EAI_AGAIN')` on other platforms.
"""

EAI_BADFLAGS: int
"""
Reference `socket.EAI_BADFLAGS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'EAI_BADFLAGS')` on other platforms.
"""

EAI_FAIL: int
"""
Reference `socket.EAI_FAIL` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'EAI_FAIL')` on other platforms.
"""

EAI_FAMILY: int
"""
Reference `socket.EAI_FAMILY` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'EAI_FAMILY')` on other platforms.
"""

EAI_MEMORY: int
"""
Reference `socket.EAI_MEMORY` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'EAI_MEMORY')` on other platforms.
"""

EAI_NODATA: int
"""
Reference `socket.EAI_NODATA` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'EAI_NODATA')` on other platforms.
"""

EAI_NONAME: int
"""
Reference `socket.EAI_NONAME` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'EAI_NONAME')` on other platforms.
"""

EAI_SERVICE: int
"""
Reference `socket.EAI_SERVICE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'EAI_SERVICE')` on other platforms.
"""

EAI_SOCKTYPE: int
"""
Reference `socket.EAI_SOCKTYPE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'EAI_SOCKTYPE')` on other platforms.
"""

INADDR_ALLHOSTS_GROUP: int
"""
Reference `socket.INADDR_ALLHOSTS_GROUP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'INADDR_ALLHOSTS_GROUP')` on other platforms.
"""

INADDR_ANY: int
"""
Reference `socket.INADDR_ANY` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'INADDR_ANY')` on other platforms.
"""

INADDR_BROADCAST: int
"""
Reference `socket.INADDR_BROADCAST` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'INADDR_BROADCAST')` on other platforms.
"""

INADDR_LOOPBACK: int
"""
Reference `socket.INADDR_LOOPBACK` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'INADDR_LOOPBACK')` on other platforms.
"""

INADDR_MAX_LOCAL_GROUP: int
"""
Reference `socket.INADDR_MAX_LOCAL_GROUP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'INADDR_MAX_LOCAL_GROUP')` on other platforms.
"""

INADDR_NONE: int
"""
Reference `socket.INADDR_NONE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'INADDR_NONE')` on other platforms.
"""

INADDR_UNSPEC_GROUP: int
"""
Reference `socket.INADDR_UNSPEC_GROUP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'INADDR_UNSPEC_GROUP')` on other platforms.
"""

IP_ADD_MEMBERSHIP: int
"""
Reference `socket.IP_ADD_MEMBERSHIP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_ADD_MEMBERSHIP')` on other platforms.
"""

IP_DROP_MEMBERSHIP: int
"""
Reference `socket.IP_DROP_MEMBERSHIP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_DROP_MEMBERSHIP')` on other platforms.
"""

IP_HDRINCL: int
"""
Reference `socket.IP_HDRINCL` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_HDRINCL')` on other platforms.
"""

IP_MULTICAST_IF: int
"""
Reference `socket.IP_MULTICAST_IF` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_MULTICAST_IF')` on other platforms.
"""

IP_MULTICAST_LOOP: int
"""
Reference `socket.IP_MULTICAST_LOOP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_MULTICAST_LOOP')` on other platforms.
"""

IP_MULTICAST_TTL: int
"""
Reference `socket.IP_MULTICAST_TTL` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_MULTICAST_TTL')` on other platforms.
"""

IP_OPTIONS: int
"""
Reference `socket.IP_OPTIONS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_OPTIONS')` on other platforms.
"""

IP_RECVTOS: int
"""
Reference `socket.IP_RECVTOS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_RECVTOS')` on other platforms.
"""

IP_TOS: int
"""
Reference `socket.IP_TOS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_TOS')` on other platforms.
"""

IP_TTL: int
"""
Reference `socket.IP_TTL` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_TTL')` on other platforms.
"""

IPPORT_RESERVED: int
"""
Reference `socket.IPPORT_RESERVED` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPORT_RESERVED')` on other platforms.
"""

IPPORT_USERRESERVED: int
"""
Reference `socket.IPPORT_USERRESERVED` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPORT_USERRESERVED')` on other platforms.
"""

IPPROTO_AH: int
"""
Reference `socket.IPPROTO_AH` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_AH')` on other platforms.
"""

IPPROTO_DSTOPTS: int
"""
Reference `socket.IPPROTO_DSTOPTS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_DSTOPTS')` on other platforms.
"""

IPPROTO_EGP: int
"""
Reference `socket.IPPROTO_EGP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_EGP')` on other platforms.
"""

IPPROTO_ESP: int
"""
Reference `socket.IPPROTO_ESP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_ESP')` on other platforms.
"""

IPPROTO_FRAGMENT: int
"""
Reference `socket.IPPROTO_FRAGMENT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_FRAGMENT')` on other platforms.
"""

IPPROTO_HOPOPTS: int
"""
Reference `socket.IPPROTO_HOPOPTS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_HOPOPTS')` on other platforms.
"""

IPPROTO_ICMP: int
"""
Reference `socket.IPPROTO_ICMP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_ICMP')` on other platforms.
"""

IPPROTO_ICMPV6: int
"""
Reference `socket.IPPROTO_ICMPV6` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_ICMPV6')` on other platforms.
"""

IPPROTO_IDP: int
"""
Reference `socket.IPPROTO_IDP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_IDP')` on other platforms.
"""

IPPROTO_IGMP: int
"""
Reference `socket.IPPROTO_IGMP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_IGMP')` on other platforms.
"""

IPPROTO_IP: int
"""
Reference `socket.IPPROTO_IP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_IP')` on other platforms.
"""

IPPROTO_IPV6: int
"""
Reference `socket.IPPROTO_IPV6` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_IPV6')` on other platforms.
"""

IPPROTO_NONE: int
"""
Reference `socket.IPPROTO_NONE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_NONE')` on other platforms.
"""

IPPROTO_PIM: int
"""
Reference `socket.IPPROTO_PIM` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_PIM')` on other platforms.
"""

IPPROTO_PUP: int
"""
Reference `socket.IPPROTO_PUP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_PUP')` on other platforms.
"""

IPPROTO_RAW: int
"""
Reference `socket.IPPROTO_RAW` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_RAW')` on other platforms.
"""

IPPROTO_ROUTING: int
"""
Reference `socket.IPPROTO_ROUTING` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_ROUTING')` on other platforms.
"""

IPPROTO_SCTP: int
"""
Reference `socket.IPPROTO_SCTP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_SCTP')` on other platforms.
"""

IPPROTO_TCP: int
"""
Reference `socket.IPPROTO_TCP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_TCP')` on other platforms.
"""

IPPROTO_UDP: int
"""
Reference `socket.IPPROTO_UDP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_UDP')` on other platforms.
"""

IPV6_CHECKSUM: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_CHECKSUM')` before using it on a platform without full IPv6 support.
"""

IPV6_DONTFRAG: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_DONTFRAG')` before using it on a platform without full IPv6 support.
"""

IPV6_HOPLIMIT: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_HOPLIMIT')` before using it on a platform without full IPv6 support.
"""

IPV6_HOPOPTS: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_HOPOPTS')` before using it on a platform without full IPv6 support.
"""

IPV6_JOIN_GROUP: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_JOIN_GROUP')` before using it on a platform without full IPv6 support.
"""

IPV6_LEAVE_GROUP: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_LEAVE_GROUP')` before using it on a platform without full IPv6 support.
"""

IPV6_MULTICAST_HOPS: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_MULTICAST_HOPS')` before using it on a platform without full IPv6 support.
"""

IPV6_MULTICAST_IF: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_MULTICAST_IF')` before using it on a platform without full IPv6 support.
"""

IPV6_MULTICAST_LOOP: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_MULTICAST_LOOP')` before using it on a platform without full IPv6 support.
"""

IPV6_PKTINFO: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_PKTINFO')` before using it on a platform without full IPv6 support.
"""

IPV6_RECVRTHDR: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_RECVRTHDR')` before using it on a platform without full IPv6 support.
"""

IPV6_RECVTCLASS: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_RECVTCLASS')` before using it on a platform without full IPv6 support.
"""

IPV6_RTHDR: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_RTHDR')` before using it on a platform without full IPv6 support.
"""

IPV6_TCLASS: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_TCLASS')` before using it on a platform without full IPv6 support.
"""

IPV6_UNICAST_HOPS: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_UNICAST_HOPS')` before using it on a platform without full IPv6 support.
"""

IPV6_V6ONLY: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_V6ONLY')` before using it on a platform without full IPv6 support.
"""

NI_DGRAM: int
"""
Reference `socket.NI_DGRAM` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'NI_DGRAM')` on other platforms.
"""

NI_MAXHOST: int
"""
Reference `socket.NI_MAXHOST` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'NI_MAXHOST')` on other platforms.
"""

NI_MAXSERV: int
"""
Reference `socket.NI_MAXSERV` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'NI_MAXSERV')` on other platforms.
"""

NI_NAMEREQD: int
"""
Reference `socket.NI_NAMEREQD` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'NI_NAMEREQD')` on other platforms.
"""

NI_NOFQDN: int
"""
Reference `socket.NI_NOFQDN` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'NI_NOFQDN')` on other platforms.
"""

NI_NUMERICHOST: int
"""
Reference `socket.NI_NUMERICHOST` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'NI_NUMERICHOST')` on other platforms.
"""

NI_NUMERICSERV: int
"""
Reference `socket.NI_NUMERICSERV` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'NI_NUMERICSERV')` on other platforms.
"""

SHUT_RD: int
"""
These constants are used by the `socket.socket.shutdown` method of socket objects.
"""

SHUT_RDWR: int
"""
Reference `socket.SHUT_RDWR` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SHUT_RDWR')` on other platforms.
"""

SHUT_WR: int
"""
Reference `socket.SHUT_WR` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SHUT_WR')` on other platforms.
"""

SO_ACCEPTCONN: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_ACCEPTCONN)`. Availability depends on the operating system.
"""

SO_BROADCAST: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_BROADCAST)`. Availability depends on the operating system.
"""

SO_DEBUG: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_DEBUG)`. Availability depends on the operating system.
"""

SO_DONTROUTE: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_DONTROUTE)`. Availability depends on the operating system.
"""

SO_ERROR: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_ERROR)`. Availability depends on the operating system.
"""

SO_KEEPALIVE: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_KEEPALIVE)`. Availability depends on the operating system.
"""

SO_LINGER: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_LINGER)`. Availability depends on the operating system.
"""

SO_OOBINLINE: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_OOBINLINE)`. Availability depends on the operating system.
"""

SO_RCVBUF: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_RCVBUF)`. Availability depends on the operating system.
"""

SO_RCVLOWAT: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_RCVLOWAT)`. Availability depends on the operating system.
"""

SO_RCVTIMEO: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_RCVTIMEO)`. Availability depends on the operating system.
"""

SO_REUSEADDR: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR)`. Availability depends on the operating system.
"""

SO_SNDBUF: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_SNDBUF)`. Availability depends on the operating system.
"""

SO_SNDLOWAT: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_SNDLOWAT)`. Availability depends on the operating system.
"""

SO_SNDTIMEO: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_SNDTIMEO)`. Availability depends on the operating system.
"""

SO_TYPE: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_TYPE)`. Availability depends on the operating system.
"""

SOL_IP: int
"""
Reference `socket.SOL_IP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SOL_IP')` on other platforms.
"""

SOL_SOCKET: int
"""
Reference `socket.SOL_SOCKET` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SOL_SOCKET')` on other platforms.
"""

SOL_TCP: int
"""
Reference `socket.SOL_TCP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SOL_TCP')` on other platforms.
"""

SOL_UDP: int
"""
Reference `socket.SOL_UDP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SOL_UDP')` on other platforms.
"""

SOMAXCONN: int
"""
Reference `socket.SOMAXCONN` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SOMAXCONN')` on other platforms.
"""

TCP_FASTOPEN: int
"""
Reference `socket.TCP_FASTOPEN` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_FASTOPEN')` on other platforms.
"""

TCP_KEEPCNT: int
"""
Reference `socket.TCP_KEEPCNT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_KEEPCNT')` on other platforms.
"""

TCP_KEEPINTVL: int
"""
Reference `socket.TCP_KEEPINTVL` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_KEEPINTVL')` on other platforms.
"""

TCP_MAXSEG: int
"""
Reference `socket.TCP_MAXSEG` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_MAXSEG')` on other platforms.
"""

TCP_NODELAY: int
"""
Reference `socket.TCP_NODELAY` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_NODELAY')` on other platforms.
"""

SocketType: socket
"""
Declared as `SocketType = socket`.
"""

def close(fd: SupportsIndex, /) -> None:
  """
  Close a socket file descriptor. This is like `os.close`, but for sockets. On some platforms (most notably Windows) `os.close` does not work for socket file descriptors.
  """
  ...

def dup(fd: SupportsIndex, /) -> int:
  """
  Call `socket.dup(fd)`. The annotated result is `int`.
  """
  ...

def getdefaulttimeout() -> float | None:
  """
  Return the default timeout in seconds (float) for new socket objects. A value of `None` indicates that new socket objects have no timeout. When the socket module is first imported, the default is `None`.
  """
  ...

def gethostbyaddr(ip_address: str, /) -> tuple[str, list[str], list[str]]:
  """
  Return a 3-tuple `(hostname, aliaslist, ipaddrlist)` where *hostname* is the primary host name responding to the given *ip_address*, *aliaslist* is a (possibly empty) list of alternative host names for the same address, and *ipaddrlist* is a list of IPv4/v6 addresses for the same interface on the same host (most likely containing only a single address). To find the fully qualified domain name, use the function `getfqdn`. `gethostbyaddr` supports both IPv4 and IPv6.
  """
  ...

def gethostbyname(hostname: str, /) -> str:
  """
  Translate a host name to IPv4 address format.  The IPv4 address is returned as a string, such as  `'100.50.200.5'`.  If the host name is an IPv4 address itself it is returned unchanged.  See `gethostbyname_ex` for a more complete interface. `gethostbyname` does not support IPv6 name resolution, and
  """
  ...

def gethostbyname_ex(hostname: str, /) -> tuple[str, list[str], list[str]]:
  """
  Translate a host name to IPv4 address format, extended interface. Return a 3-tuple `(hostname, aliaslist, ipaddrlist)` where *hostname* is the host's primary host name, *aliaslist* is a (possibly empty) list of alternative host names for the same address, and *ipaddrlist* is a list of IPv4 addresses for the same interface on the same host (often but not always a single address).
  """
  ...

def gethostname() -> str:
  """
  Return a string containing the hostname of the machine where  the Python interpreter is currently executing.
  """
  ...

def getnameinfo(sockaddr: tuple[str, int] | tuple[str, int, int, int] | tuple[int, bytes], flags: int, /) -> tuple[str, str]:
  """
  Translate a socket address *sockaddr* into a 2-tuple `(host, port)`. Depending on the settings of *flags*, the result can contain a fully qualified domain name or numeric address representation in *host*.  Similarly, *port* can contain a string port name or a numeric port number.
  """
  ...

def getprotobyname(protocolname: str, /) -> int:
  """
  Translate an internet protocol name (for example, `'icmp'`) to a constant suitable for passing as the (optional) third argument to the `socket.socket` function.  This is usually only needed for sockets opened in "raw" mode (`SOCK_RAW`); for the normal socket modes, the correct protocol is chosen automatically if the protocol is omitted or zero.
  """
  ...

def getservbyname(servicename: str, protocolname: str=..., /) -> int:
  """
  Translate an internet service name and protocol name to a port number for that service.  The optional protocol name, if given, should be `'tcp'` or `'udp'`, otherwise any protocol will match.
  """
  ...

def getservbyport(port: int, protocolname: str=..., /) -> str:
  """
  Translate an internet port number and protocol name to a service name for that service.  The optional protocol name, if given, should be `'tcp'` or `'udp'`, otherwise any protocol will match.
  """
  ...

has_ipv6: bool
"""
This constant contains a boolean value which indicates if IPv6 is supported on this platform.
"""

def htonl(x: int, /) -> int:
  """
  Convert 32-bit positive integers from host to network byte order.  On machines where the host byte order is the same as network byte order, this is a no-op; otherwise, it performs a 4-byte swap operation.
  """
  ...

def htons(x: int, /) -> int:
  """
  Convert 16-bit positive integers from host to network byte order.  On machines where the host byte order is the same as network byte order, this is a no-op; otherwise, it performs a 2-byte swap operation.
  """
  ...

def if_indextoname(if_index: int, /) -> str:
  """
  Return a network interface name corresponding to an interface index number.
  """
  ...

def if_indextoname(index: int, /) -> str:
  """
  Return a network interface name corresponding to an interface index number.
  """
  ...

def if_nameindex() -> list[tuple[int, str]]:
  """
  Return a list of network interface information (index int, name string) tuples.
  """
  ...

def if_nametoindex(oname: str, /) -> int:
  """
  Return a network interface index number corresponding to an interface name.
  """
  ...

def inet_aton(ip_addr: str, /) -> bytes:
  """
  Convert an IPv4 address from dotted-quad string format (for example, '123.45.67.89') to 32-bit packed binary format, as a bytes object four characters in length.  This is useful when conversing with a program that uses the standard C library and needs objects of type `in_addr`, which is the C type for the 32-bit packed binary this function returns.
  """
  ...

def inet_ntoa(packed_ip: ReadableBuffer, /) -> str:
  """
  Convert a 32-bit packed IPv4 address (a `bytes-like object` four bytes in length) to its standard dotted-quad string representation (for example, '123.45.67.89').  This is useful when conversing with a program that uses the standard C library and needs objects of type `in_addr`, which is the C type for the 32-bit packed binary data this function takes as an argument.
  """
  ...

def inet_ntop(address_family: int, packed_ip: ReadableBuffer, /) -> str:
  """
  Convert a packed IP address (a `bytes-like object` of some number of bytes) to its standard, family-specific string representation (for example, `'7.10.0.5'` or `'5aef:2b::8'`).
  """
  ...

def inet_pton(address_family: int, ip_string: str, /) -> bytes:
  """
  Convert an IP address from its family-specific string format to a packed, binary format. `inet_pton` is useful when a library or network protocol calls for an object of type `in_addr` (similar to
  """
  ...

def ntohl(x: int, /) -> int:
  """
  Convert 32-bit positive integers from network to host byte order.  On machines where the host byte order is the same as network byte order, this is a no-op; otherwise, it performs a 4-byte swap operation.
  """
  ...

def ntohs(x: int, /) -> int:
  """
  Convert 16-bit positive integers from network to host byte order.  On machines where the host byte order is the same as network byte order, this is a no-op; otherwise, it performs a 2-byte swap operation.
  """
  ...

def setdefaulttimeout(timeout: float | None, /) -> None:
  """
  Set the default timeout in seconds (float) for new socket objects.  When the socket module is first imported, the default is `None`.  See
  """
  ...

IPPROTO_CBT: int
"""
Reference `socket.IPPROTO_CBT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_CBT')` on other platforms.
"""

IPPROTO_ICLFXBM: int
"""
Reference `socket.IPPROTO_ICLFXBM` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_ICLFXBM')` on other platforms.
"""

IPPROTO_IGP: int
"""
Reference `socket.IPPROTO_IGP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_IGP')` on other platforms.
"""

IPPROTO_L2TP: int
"""
Reference `socket.IPPROTO_L2TP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_L2TP')` on other platforms.
"""

IPPROTO_PGM: int
"""
Reference `socket.IPPROTO_PGM` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_PGM')` on other platforms.
"""

IPPROTO_RDP: int
"""
Reference `socket.IPPROTO_RDP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_RDP')` on other platforms.
"""

IPPROTO_ST: int
"""
Reference `socket.IPPROTO_ST` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_ST')` on other platforms.
"""

RCVALL_MAX: int
"""
Reference `socket.RCVALL_MAX` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'RCVALL_MAX')` on other platforms.
"""

RCVALL_OFF: int
"""
Reference `socket.RCVALL_OFF` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'RCVALL_OFF')` on other platforms.
"""

RCVALL_ON: int
"""
Reference `socket.RCVALL_ON` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'RCVALL_ON')` on other platforms.
"""

RCVALL_SOCKETLEVELONLY: int
"""
Reference `socket.RCVALL_SOCKETLEVELONLY` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'RCVALL_SOCKETLEVELONLY')` on other platforms.
"""

SIO_KEEPALIVE_VALS: int
"""
Reference `socket.SIO_KEEPALIVE_VALS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SIO_KEEPALIVE_VALS')` on other platforms.
"""

SIO_LOOPBACK_FAST_PATH: int
"""
Reference `socket.SIO_LOOPBACK_FAST_PATH` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SIO_LOOPBACK_FAST_PATH')` on other platforms.
"""

SIO_RCVALL: int
"""
Constants for Windows' WSAIoctl(). The constants are used as arguments to the
"""

SO_EXCLUSIVEADDRUSE: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_EXCLUSIVEADDRUSE)`. Availability depends on the operating system.
"""

PF_SYSTEM: int
"""
Reference `socket.PF_SYSTEM` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'PF_SYSTEM')` on other platforms.
"""

SYSPROTO_CONTROL: int
"""
Reference `socket.SYSPROTO_CONTROL` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SYSPROTO_CONTROL')` on other platforms.
"""

TCP_KEEPIDLE: int
"""
Reference `socket.TCP_KEEPIDLE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_KEEPIDLE')` on other platforms.
"""

IP_TRANSPARENT: int
"""
Reference `socket.IP_TRANSPARENT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_TRANSPARENT')` on other platforms.
"""

IPX_TYPE: int
"""
Reference `socket.IPX_TYPE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPX_TYPE')` on other platforms.
"""

SCM_CREDENTIALS: int
"""
Reference `socket.SCM_CREDENTIALS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SCM_CREDENTIALS')` on other platforms.
"""

SO_DOMAIN: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_DOMAIN)`. Availability depends on the operating system.
"""

SO_MARK: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_MARK)`. Availability depends on the operating system.
"""

SO_PASSCRED: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_PASSCRED)`. Availability depends on the operating system.
"""

SO_PASSSEC: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_PASSSEC)`. Availability depends on the operating system.
"""

SO_PEERCRED: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_PEERCRED)`. Availability depends on the operating system.
"""

SO_PEERSEC: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_PEERSEC)`. Availability depends on the operating system.
"""

SO_PRIORITY: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_PRIORITY)`. Availability depends on the operating system.
"""

SO_PROTOCOL: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_PROTOCOL)`. Availability depends on the operating system.
"""

SOL_ATALK: int
"""
Reference `socket.SOL_ATALK` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SOL_ATALK')` on other platforms.
"""

SOL_AX25: int
"""
Reference `socket.SOL_AX25` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SOL_AX25')` on other platforms.
"""

SOL_HCI: int
"""
Reference `socket.SOL_HCI` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SOL_HCI')` on other platforms.
"""

SOL_IPX: int
"""
Reference `socket.SOL_IPX` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SOL_IPX')` on other platforms.
"""

SOL_NETROM: int
"""
Reference `socket.SOL_NETROM` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SOL_NETROM')` on other platforms.
"""

SOL_ROSE: int
"""
Reference `socket.SOL_ROSE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SOL_ROSE')` on other platforms.
"""

TCP_CONGESTION: int
"""
Reference `socket.TCP_CONGESTION` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_CONGESTION')` on other platforms.
"""

TCP_CORK: int
"""
Reference `socket.TCP_CORK` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_CORK')` on other platforms.
"""

TCP_DEFER_ACCEPT: int
"""
Reference `socket.TCP_DEFER_ACCEPT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_DEFER_ACCEPT')` on other platforms.
"""

TCP_INFO: int
"""
Reference `socket.TCP_INFO` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_INFO')` on other platforms.
"""

TCP_LINGER2: int
"""
Reference `socket.TCP_LINGER2` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_LINGER2')` on other platforms.
"""

TCP_QUICKACK: int
"""
Reference `socket.TCP_QUICKACK` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_QUICKACK')` on other platforms.
"""

TCP_QUICKACK: int
"""
Reference `socket.TCP_QUICKACK` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_QUICKACK')` on other platforms.
"""

TCP_SYNCNT: int
"""
Reference `socket.TCP_SYNCNT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_SYNCNT')` on other platforms.
"""

TCP_USER_TIMEOUT: int
"""
Reference `socket.TCP_USER_TIMEOUT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_USER_TIMEOUT')` on other platforms.
"""

TCP_WINDOW_CLAMP: int
"""
Reference `socket.TCP_WINDOW_CLAMP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_WINDOW_CLAMP')` on other platforms.
"""

IP_BIND_ADDRESS_NO_PORT: int
"""
Reference `socket.IP_BIND_ADDRESS_NO_PORT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_BIND_ADDRESS_NO_PORT')` on other platforms.
"""

def CMSG_LEN(length: int, /) -> int:
  """
  Return the total length, without trailing padding, of an ancillary data item with associated data of the given *length*.  This value can often be used as the buffer size for `socket.recvmsg` to receive a single item of ancillary data, but `3542` requires portable applications to use `CMSG_SPACE` and thus include space for padding, even when the item will be the last in the buffer.  Raises `OverflowError` if *length* is outside the permissible range of values.
  """
  ...

def CMSG_SPACE(length: int, /) -> int:
  """
  Return the buffer size needed for `socket.recvmsg` to receive an ancillary data item with associated data of the given *length*, along with any trailing padding.  The buffer space needed to receive multiple items is the sum of the `CMSG_SPACE` values for their associated data lengths.  Raises
  """
  ...

EAI_ADDRFAMILY: int
"""
Reference `socket.EAI_ADDRFAMILY` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'EAI_ADDRFAMILY')` on other platforms.
"""

EAI_OVERFLOW: int
"""
Reference `socket.EAI_OVERFLOW` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'EAI_OVERFLOW')` on other platforms.
"""

EAI_SYSTEM: int
"""
Reference `socket.EAI_SYSTEM` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'EAI_SYSTEM')` on other platforms.
"""

IP_DEFAULT_MULTICAST_LOOP: int
"""
Reference `socket.IP_DEFAULT_MULTICAST_LOOP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_DEFAULT_MULTICAST_LOOP')` on other platforms.
"""

IP_DEFAULT_MULTICAST_TTL: int
"""
Reference `socket.IP_DEFAULT_MULTICAST_TTL` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_DEFAULT_MULTICAST_TTL')` on other platforms.
"""

IP_MAX_MEMBERSHIPS: int
"""
Reference `socket.IP_MAX_MEMBERSHIPS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_MAX_MEMBERSHIPS')` on other platforms.
"""

IP_RECVOPTS: int
"""
Reference `socket.IP_RECVOPTS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_RECVOPTS')` on other platforms.
"""

IP_RECVRETOPTS: int
"""
Reference `socket.IP_RECVRETOPTS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_RECVRETOPTS')` on other platforms.
"""

IP_RETOPTS: int
"""
Reference `socket.IP_RETOPTS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_RETOPTS')` on other platforms.
"""

IPPROTO_GRE: int
"""
Reference `socket.IPPROTO_GRE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_GRE')` on other platforms.
"""

IPPROTO_IPIP: int
"""
Reference `socket.IPPROTO_IPIP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_IPIP')` on other platforms.
"""

IPPROTO_RSVP: int
"""
Reference `socket.IPPROTO_RSVP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_RSVP')` on other platforms.
"""

IPPROTO_TP: int
"""
Reference `socket.IPPROTO_TP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_TP')` on other platforms.
"""

IPV6_RTHDR_TYPE_0: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_RTHDR_TYPE_0')` before using it on a platform without full IPv6 support.
"""

SCM_RIGHTS: int
"""
Reference `socket.SCM_RIGHTS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SCM_RIGHTS')` on other platforms.
"""

SO_REUSEPORT: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT)`. Availability depends on the operating system.
"""

TCP_NOTSENT_LOWAT: int
"""
Reference `socket.TCP_NOTSENT_LOWAT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_NOTSENT_LOWAT')` on other platforms.
"""

def sethostname(name: str, /) -> None:
  """
  Set the machine's hostname to *name*.  This will raise an
  """
  ...

IPV6_DSTOPTS: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_DSTOPTS')` before using it on a platform without full IPv6 support.
"""

IPV6_NEXTHOP: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_NEXTHOP')` before using it on a platform without full IPv6 support.
"""

IPV6_PATHMTU: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_PATHMTU')` before using it on a platform without full IPv6 support.
"""

IPV6_RECVDSTOPTS: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_RECVDSTOPTS')` before using it on a platform without full IPv6 support.
"""

IPV6_RECVHOPLIMIT: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_RECVHOPLIMIT')` before using it on a platform without full IPv6 support.
"""

IPV6_RECVHOPOPTS: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_RECVHOPOPTS')` before using it on a platform without full IPv6 support.
"""

IPV6_RECVPATHMTU: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_RECVPATHMTU')` before using it on a platform without full IPv6 support.
"""

IPV6_RECVPKTINFO: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_RECVPKTINFO')` before using it on a platform without full IPv6 support.
"""

IPV6_RTHDRDSTOPTS: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_RTHDRDSTOPTS')` before using it on a platform without full IPv6 support.
"""

SO_BINDTODEVICE: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_BINDTODEVICE)`. Availability depends on the operating system.
"""

BDADDR_ANY: str
"""
Declared as `BDADDR_ANY = '00:00:00:00:00:00'`. Use the symbolic name because values can differ between platforms or releases.
"""

BDADDR_LOCAL: str
"""
Declared as `BDADDR_LOCAL = '00:00:00:FF:FF:FF'`. Use the symbolic name because values can differ between platforms or releases.
"""

BTPROTO_RFCOMM: int
"""
Reference `socket.BTPROTO_RFCOMM` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BTPROTO_RFCOMM')` on other platforms.
"""

TCP_KEEPALIVE: int
"""
Reference `socket.TCP_KEEPALIVE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_KEEPALIVE')` on other platforms.
"""

TCP_CONNECTION_INFO: int
"""
Reference `socket.TCP_CONNECTION_INFO` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_CONNECTION_INFO')` on other platforms.
"""

ALG_OP_DECRYPT: int
"""
Reference `socket.ALG_OP_DECRYPT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'ALG_OP_DECRYPT')` on other platforms.
"""

ALG_OP_ENCRYPT: int
"""
Reference `socket.ALG_OP_ENCRYPT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'ALG_OP_ENCRYPT')` on other platforms.
"""

ALG_OP_SIGN: int
"""
Reference `socket.ALG_OP_SIGN` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'ALG_OP_SIGN')` on other platforms.
"""

ALG_OP_VERIFY: int
"""
Reference `socket.ALG_OP_VERIFY` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'ALG_OP_VERIFY')` on other platforms.
"""

ALG_SET_AEAD_ASSOCLEN: int
"""
Reference `socket.ALG_SET_AEAD_ASSOCLEN` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'ALG_SET_AEAD_ASSOCLEN')` on other platforms.
"""

ALG_SET_AEAD_AUTHSIZE: int
"""
Reference `socket.ALG_SET_AEAD_AUTHSIZE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'ALG_SET_AEAD_AUTHSIZE')` on other platforms.
"""

ALG_SET_IV: int
"""
Reference `socket.ALG_SET_IV` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'ALG_SET_IV')` on other platforms.
"""

ALG_SET_KEY: int
"""
Reference `socket.ALG_SET_KEY` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'ALG_SET_KEY')` on other platforms.
"""

ALG_SET_OP: int
"""
Reference `socket.ALG_SET_OP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'ALG_SET_OP')` on other platforms.
"""

ALG_SET_PUBKEY: int
"""
Reference `socket.ALG_SET_PUBKEY` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'ALG_SET_PUBKEY')` on other platforms.
"""

CAN_BCM: int
"""
CAN_BCM, in the CAN protocol family, is the broadcast manager (BCM) protocol. Broadcast manager constants, documented in the Linux documentation, are also defined in the socket module.
"""

CAN_BCM_CAN_FD_FRAME: int
"""
Reference `socket.CAN_BCM_CAN_FD_FRAME` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_BCM_CAN_FD_FRAME')` on other platforms.
"""

CAN_BCM_RX_ANNOUNCE_RESUME: int
"""
Reference `socket.CAN_BCM_RX_ANNOUNCE_RESUME` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_BCM_RX_ANNOUNCE_RESUME')` on other platforms.
"""

CAN_BCM_RX_CHANGED: int
"""
Reference `socket.CAN_BCM_RX_CHANGED` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_BCM_RX_CHANGED')` on other platforms.
"""

CAN_BCM_RX_CHECK_DLC: int
"""
Reference `socket.CAN_BCM_RX_CHECK_DLC` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_BCM_RX_CHECK_DLC')` on other platforms.
"""

CAN_BCM_RX_DELETE: int
"""
Reference `socket.CAN_BCM_RX_DELETE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_BCM_RX_DELETE')` on other platforms.
"""

CAN_BCM_RX_FILTER_ID: int
"""
Reference `socket.CAN_BCM_RX_FILTER_ID` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_BCM_RX_FILTER_ID')` on other platforms.
"""

CAN_BCM_RX_NO_AUTOTIMER: int
"""
Reference `socket.CAN_BCM_RX_NO_AUTOTIMER` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_BCM_RX_NO_AUTOTIMER')` on other platforms.
"""

CAN_BCM_RX_READ: int
"""
Reference `socket.CAN_BCM_RX_READ` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_BCM_RX_READ')` on other platforms.
"""

CAN_BCM_RX_RTR_FRAME: int
"""
Reference `socket.CAN_BCM_RX_RTR_FRAME` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_BCM_RX_RTR_FRAME')` on other platforms.
"""

CAN_BCM_RX_SETUP: int
"""
Reference `socket.CAN_BCM_RX_SETUP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_BCM_RX_SETUP')` on other platforms.
"""

CAN_BCM_RX_STATUS: int
"""
Reference `socket.CAN_BCM_RX_STATUS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_BCM_RX_STATUS')` on other platforms.
"""

CAN_BCM_RX_TIMEOUT: int
"""
Reference `socket.CAN_BCM_RX_TIMEOUT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_BCM_RX_TIMEOUT')` on other platforms.
"""

CAN_BCM_SETTIMER: int
"""
Reference `socket.CAN_BCM_SETTIMER` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_BCM_SETTIMER')` on other platforms.
"""

CAN_BCM_STARTTIMER: int
"""
Reference `socket.CAN_BCM_STARTTIMER` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_BCM_STARTTIMER')` on other platforms.
"""

CAN_BCM_TX_ANNOUNCE: int
"""
Reference `socket.CAN_BCM_TX_ANNOUNCE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_BCM_TX_ANNOUNCE')` on other platforms.
"""

CAN_BCM_TX_COUNTEVT: int
"""
Reference `socket.CAN_BCM_TX_COUNTEVT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_BCM_TX_COUNTEVT')` on other platforms.
"""

CAN_BCM_TX_CP_CAN_ID: int
"""
Reference `socket.CAN_BCM_TX_CP_CAN_ID` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_BCM_TX_CP_CAN_ID')` on other platforms.
"""

CAN_BCM_TX_DELETE: int
"""
Reference `socket.CAN_BCM_TX_DELETE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_BCM_TX_DELETE')` on other platforms.
"""

CAN_BCM_TX_EXPIRED: int
"""
Reference `socket.CAN_BCM_TX_EXPIRED` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_BCM_TX_EXPIRED')` on other platforms.
"""

CAN_BCM_TX_READ: int
"""
Reference `socket.CAN_BCM_TX_READ` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_BCM_TX_READ')` on other platforms.
"""

CAN_BCM_TX_RESET_MULTI_IDX: int
"""
Reference `socket.CAN_BCM_TX_RESET_MULTI_IDX` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_BCM_TX_RESET_MULTI_IDX')` on other platforms.
"""

CAN_BCM_TX_SEND: int
"""
Reference `socket.CAN_BCM_TX_SEND` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_BCM_TX_SEND')` on other platforms.
"""

CAN_BCM_TX_SETUP: int
"""
Reference `socket.CAN_BCM_TX_SETUP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_BCM_TX_SETUP')` on other platforms.
"""

CAN_BCM_TX_STATUS: int
"""
Reference `socket.CAN_BCM_TX_STATUS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_BCM_TX_STATUS')` on other platforms.
"""

CAN_EFF_FLAG: int
"""
Reference `socket.CAN_EFF_FLAG` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_EFF_FLAG')` on other platforms.
"""

CAN_EFF_MASK: int
"""
Reference `socket.CAN_EFF_MASK` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_EFF_MASK')` on other platforms.
"""

CAN_ERR_FLAG: int
"""
Reference `socket.CAN_ERR_FLAG` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ERR_FLAG')` on other platforms.
"""

CAN_ERR_MASK: int
"""
Reference `socket.CAN_ERR_MASK` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ERR_MASK')` on other platforms.
"""

CAN_ISOTP: int
"""
CAN_ISOTP, in the CAN protocol family, is the ISO-TP (ISO 15765-2) protocol. ISO-TP constants, documented in the Linux documentation.
"""

CAN_RAW: int
"""
Reference `socket.CAN_RAW` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_RAW')` on other platforms.
"""

CAN_RAW_FD_FRAMES: int
"""
Enables CAN FD support in a CAN_RAW socket. This is disabled by default. This allows your application to send both CAN and CAN FD frames; however, you must accept both CAN and CAN FD frames when reading from the socket.
"""

CAN_RAW_FILTER: int
"""
Reference `socket.CAN_RAW_FILTER` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_RAW_FILTER')` on other platforms.
"""

CAN_RAW_LOOPBACK: int
"""
Reference `socket.CAN_RAW_LOOPBACK` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_RAW_LOOPBACK')` on other platforms.
"""

CAN_RAW_RECV_OWN_MSGS: int
"""
Reference `socket.CAN_RAW_RECV_OWN_MSGS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_RAW_RECV_OWN_MSGS')` on other platforms.
"""

CAN_RTR_FLAG: int
"""
Reference `socket.CAN_RTR_FLAG` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_RTR_FLAG')` on other platforms.
"""

CAN_SFF_MASK: int
"""
Reference `socket.CAN_SFF_MASK` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_SFF_MASK')` on other platforms.
"""

IOCTL_VM_SOCKETS_GET_LOCAL_CID: Any
"""
Declared as `IOCTL_VM_SOCKETS_GET_LOCAL_CID = 0x7B9`. Use the symbolic name because values can differ between platforms or releases.
"""

NETLINK_CRYPTO: int
"""
Reference `socket.NETLINK_CRYPTO` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'NETLINK_CRYPTO')` on other platforms.
"""

NETLINK_DNRTMSG: int
"""
Reference `socket.NETLINK_DNRTMSG` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'NETLINK_DNRTMSG')` on other platforms.
"""

NETLINK_FIREWALL: int
"""
Reference `socket.NETLINK_FIREWALL` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'NETLINK_FIREWALL')` on other platforms.
"""

NETLINK_IP6_FW: int
"""
Reference `socket.NETLINK_IP6_FW` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'NETLINK_IP6_FW')` on other platforms.
"""

NETLINK_NFLOG: int
"""
Reference `socket.NETLINK_NFLOG` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'NETLINK_NFLOG')` on other platforms.
"""

NETLINK_ROUTE: int
"""
Reference `socket.NETLINK_ROUTE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'NETLINK_ROUTE')` on other platforms.
"""

NETLINK_USERSOCK: int
"""
Reference `socket.NETLINK_USERSOCK` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'NETLINK_USERSOCK')` on other platforms.
"""

NETLINK_XFRM: int
"""
Reference `socket.NETLINK_XFRM` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'NETLINK_XFRM')` on other platforms.
"""

PACKET_BROADCAST: int
"""
Reference `socket.PACKET_BROADCAST` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'PACKET_BROADCAST')` on other platforms.
"""

PACKET_FASTROUTE: int
"""
Reference `socket.PACKET_FASTROUTE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'PACKET_FASTROUTE')` on other platforms.
"""

PACKET_HOST: int
"""
Reference `socket.PACKET_HOST` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'PACKET_HOST')` on other platforms.
"""

PACKET_LOOPBACK: int
"""
Reference `socket.PACKET_LOOPBACK` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'PACKET_LOOPBACK')` on other platforms.
"""

PACKET_MULTICAST: int
"""
Reference `socket.PACKET_MULTICAST` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'PACKET_MULTICAST')` on other platforms.
"""

PACKET_OTHERHOST: int
"""
Reference `socket.PACKET_OTHERHOST` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'PACKET_OTHERHOST')` on other platforms.
"""

PACKET_OUTGOING: int
"""
Reference `socket.PACKET_OUTGOING` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'PACKET_OUTGOING')` on other platforms.
"""

PF_CAN: int
"""
Reference `socket.PF_CAN` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'PF_CAN')` on other platforms.
"""

PF_PACKET: int
"""
Reference `socket.PF_PACKET` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'PF_PACKET')` on other platforms.
"""

PF_RDS: int
"""
Reference `socket.PF_RDS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'PF_RDS')` on other platforms.
"""

RDS_CANCEL_SENT_TO: int
"""
Reference `socket.RDS_CANCEL_SENT_TO` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'RDS_CANCEL_SENT_TO')` on other platforms.
"""

RDS_CMSG_RDMA_ARGS: int
"""
Reference `socket.RDS_CMSG_RDMA_ARGS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'RDS_CMSG_RDMA_ARGS')` on other platforms.
"""

RDS_CMSG_RDMA_DEST: int
"""
Reference `socket.RDS_CMSG_RDMA_DEST` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'RDS_CMSG_RDMA_DEST')` on other platforms.
"""

RDS_CMSG_RDMA_MAP: int
"""
Reference `socket.RDS_CMSG_RDMA_MAP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'RDS_CMSG_RDMA_MAP')` on other platforms.
"""

RDS_CMSG_RDMA_STATUS: int
"""
Reference `socket.RDS_CMSG_RDMA_STATUS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'RDS_CMSG_RDMA_STATUS')` on other platforms.
"""

RDS_CONG_MONITOR: int
"""
Reference `socket.RDS_CONG_MONITOR` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'RDS_CONG_MONITOR')` on other platforms.
"""

RDS_FREE_MR: int
"""
Reference `socket.RDS_FREE_MR` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'RDS_FREE_MR')` on other platforms.
"""

RDS_GET_MR: int
"""
Reference `socket.RDS_GET_MR` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'RDS_GET_MR')` on other platforms.
"""

RDS_GET_MR_FOR_DEST: int
"""
Reference `socket.RDS_GET_MR_FOR_DEST` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'RDS_GET_MR_FOR_DEST')` on other platforms.
"""

RDS_RDMA_DONTWAIT: int
"""
Reference `socket.RDS_RDMA_DONTWAIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'RDS_RDMA_DONTWAIT')` on other platforms.
"""

RDS_RDMA_FENCE: int
"""
Reference `socket.RDS_RDMA_FENCE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'RDS_RDMA_FENCE')` on other platforms.
"""

RDS_RDMA_INVALIDATE: int
"""
Reference `socket.RDS_RDMA_INVALIDATE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'RDS_RDMA_INVALIDATE')` on other platforms.
"""

RDS_RDMA_NOTIFY_ME: int
"""
Reference `socket.RDS_RDMA_NOTIFY_ME` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'RDS_RDMA_NOTIFY_ME')` on other platforms.
"""

RDS_RDMA_READWRITE: int
"""
Reference `socket.RDS_RDMA_READWRITE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'RDS_RDMA_READWRITE')` on other platforms.
"""

RDS_RDMA_SILENT: int
"""
Reference `socket.RDS_RDMA_SILENT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'RDS_RDMA_SILENT')` on other platforms.
"""

RDS_RDMA_USE_ONCE: int
"""
Reference `socket.RDS_RDMA_USE_ONCE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'RDS_RDMA_USE_ONCE')` on other platforms.
"""

RDS_RECVERR: int
"""
Reference `socket.RDS_RECVERR` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'RDS_RECVERR')` on other platforms.
"""

SO_VM_SOCKETS_BUFFER_MAX_SIZE: int
"""
Declared as `SO_VM_SOCKETS_BUFFER_MAX_SIZE = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

SO_VM_SOCKETS_BUFFER_MIN_SIZE: int
"""
Declared as `SO_VM_SOCKETS_BUFFER_MIN_SIZE = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

SO_VM_SOCKETS_BUFFER_SIZE: int
"""
Declared as `SO_VM_SOCKETS_BUFFER_SIZE = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

SOL_ALG: int
"""
Reference `socket.SOL_ALG` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SOL_ALG')` on other platforms.
"""

SOL_CAN_BASE: int
"""
Reference `socket.SOL_CAN_BASE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SOL_CAN_BASE')` on other platforms.
"""

SOL_CAN_RAW: int
"""
Reference `socket.SOL_CAN_RAW` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SOL_CAN_RAW')` on other platforms.
"""

SOL_RDS: int
"""
Reference `socket.SOL_RDS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SOL_RDS')` on other platforms.
"""

SOL_TIPC: int
"""
Reference `socket.SOL_TIPC` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SOL_TIPC')` on other platforms.
"""

TIPC_ADDR_ID: int
"""
Reference `socket.TIPC_ADDR_ID` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TIPC_ADDR_ID')` on other platforms.
"""

TIPC_ADDR_NAME: int
"""
Reference `socket.TIPC_ADDR_NAME` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TIPC_ADDR_NAME')` on other platforms.
"""

TIPC_ADDR_NAMESEQ: int
"""
Reference `socket.TIPC_ADDR_NAMESEQ` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TIPC_ADDR_NAMESEQ')` on other platforms.
"""

TIPC_CFG_SRV: int
"""
Reference `socket.TIPC_CFG_SRV` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TIPC_CFG_SRV')` on other platforms.
"""

TIPC_CLUSTER_SCOPE: int
"""
Reference `socket.TIPC_CLUSTER_SCOPE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TIPC_CLUSTER_SCOPE')` on other platforms.
"""

TIPC_CONN_TIMEOUT: int
"""
Reference `socket.TIPC_CONN_TIMEOUT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TIPC_CONN_TIMEOUT')` on other platforms.
"""

TIPC_CRITICAL_IMPORTANCE: int
"""
Reference `socket.TIPC_CRITICAL_IMPORTANCE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TIPC_CRITICAL_IMPORTANCE')` on other platforms.
"""

TIPC_DEST_DROPPABLE: int
"""
Reference `socket.TIPC_DEST_DROPPABLE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TIPC_DEST_DROPPABLE')` on other platforms.
"""

TIPC_HIGH_IMPORTANCE: int
"""
Reference `socket.TIPC_HIGH_IMPORTANCE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TIPC_HIGH_IMPORTANCE')` on other platforms.
"""

TIPC_IMPORTANCE: int
"""
Reference `socket.TIPC_IMPORTANCE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TIPC_IMPORTANCE')` on other platforms.
"""

TIPC_LOW_IMPORTANCE: int
"""
Reference `socket.TIPC_LOW_IMPORTANCE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TIPC_LOW_IMPORTANCE')` on other platforms.
"""

TIPC_MEDIUM_IMPORTANCE: int
"""
Reference `socket.TIPC_MEDIUM_IMPORTANCE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TIPC_MEDIUM_IMPORTANCE')` on other platforms.
"""

TIPC_NODE_SCOPE: int
"""
Reference `socket.TIPC_NODE_SCOPE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TIPC_NODE_SCOPE')` on other platforms.
"""

TIPC_PUBLISHED: int
"""
Reference `socket.TIPC_PUBLISHED` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TIPC_PUBLISHED')` on other platforms.
"""

TIPC_SRC_DROPPABLE: int
"""
Reference `socket.TIPC_SRC_DROPPABLE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TIPC_SRC_DROPPABLE')` on other platforms.
"""

TIPC_SUB_CANCEL: int
"""
Reference `socket.TIPC_SUB_CANCEL` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TIPC_SUB_CANCEL')` on other platforms.
"""

TIPC_SUB_PORTS: int
"""
Reference `socket.TIPC_SUB_PORTS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TIPC_SUB_PORTS')` on other platforms.
"""

TIPC_SUB_SERVICE: int
"""
Reference `socket.TIPC_SUB_SERVICE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TIPC_SUB_SERVICE')` on other platforms.
"""

TIPC_SUBSCR_TIMEOUT: int
"""
Reference `socket.TIPC_SUBSCR_TIMEOUT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TIPC_SUBSCR_TIMEOUT')` on other platforms.
"""

TIPC_TOP_SRV: int
"""
Reference `socket.TIPC_TOP_SRV` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TIPC_TOP_SRV')` on other platforms.
"""

TIPC_WAIT_FOREVER: int
"""
Reference `socket.TIPC_WAIT_FOREVER` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TIPC_WAIT_FOREVER')` on other platforms.
"""

TIPC_WITHDRAWN: int
"""
Reference `socket.TIPC_WITHDRAWN` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TIPC_WITHDRAWN')` on other platforms.
"""

TIPC_ZONE_SCOPE: int
"""
Reference `socket.TIPC_ZONE_SCOPE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TIPC_ZONE_SCOPE')` on other platforms.
"""

VM_SOCKETS_INVALID_VERSION: Any
"""
Declared as `VM_SOCKETS_INVALID_VERSION = 0xFFFFFFFF`. Use the symbolic name because values can differ between platforms or releases.
"""

VMADDR_CID_ANY: Any
"""
Declared as `VMADDR_CID_ANY = 0xFFFFFFFF`. Use the symbolic name because values can differ between platforms or releases.
"""

VMADDR_CID_HOST: int
"""
Declared as `VMADDR_CID_HOST = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

VMADDR_PORT_ANY: Any
"""
Declared as `VMADDR_PORT_ANY = 0xFFFFFFFF`. Use the symbolic name because values can differ between platforms or releases.
"""

CAN_RAW_ERR_FILTER: int
"""
Reference `socket.CAN_RAW_ERR_FILTER` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_RAW_ERR_FILTER')` on other platforms.
"""

CAN_RAW_ERR_FILTER: int
"""
Reference `socket.CAN_RAW_ERR_FILTER` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_RAW_ERR_FILTER')` on other platforms.
"""

CAN_ISOTP_CHK_PAD_DATA: int
"""
Reference `socket.CAN_ISOTP_CHK_PAD_DATA` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_CHK_PAD_DATA')` on other platforms.
"""

CAN_ISOTP_CHK_PAD_LEN: int
"""
Reference `socket.CAN_ISOTP_CHK_PAD_LEN` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_CHK_PAD_LEN')` on other platforms.
"""

CAN_ISOTP_DEFAULT_EXT_ADDRESS: int
"""
Reference `socket.CAN_ISOTP_DEFAULT_EXT_ADDRESS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_DEFAULT_EXT_ADDRESS')` on other platforms.
"""

CAN_ISOTP_DEFAULT_FLAGS: int
"""
Reference `socket.CAN_ISOTP_DEFAULT_FLAGS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_DEFAULT_FLAGS')` on other platforms.
"""

CAN_ISOTP_DEFAULT_FRAME_TXTIME: int
"""
Reference `socket.CAN_ISOTP_DEFAULT_FRAME_TXTIME` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_DEFAULT_FRAME_TXTIME')` on other platforms.
"""

CAN_ISOTP_DEFAULT_LL_MTU: int
"""
Reference `socket.CAN_ISOTP_DEFAULT_LL_MTU` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_DEFAULT_LL_MTU')` on other platforms.
"""

CAN_ISOTP_DEFAULT_LL_TX_DL: int
"""
Reference `socket.CAN_ISOTP_DEFAULT_LL_TX_DL` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_DEFAULT_LL_TX_DL')` on other platforms.
"""

CAN_ISOTP_DEFAULT_LL_TX_FLAGS: int
"""
Reference `socket.CAN_ISOTP_DEFAULT_LL_TX_FLAGS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_DEFAULT_LL_TX_FLAGS')` on other platforms.
"""

CAN_ISOTP_DEFAULT_PAD_CONTENT: int
"""
Reference `socket.CAN_ISOTP_DEFAULT_PAD_CONTENT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_DEFAULT_PAD_CONTENT')` on other platforms.
"""

CAN_ISOTP_DEFAULT_RECV_BS: int
"""
Reference `socket.CAN_ISOTP_DEFAULT_RECV_BS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_DEFAULT_RECV_BS')` on other platforms.
"""

CAN_ISOTP_DEFAULT_RECV_STMIN: int
"""
Reference `socket.CAN_ISOTP_DEFAULT_RECV_STMIN` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_DEFAULT_RECV_STMIN')` on other platforms.
"""

CAN_ISOTP_DEFAULT_RECV_WFTMAX: int
"""
Reference `socket.CAN_ISOTP_DEFAULT_RECV_WFTMAX` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_DEFAULT_RECV_WFTMAX')` on other platforms.
"""

CAN_ISOTP_EXTEND_ADDR: int
"""
Reference `socket.CAN_ISOTP_EXTEND_ADDR` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_EXTEND_ADDR')` on other platforms.
"""

CAN_ISOTP_FORCE_RXSTMIN: int
"""
Reference `socket.CAN_ISOTP_FORCE_RXSTMIN` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_FORCE_RXSTMIN')` on other platforms.
"""

CAN_ISOTP_FORCE_TXSTMIN: int
"""
Reference `socket.CAN_ISOTP_FORCE_TXSTMIN` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_FORCE_TXSTMIN')` on other platforms.
"""

CAN_ISOTP_HALF_DUPLEX: int
"""
Reference `socket.CAN_ISOTP_HALF_DUPLEX` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_HALF_DUPLEX')` on other platforms.
"""

CAN_ISOTP_LISTEN_MODE: int
"""
Reference `socket.CAN_ISOTP_LISTEN_MODE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_LISTEN_MODE')` on other platforms.
"""

CAN_ISOTP_LL_OPTS: int
"""
Reference `socket.CAN_ISOTP_LL_OPTS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_LL_OPTS')` on other platforms.
"""

CAN_ISOTP_OPTS: int
"""
Reference `socket.CAN_ISOTP_OPTS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_OPTS')` on other platforms.
"""

CAN_ISOTP_RECV_FC: int
"""
Reference `socket.CAN_ISOTP_RECV_FC` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_RECV_FC')` on other platforms.
"""

CAN_ISOTP_RX_EXT_ADDR: int
"""
Reference `socket.CAN_ISOTP_RX_EXT_ADDR` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_RX_EXT_ADDR')` on other platforms.
"""

CAN_ISOTP_RX_PADDING: int
"""
Reference `socket.CAN_ISOTP_RX_PADDING` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_RX_PADDING')` on other platforms.
"""

CAN_ISOTP_RX_STMIN: int
"""
Reference `socket.CAN_ISOTP_RX_STMIN` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_RX_STMIN')` on other platforms.
"""

CAN_ISOTP_SF_BROADCAST: int
"""
Reference `socket.CAN_ISOTP_SF_BROADCAST` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_SF_BROADCAST')` on other platforms.
"""

CAN_ISOTP_TX_PADDING: int
"""
Reference `socket.CAN_ISOTP_TX_PADDING` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_TX_PADDING')` on other platforms.
"""

CAN_ISOTP_TX_STMIN: int
"""
Reference `socket.CAN_ISOTP_TX_STMIN` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_TX_STMIN')` on other platforms.
"""

CAN_ISOTP_WAIT_TX_DONE: int
"""
Reference `socket.CAN_ISOTP_WAIT_TX_DONE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'CAN_ISOTP_WAIT_TX_DONE')` on other platforms.
"""

SOL_CAN_ISOTP: int
"""
Reference `socket.SOL_CAN_ISOTP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SOL_CAN_ISOTP')` on other platforms.
"""

CAN_J1939: int
"""
CAN_J1939, in the CAN protocol family, is the SAE J1939 protocol. J1939 constants, documented in the Linux documentation.
"""

CAN_RAW_JOIN_FILTERS: int
"""
Joins the applied CAN filters such that only CAN frames that match all given CAN filters are passed to user space.
"""

IPPROTO_UDPLITE: int
"""
Reference `socket.IPPROTO_UDPLITE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_UDPLITE')` on other platforms.
"""

J1939_EE_INFO_NONE: int
"""
Reference `socket.J1939_EE_INFO_NONE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'J1939_EE_INFO_NONE')` on other platforms.
"""

J1939_EE_INFO_TX_ABORT: int
"""
Reference `socket.J1939_EE_INFO_TX_ABORT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'J1939_EE_INFO_TX_ABORT')` on other platforms.
"""

J1939_FILTER_MAX: int
"""
Reference `socket.J1939_FILTER_MAX` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'J1939_FILTER_MAX')` on other platforms.
"""

J1939_IDLE_ADDR: int
"""
Reference `socket.J1939_IDLE_ADDR` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'J1939_IDLE_ADDR')` on other platforms.
"""

J1939_MAX_UNICAST_ADDR: int
"""
Reference `socket.J1939_MAX_UNICAST_ADDR` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'J1939_MAX_UNICAST_ADDR')` on other platforms.
"""

J1939_NLA_BYTES_ACKED: int
"""
Reference `socket.J1939_NLA_BYTES_ACKED` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'J1939_NLA_BYTES_ACKED')` on other platforms.
"""

J1939_NLA_PAD: int
"""
Reference `socket.J1939_NLA_PAD` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'J1939_NLA_PAD')` on other platforms.
"""

J1939_NO_ADDR: int
"""
Reference `socket.J1939_NO_ADDR` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'J1939_NO_ADDR')` on other platforms.
"""

J1939_NO_NAME: int
"""
Reference `socket.J1939_NO_NAME` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'J1939_NO_NAME')` on other platforms.
"""

J1939_NO_PGN: int
"""
Reference `socket.J1939_NO_PGN` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'J1939_NO_PGN')` on other platforms.
"""

J1939_PGN_ADDRESS_CLAIMED: int
"""
Reference `socket.J1939_PGN_ADDRESS_CLAIMED` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'J1939_PGN_ADDRESS_CLAIMED')` on other platforms.
"""

J1939_PGN_ADDRESS_COMMANDED: int
"""
Reference `socket.J1939_PGN_ADDRESS_COMMANDED` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'J1939_PGN_ADDRESS_COMMANDED')` on other platforms.
"""

J1939_PGN_MAX: int
"""
Reference `socket.J1939_PGN_MAX` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'J1939_PGN_MAX')` on other platforms.
"""

J1939_PGN_PDU1_MAX: int
"""
Reference `socket.J1939_PGN_PDU1_MAX` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'J1939_PGN_PDU1_MAX')` on other platforms.
"""

J1939_PGN_REQUEST: int
"""
Reference `socket.J1939_PGN_REQUEST` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'J1939_PGN_REQUEST')` on other platforms.
"""

SCM_J1939_DEST_ADDR: int
"""
Reference `socket.SCM_J1939_DEST_ADDR` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SCM_J1939_DEST_ADDR')` on other platforms.
"""

SCM_J1939_DEST_NAME: int
"""
Reference `socket.SCM_J1939_DEST_NAME` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SCM_J1939_DEST_NAME')` on other platforms.
"""

SCM_J1939_ERRQUEUE: int
"""
Reference `socket.SCM_J1939_ERRQUEUE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SCM_J1939_ERRQUEUE')` on other platforms.
"""

SCM_J1939_PRIO: int
"""
Reference `socket.SCM_J1939_PRIO` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SCM_J1939_PRIO')` on other platforms.
"""

SO_J1939_ERRQUEUE: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_J1939_ERRQUEUE)`. Availability depends on the operating system.
"""

SO_J1939_FILTER: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_J1939_FILTER)`. Availability depends on the operating system.
"""

SO_J1939_PROMISC: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_J1939_PROMISC)`. Availability depends on the operating system.
"""

SO_J1939_SEND_PRIO: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_J1939_SEND_PRIO)`. Availability depends on the operating system.
"""

UDPLITE_RECV_CSCOV: int
"""
Reference `socket.UDPLITE_RECV_CSCOV` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'UDPLITE_RECV_CSCOV')` on other platforms.
"""

UDPLITE_SEND_CSCOV: int
"""
Reference `socket.UDPLITE_SEND_CSCOV` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'UDPLITE_SEND_CSCOV')` on other platforms.
"""

IPPROTO_MPTCP: int
"""
Reference `socket.IPPROTO_MPTCP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_MPTCP')` on other platforms.
"""

SO_INCOMING_CPU: int
"""
Constant to optimize CPU locality, to be used in conjunction with
"""

TCP_CC_INFO: int
"""
Reference `socket.TCP_CC_INFO` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_CC_INFO')` on other platforms.
"""

TCP_FASTOPEN_CONNECT: int
"""
Reference `socket.TCP_FASTOPEN_CONNECT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_FASTOPEN_CONNECT')` on other platforms.
"""

TCP_FASTOPEN_KEY: int
"""
Reference `socket.TCP_FASTOPEN_KEY` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_FASTOPEN_KEY')` on other platforms.
"""

TCP_FASTOPEN_NO_COOKIE: int
"""
Reference `socket.TCP_FASTOPEN_NO_COOKIE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_FASTOPEN_NO_COOKIE')` on other platforms.
"""

TCP_INQ: int
"""
Reference `socket.TCP_INQ` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_INQ')` on other platforms.
"""

TCP_MD5SIG: int
"""
Reference `socket.TCP_MD5SIG` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_MD5SIG')` on other platforms.
"""

TCP_MD5SIG_EXT: int
"""
Reference `socket.TCP_MD5SIG_EXT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_MD5SIG_EXT')` on other platforms.
"""

TCP_QUEUE_SEQ: int
"""
Reference `socket.TCP_QUEUE_SEQ` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_QUEUE_SEQ')` on other platforms.
"""

TCP_REPAIR: int
"""
Reference `socket.TCP_REPAIR` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_REPAIR')` on other platforms.
"""

TCP_REPAIR_OPTIONS: int
"""
Reference `socket.TCP_REPAIR_OPTIONS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_REPAIR_OPTIONS')` on other platforms.
"""

TCP_REPAIR_QUEUE: int
"""
Reference `socket.TCP_REPAIR_QUEUE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_REPAIR_QUEUE')` on other platforms.
"""

TCP_REPAIR_WINDOW: int
"""
Reference `socket.TCP_REPAIR_WINDOW` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_REPAIR_WINDOW')` on other platforms.
"""

TCP_SAVE_SYN: int
"""
Reference `socket.TCP_SAVE_SYN` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_SAVE_SYN')` on other platforms.
"""

TCP_SAVED_SYN: int
"""
Reference `socket.TCP_SAVED_SYN` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_SAVED_SYN')` on other platforms.
"""

TCP_THIN_DUPACK: int
"""
Reference `socket.TCP_THIN_DUPACK` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_THIN_DUPACK')` on other platforms.
"""

TCP_THIN_LINEAR_TIMEOUTS: int
"""
Reference `socket.TCP_THIN_LINEAR_TIMEOUTS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_THIN_LINEAR_TIMEOUTS')` on other platforms.
"""

TCP_TIMESTAMP: int
"""
Reference `socket.TCP_TIMESTAMP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_TIMESTAMP')` on other platforms.
"""

TCP_TX_DELAY: int
"""
Reference `socket.TCP_TX_DELAY` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_TX_DELAY')` on other platforms.
"""

TCP_ULP: int
"""
Reference `socket.TCP_ULP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_ULP')` on other platforms.
"""

TCP_ZEROCOPY_RECEIVE: int
"""
Reference `socket.TCP_ZEROCOPY_RECEIVE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'TCP_ZEROCOPY_RECEIVE')` on other platforms.
"""

NI_IDN: int
"""
Reference `socket.NI_IDN` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'NI_IDN')` on other platforms.
"""

SO_BINDTOIFINDEX: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_BINDTOIFINDEX)`. Availability depends on the operating system.
"""

IP_ADD_SOURCE_MEMBERSHIP: int
"""
Reference `socket.IP_ADD_SOURCE_MEMBERSHIP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_ADD_SOURCE_MEMBERSHIP')` on other platforms.
"""

IP_BLOCK_SOURCE: int
"""
Reference `socket.IP_BLOCK_SOURCE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_BLOCK_SOURCE')` on other platforms.
"""

IP_DROP_SOURCE_MEMBERSHIP: int
"""
Reference `socket.IP_DROP_SOURCE_MEMBERSHIP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_DROP_SOURCE_MEMBERSHIP')` on other platforms.
"""

IP_PKTINFO: int
"""
Reference `socket.IP_PKTINFO` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_PKTINFO')` on other platforms.
"""

IP_UNBLOCK_SOURCE: int
"""
Reference `socket.IP_UNBLOCK_SOURCE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_UNBLOCK_SOURCE')` on other platforms.
"""

HV_GUID_BROADCAST: str
"""
Declared as `HV_GUID_BROADCAST = 'FFFFFFFF-FFFF-FFFF-FFFF-FFFFFFFFFFFF'`. Use the symbolic name because values can differ between platforms or releases.
"""

HV_GUID_CHILDREN: str
"""
Declared as `HV_GUID_CHILDREN = '90DB8B89-0D35-4F79-8CE9-49EA0AC8B7CD'`. Use the symbolic name because values can differ between platforms or releases.
"""

HV_GUID_LOOPBACK: str
"""
Declared as `HV_GUID_LOOPBACK = 'E0E16197-DD56-4A10-9195-5EE7A155A838'`. Use the symbolic name because values can differ between platforms or releases.
"""

HV_GUID_PARENT: str
"""
Declared as `HV_GUID_PARENT = 'A42E7CDA-D03F-480C-9CC2-A4DE20ABB878'`. Use the symbolic name because values can differ between platforms or releases.
"""

HV_GUID_WILDCARD: str
"""
Declared as `HV_GUID_WILDCARD = '00000000-0000-0000-0000-000000000000'`. Use the symbolic name because values can differ between platforms or releases.
"""

HV_GUID_ZERO: str
"""
Declared as `HV_GUID_ZERO = '00000000-0000-0000-0000-000000000000'`. Use the symbolic name because values can differ between platforms or releases.
"""

HV_PROTOCOL_RAW: int
"""
Reference `socket.HV_PROTOCOL_RAW` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'HV_PROTOCOL_RAW')` on other platforms.
"""

HVSOCKET_ADDRESS_FLAG_PASSTHRU: int
"""
Reference `socket.HVSOCKET_ADDRESS_FLAG_PASSTHRU` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'HVSOCKET_ADDRESS_FLAG_PASSTHRU')` on other platforms.
"""

HVSOCKET_CONNECT_TIMEOUT: int
"""
Reference `socket.HVSOCKET_CONNECT_TIMEOUT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'HVSOCKET_CONNECT_TIMEOUT')` on other platforms.
"""

HVSOCKET_CONNECT_TIMEOUT_MAX: int
"""
Reference `socket.HVSOCKET_CONNECT_TIMEOUT_MAX` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'HVSOCKET_CONNECT_TIMEOUT_MAX')` on other platforms.
"""

HVSOCKET_CONNECTED_SUSPEND: int
"""
Reference `socket.HVSOCKET_CONNECTED_SUSPEND` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'HVSOCKET_CONNECTED_SUSPEND')` on other platforms.
"""

ETHERTYPE_ARP: int
"""
IEEE 802.3 protocol number . constants.
"""

ETHERTYPE_IP: int
"""
Reference `socket.ETHERTYPE_IP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'ETHERTYPE_IP')` on other platforms.
"""

ETHERTYPE_IPV6: int
"""
Reference `socket.ETHERTYPE_IPV6` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'ETHERTYPE_IPV6')` on other platforms.
"""

ETHERTYPE_VLAN: int
"""
Reference `socket.ETHERTYPE_VLAN` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'ETHERTYPE_VLAN')` on other platforms.
"""

ETH_P_ALL: int
"""
Reference `socket.ETH_P_ALL` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'ETH_P_ALL')` on other platforms.
"""

PF_DIVERT: int
"""
Reference `socket.PF_DIVERT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'PF_DIVERT')` on other platforms.
"""

BTPROTO_HCI: int
"""
Reference `socket.BTPROTO_HCI` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BTPROTO_HCI')` on other platforms.
"""

BTPROTO_L2CAP: int
"""
Reference `socket.BTPROTO_L2CAP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BTPROTO_L2CAP')` on other platforms.
"""

BTPROTO_SCO: int
"""
Reference `socket.BTPROTO_SCO` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BTPROTO_SCO')` on other platforms.
"""

HCI_DATA_DIR: int
"""
Reference `socket.HCI_DATA_DIR` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'HCI_DATA_DIR')` on other platforms.
"""

HCI_FILTER: int
"""
Option names for use with `BTPROTO_HCI`. Availability and format of the option values depend on platform.
"""

HCI_TIME_STAMP: int
"""
Reference `socket.HCI_TIME_STAMP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'HCI_TIME_STAMP')` on other platforms.
"""

LOCAL_CREDS: int
"""
Reference `socket.LOCAL_CREDS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'LOCAL_CREDS')` on other platforms.
"""

LOCAL_CREDS_PERSISTENT: int
"""
Reference `socket.LOCAL_CREDS_PERSISTENT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'LOCAL_CREDS_PERSISTENT')` on other platforms.
"""

SCM_CREDS2: int
"""
LOCAL_CREDS and LOCAL_CREDS_PERSISTENT can be used with SOCK_DGRAM, SOCK_STREAM sockets, equivalent to Linux/DragonFlyBSD SO_PASSCRED, while LOCAL_CREDS sends the credentials at first read, LOCAL_CREDS_PERSISTENT sends for each read, SCM_CREDS2 must be then used for the latter for the message type.
"""

EAI_BADHINTS: int
"""
Reference `socket.EAI_BADHINTS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'EAI_BADHINTS')` on other platforms.
"""

EAI_MAX: int
"""
Reference `socket.EAI_MAX` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'EAI_MAX')` on other platforms.
"""

EAI_PROTOCOL: int
"""
Reference `socket.EAI_PROTOCOL` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'EAI_PROTOCOL')` on other platforms.
"""

IPPROTO_EON: int
"""
Reference `socket.IPPROTO_EON` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_EON')` on other platforms.
"""

IPPROTO_HELLO: int
"""
Reference `socket.IPPROTO_HELLO` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_HELLO')` on other platforms.
"""

IPPROTO_IPCOMP: int
"""
Reference `socket.IPPROTO_IPCOMP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_IPCOMP')` on other platforms.
"""

IPPROTO_XTP: int
"""
Reference `socket.IPPROTO_XTP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_XTP')` on other platforms.
"""

IPV6_USE_MIN_MTU: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_USE_MIN_MTU')` before using it on a platform without full IPv6 support.
"""

LOCAL_PEERCRED: int
"""
Reference `socket.LOCAL_PEERCRED` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'LOCAL_PEERCRED')` on other platforms.
"""

SCM_CREDS: int
"""
Reference `socket.SCM_CREDS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SCM_CREDS')` on other platforms.
"""

IPPROTO_BIP: int
"""
Reference `socket.IPPROTO_BIP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_BIP')` on other platforms.
"""

IPPROTO_MOBILE: int
"""
Reference `socket.IPPROTO_MOBILE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_MOBILE')` on other platforms.
"""

IPPROTO_VRRP: int
"""
Reference `socket.IPPROTO_VRRP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_VRRP')` on other platforms.
"""

MSG_BTAG: int
"""
Reference `socket.MSG_BTAG` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'MSG_BTAG')` on other platforms.
"""

MSG_ETAG: int
"""
Reference `socket.MSG_ETAG` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'MSG_ETAG')` on other platforms.
"""

SO_SETFIB: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_SETFIB)`. Availability depends on the operating system.
"""

IP_RECVDSTADDR: int
"""
Reference `socket.IP_RECVDSTADDR` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_RECVDSTADDR')` on other platforms.
"""

IPPROTO_GGP: int
"""
Reference `socket.IPPROTO_GGP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_GGP')` on other platforms.
"""

IPPROTO_IPV4: int
"""
Reference `socket.IPPROTO_IPV4` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_IPV4')` on other platforms.
"""

IPPROTO_MAX: int
"""
Reference `socket.IPPROTO_MAX` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_MAX')` on other platforms.
"""

IPPROTO_ND: int
"""
Reference `socket.IPPROTO_ND` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IPPROTO_ND')` on other platforms.
"""

SO_USELOOPBACK: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_USELOOPBACK)`. Availability depends on the operating system.
"""

IPV6_HDRINCL: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_HDRINCL')` before using it on a platform without full IPv6 support.
"""

IP_RECVTTL: int
"""
Reference `socket.IP_RECVTTL` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_RECVTTL')` on other platforms.
"""

IP_RECVERR: int
"""
Reference `socket.IP_RECVERR` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_RECVERR')` on other platforms.
"""

IPV6_RECVERR: int
"""
IPv6 protocol constant. Check `hasattr(socket, 'IPV6_RECVERR')` before using it on a platform without full IPv6 support.
"""

SO_ORIGINAL_DST: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_ORIGINAL_DST)`. Availability depends on the operating system.
"""

SO_BTH_ENCRYPT: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_BTH_ENCRYPT)`. Availability depends on the operating system.
"""

SO_BTH_MTU: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_BTH_MTU)`. Availability depends on the operating system.
"""

SO_BTH_MTU_MAX: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_BTH_MTU_MAX)`. Availability depends on the operating system.
"""

SO_BTH_MTU_MIN: int
"""
Socket option. Query it with `sock.getsockopt(socket.SOL_SOCKET, socket.SO_BTH_MTU_MIN)`. Availability depends on the operating system.
"""

SOL_RFCOMM: int
"""
Used in the level argument to the `socket.setsockopt` and
"""

SOL_RFCOMM: int
"""
Used in the level argument to the `socket.setsockopt` and
"""

BDADDR_BREDR: int
"""
These constants describe the Bluetooth address type when binding or connecting a `BTPROTO_L2CAP` socket.
"""

BDADDR_LE_PUBLIC: int
"""
Reference `socket.BDADDR_LE_PUBLIC` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BDADDR_LE_PUBLIC')` on other platforms.
"""

BDADDR_LE_RANDOM: int
"""
Reference `socket.BDADDR_LE_RANDOM` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BDADDR_LE_RANDOM')` on other platforms.
"""

BT_CHANNEL_POLICY: int
"""
Reference `socket.BT_CHANNEL_POLICY` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_CHANNEL_POLICY')` on other platforms.
"""

BT_CHANNEL_POLICY_BREDR_ONLY: int
"""
Reference `socket.BT_CHANNEL_POLICY_BREDR_ONLY` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_CHANNEL_POLICY_BREDR_ONLY')` on other platforms.
"""

BT_CHANNEL_POLICY_BREDR_PREFERRED: int
"""
Reference `socket.BT_CHANNEL_POLICY_BREDR_PREFERRED` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_CHANNEL_POLICY_BREDR_PREFERRED')` on other platforms.
"""

BT_CODEC: int
"""
Reference `socket.BT_CODEC` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_CODEC')` on other platforms.
"""

BT_DEFER_SETUP: int
"""
Reference `socket.BT_DEFER_SETUP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_DEFER_SETUP')` on other platforms.
"""

BT_FLUSHABLE: int
"""
Reference `socket.BT_FLUSHABLE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_FLUSHABLE')` on other platforms.
"""

BT_FLUSHABLE_OFF: int
"""
Reference `socket.BT_FLUSHABLE_OFF` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_FLUSHABLE_OFF')` on other platforms.
"""

BT_FLUSHABLE_ON: int
"""
Reference `socket.BT_FLUSHABLE_ON` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_FLUSHABLE_ON')` on other platforms.
"""

BT_ISO_QOS: int
"""
Reference `socket.BT_ISO_QOS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_ISO_QOS')` on other platforms.
"""

BT_MODE: int
"""
Reference `socket.BT_MODE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_MODE')` on other platforms.
"""

BT_MODE_BASIC: int
"""
Reference `socket.BT_MODE_BASIC` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_MODE_BASIC')` on other platforms.
"""

BT_MODE_ERTM: int
"""
Reference `socket.BT_MODE_ERTM` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_MODE_ERTM')` on other platforms.
"""

BT_MODE_EXT_FLOWCTL: int
"""
Reference `socket.BT_MODE_EXT_FLOWCTL` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_MODE_EXT_FLOWCTL')` on other platforms.
"""

BT_MODE_LE_FLOWCTL: int
"""
Reference `socket.BT_MODE_LE_FLOWCTL` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_MODE_LE_FLOWCTL')` on other platforms.
"""

BT_MODE_STREAMING: int
"""
Reference `socket.BT_MODE_STREAMING` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_MODE_STREAMING')` on other platforms.
"""

BT_PHY: int
"""
Reference `socket.BT_PHY` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_PHY')` on other platforms.
"""

BT_PHY_BR_1M_1SLOT: int
"""
Reference `socket.BT_PHY_BR_1M_1SLOT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_PHY_BR_1M_1SLOT')` on other platforms.
"""

BT_PHY_BR_1M_3SLOT: int
"""
Reference `socket.BT_PHY_BR_1M_3SLOT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_PHY_BR_1M_3SLOT')` on other platforms.
"""

BT_PHY_BR_1M_5SLOT: int
"""
Reference `socket.BT_PHY_BR_1M_5SLOT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_PHY_BR_1M_5SLOT')` on other platforms.
"""

BT_PHY_EDR_2M_1SLOT: int
"""
Reference `socket.BT_PHY_EDR_2M_1SLOT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_PHY_EDR_2M_1SLOT')` on other platforms.
"""

BT_PHY_EDR_2M_3SLOT: int
"""
Reference `socket.BT_PHY_EDR_2M_3SLOT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_PHY_EDR_2M_3SLOT')` on other platforms.
"""

BT_PHY_EDR_2M_5SLOT: int
"""
Reference `socket.BT_PHY_EDR_2M_5SLOT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_PHY_EDR_2M_5SLOT')` on other platforms.
"""

BT_PHY_EDR_3M_1SLOT: int
"""
Reference `socket.BT_PHY_EDR_3M_1SLOT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_PHY_EDR_3M_1SLOT')` on other platforms.
"""

BT_PHY_EDR_3M_3SLOT: int
"""
Reference `socket.BT_PHY_EDR_3M_3SLOT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_PHY_EDR_3M_3SLOT')` on other platforms.
"""

BT_PHY_EDR_3M_5SLOT: int
"""
Reference `socket.BT_PHY_EDR_3M_5SLOT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_PHY_EDR_3M_5SLOT')` on other platforms.
"""

BT_PHY_LE_1M_RX: int
"""
Reference `socket.BT_PHY_LE_1M_RX` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_PHY_LE_1M_RX')` on other platforms.
"""

BT_PHY_LE_1M_TX: int
"""
Reference `socket.BT_PHY_LE_1M_TX` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_PHY_LE_1M_TX')` on other platforms.
"""

BT_PHY_LE_2M_RX: int
"""
Reference `socket.BT_PHY_LE_2M_RX` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_PHY_LE_2M_RX')` on other platforms.
"""

BT_PHY_LE_2M_TX: int
"""
Reference `socket.BT_PHY_LE_2M_TX` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_PHY_LE_2M_TX')` on other platforms.
"""

BT_PHY_LE_CODED_RX: int
"""
Reference `socket.BT_PHY_LE_CODED_RX` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_PHY_LE_CODED_RX')` on other platforms.
"""

BT_PHY_LE_CODED_TX: int
"""
Reference `socket.BT_PHY_LE_CODED_TX` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_PHY_LE_CODED_TX')` on other platforms.
"""

BT_PKT_STATUS: int
"""
Reference `socket.BT_PKT_STATUS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_PKT_STATUS')` on other platforms.
"""

BT_POWER: int
"""
Reference `socket.BT_POWER` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_POWER')` on other platforms.
"""

BT_POWER_FORCE_ACTIVE_OFF: int
"""
Reference `socket.BT_POWER_FORCE_ACTIVE_OFF` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_POWER_FORCE_ACTIVE_OFF')` on other platforms.
"""

BT_POWER_FORCE_ACTIVE_ON: int
"""
Reference `socket.BT_POWER_FORCE_ACTIVE_ON` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_POWER_FORCE_ACTIVE_ON')` on other platforms.
"""

BT_RCVMTU: int
"""
Reference `socket.BT_RCVMTU` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_RCVMTU')` on other platforms.
"""

BT_SECURITY: int
"""
Reference `socket.BT_SECURITY` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_SECURITY')` on other platforms.
"""

BT_SECURITY_FIPS: int
"""
Reference `socket.BT_SECURITY_FIPS` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_SECURITY_FIPS')` on other platforms.
"""

BT_SECURITY_HIGH: int
"""
Reference `socket.BT_SECURITY_HIGH` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_SECURITY_HIGH')` on other platforms.
"""

BT_SECURITY_LOW: int
"""
Reference `socket.BT_SECURITY_LOW` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_SECURITY_LOW')` on other platforms.
"""

BT_SECURITY_MEDIUM: int
"""
Reference `socket.BT_SECURITY_MEDIUM` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_SECURITY_MEDIUM')` on other platforms.
"""

BT_SECURITY_SDP: int
"""
Reference `socket.BT_SECURITY_SDP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_SECURITY_SDP')` on other platforms.
"""

BT_SNDMTU: int
"""
Reference `socket.BT_SNDMTU` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_SNDMTU')` on other platforms.
"""

BT_VOICE: int
"""
Reference `socket.BT_VOICE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_VOICE')` on other platforms.
"""

BT_VOICE_CVSD_16BIT: int
"""
Reference `socket.BT_VOICE_CVSD_16BIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_VOICE_CVSD_16BIT')` on other platforms.
"""

BT_VOICE_TRANSPARENT: int
"""
Reference `socket.BT_VOICE_TRANSPARENT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_VOICE_TRANSPARENT')` on other platforms.
"""

BT_VOICE_TRANSPARENT_16BIT: int
"""
Reference `socket.BT_VOICE_TRANSPARENT_16BIT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'BT_VOICE_TRANSPARENT_16BIT')` on other platforms.
"""

HCI_CHANNEL_CONTROL: int
"""
Reference `socket.HCI_CHANNEL_CONTROL` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'HCI_CHANNEL_CONTROL')` on other platforms.
"""

HCI_CHANNEL_LOGGING: int
"""
Reference `socket.HCI_CHANNEL_LOGGING` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'HCI_CHANNEL_LOGGING')` on other platforms.
"""

HCI_CHANNEL_MONITOR: int
"""
Reference `socket.HCI_CHANNEL_MONITOR` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'HCI_CHANNEL_MONITOR')` on other platforms.
"""

HCI_CHANNEL_RAW: int
"""
Possible values for `channel` field in the `BTPROTO_HCI` address.
"""

HCI_CHANNEL_USER: int
"""
Reference `socket.HCI_CHANNEL_USER` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'HCI_CHANNEL_USER')` on other platforms.
"""

HCI_DEV_NONE: int
"""
The `device_id` value used to create an HCI socket that isn't specific to a single Bluetooth adapter.
"""

IP_FREEBIND: int
"""
Reference `socket.IP_FREEBIND` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_FREEBIND')` on other platforms.
"""

IP_RECVORIGDSTADDR: int
"""
Reference `socket.IP_RECVORIGDSTADDR` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'IP_RECVORIGDSTADDR')` on other platforms.
"""

L2CAP_LM: int
"""
Reference `socket.L2CAP_LM` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'L2CAP_LM')` on other platforms.
"""

L2CAP_LM_AUTH: int
"""
Reference `socket.L2CAP_LM_AUTH` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'L2CAP_LM_AUTH')` on other platforms.
"""

L2CAP_LM_ENCRYPT: int
"""
Reference `socket.L2CAP_LM_ENCRYPT` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'L2CAP_LM_ENCRYPT')` on other platforms.
"""

L2CAP_LM_MASTER: int
"""
Reference `socket.L2CAP_LM_MASTER` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'L2CAP_LM_MASTER')` on other platforms.
"""

L2CAP_LM_RELIABLE: int
"""
Reference `socket.L2CAP_LM_RELIABLE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'L2CAP_LM_RELIABLE')` on other platforms.
"""

L2CAP_LM_SECURE: int
"""
Reference `socket.L2CAP_LM_SECURE` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'L2CAP_LM_SECURE')` on other platforms.
"""

L2CAP_LM_TRUSTED: int
"""
Reference `socket.L2CAP_LM_TRUSTED` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'L2CAP_LM_TRUSTED')` on other platforms.
"""

SOL_BLUETOOTH: int
"""
Reference `socket.SOL_BLUETOOTH` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SOL_BLUETOOTH')` on other platforms.
"""

SOL_L2CAP: int
"""
Reference `socket.SOL_L2CAP` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SOL_L2CAP')` on other platforms.
"""

SOL_SCO: int
"""
Reference `socket.SOL_SCO` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'SOL_SCO')` on other platforms.
"""

VMADDR_CID_LOCAL: int
"""
Reference `socket.VMADDR_CID_LOCAL` by name instead of assuming a particular numeric value. Check availability with `hasattr(socket, 'VMADDR_CID_LOCAL')` on other platforms.
"""
