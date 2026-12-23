import std/asyncnet

## This module implements a high-level asynchronous sockets API based on the asynchronous dispatcher defined in the `asyncdispatch` module.
module asyncnet

  ## Get the socket's local address and port number.
  proc getLocalAddr*(socket: AsyncSocket): (string, Port)

  ## Connects `socket` to server at `address:port`.
  proc connect*(socket: AsyncSocket, address: string, port: Port)
  ## Marks `socket` as accepting connections. `Backlog` specifies the maximum length of the queue of pending connections.
  proc listen*(socket: AsyncSocket, backlog = SOMAXCONN)
  ## Binds `address`:`port` to the socket.
  proc bindAddr*(socket: AsyncSocket, port = Port(0), address = "")

  ## Determines whether an AsyncSocket has data buffered.
  proc hasDataBuffered*(s: AsyncSocket): bool

  ## Closes the socket.
  proc close*(socket: AsyncSocket)
  ## Retrieves option `opt` as a boolean value.
  proc getSockOpt*(socket: AsyncSocket, opt: SOBool, level = SOL_SOCKET): bool

  ## Determines whether `socket` is a SSL socket.
  proc isSsl*(socket: AsyncSocket): bool

  ## Returns the socket's file descriptor.
  proc getFd*(socket: AsyncSocket): SocketHandle

  ## Determines whether the socket has been closed.
  proc isClosed*(socket: AsyncSocket): bool
