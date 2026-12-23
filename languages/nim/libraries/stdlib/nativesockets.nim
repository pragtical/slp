import std/nativesockets

## This module implements a low-level cross-platform sockets interface. Look at the `net` module for the higher-level version.
module nativesockets

  ## Converts the Domain enum to a platform-dependent `cint`.
  proc toInt*(domain: Domain): cint

  ## Converts the SockType enum to a platform-dependent `cint`.
  proc toInt*(typ: SockType): cint

  ## Converts the Protocol enum to a platform-dependent `cint`.
  proc toInt*(p: Protocol): cint
  ## Convert the platform socket kind to its Nim `SockType` representation.
  proc toSockType*(protocol: Protocol): SockType

  ## Returns a protocol code from the database that matches the protocol `name`.
  proc getProtoByName*(name: string): int

  ## Closes a socket.
  proc close*(socket: SocketHandle)
  ## Marks `socket` as accepting connections. `Backlog` specifies the maximum length of the queue of pending connections.
  proc listen*(socket: SocketHandle, backlog = SOMAXCONN): cint
  ## Resolve a host and service into socket addresses. Free the returned address list after use.
  proc getAddrInfo*(address: string, port: Port, hints: AddrInfo): ptr AddrInfo

  ## Converts 32-bit unsigned integers from network to host byte order. On machines where the host byte order is the same as network byte order, this is a no-op; otherwise, it performs a 4-byte swap operation.
  proc ntohl*(x: uint32): uint32

  ## Converts 16-bit unsigned integers from network to host byte order. On machines where the host byte order is the same as network byte order, this is a no-op; otherwise, it performs a 2-byte swap operation.
  proc ntohs*(x: uint16): uint16

  ## Converts 32-bit unsigned integers from host to network byte order. On machines where the host byte order is the same as network byte order, this is a no-op; otherwise, it performs a 4-byte swap operation.
  template htonl*(x: uint32): untyped

  ## Converts 16-bit unsigned integers from host to network byte order. On machines where the host byte order is the same as network byte order, this is a no-op; otherwise, it performs a 2-byte swap operation.
  template htons*(x: uint16): untyped

  ## Returns the socket's domain (AF_INET or AF_INET6).
  proc getSockDomain*(socket: SocketHandle): Domain
  ## getsockopt for integer options.
  proc getSockOptInt*(socket: SocketHandle, level, optname: int): int
  ## setsockopt for integer options.
  proc setSockOptInt*(socket: SocketHandle, level, optname, optval: int)

  ## Sets blocking mode on socket.
  proc setBlocking*(s: SocketHandle, blocking: bool)

  ## When a socket in `readfds` is ready to be read from then a non-zero value will be returned specifying the count of the sockets which can be read from. The sockets which cannot be read from will also be removed from `readfds`.
  proc selectRead*(readfds: var seq[SocketHandle], timeout = 500): int

  ## Accepts a new client connection.
  proc accept*(fd: SocketHandle, inheritable = defined(nimInheritHandles)): (SocketHandle, string)
