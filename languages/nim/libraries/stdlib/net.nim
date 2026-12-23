import std/net

## This module implements a high-level cross-platform sockets interface. The procedures implemented in this module are primarily for blocking sockets. For asynchronous non-blocking sockets use the `asyncnet` module together with the `asyncdispatch` module.
module net

  ## Converts the flags into the underlying OS representation.
  proc toOSFlags*(socketFlags: set[SocketFlag]): cint

  ## Parses an IP address
  proc parseIpAddress*(addressStr: string): IpAddress

  ## Checks if a string is an IP address Returns true if it is, false otherwise
  proc isIpAddress*(addressStr: string): bool

  ## Checks `osLastError` for a valid error. If it has been reset it uses the last error stored in the socket object.
  proc getSocketError*(socket: Socket): OSErrorCode

  ## Marks `socket` as accepting connections. `Backlog` specifies the maximum length of the queue of pending connections.
  proc listen*(socket: Socket, backlog = SOMAXCONN)
  ## Binds `address`:`port` to the socket.
  proc bindAddr*(socket: Socket, port = Port(0), address = "")

  ## Closes a socket.
  proc close*(socket: Socket, flags = {SocketFlag.SafeDisconn})

  ## Converts a `SOBool` into its Socket Option cint representation.
  proc toCInt*(opt: SOBool): cint
  ## Retrieves option `opt` as a boolean value.
  proc getSockOpt*(socket: Socket, opt: SOBool, level = SOL_SOCKET): bool

  ## Get the socket's local address and port number.
  proc getLocalAddr*(socket: Socket): (string, Port)

  ## Determines whether a socket has data buffered.
  proc hasDataBuffered*(s: Socket): bool
  ## Receives data from a socket.
  proc recv*(socket: Socket, data: pointer, size: int): int
  ## Receives data from a socket.
  proc recv*(socket: Socket, data: pointer, size: int, timeout: int): int

  ## Skips `size` amount of bytes.
  proc skip*(socket: Socket, size: int, timeout = -1)
  ## Sends data to a socket.
  proc send*(socket: Socket, data: pointer, size: int): int

  ## Safe alternative to `send`. Does not raise an OSError when an error occurs, and instead returns `false` on failure.
  proc trySend*(socket: Socket, data: string): bool

  ## Determines whether `socket` is a SSL socket.
  proc isSsl*(socket: Socket): bool

  ## Returns the socket's file descriptor
  proc getFd*(socket: Socket): SocketHandle

  ## Returns the IPv4 any address, which can be used to listen on all available network adapters
  proc IPv4_any*(): IpAddress

  ## Returns the IPv4 loopback address (127.0.0.1)
  proc IPv4_loopback*(): IpAddress

  ## Returns the IPv4 broadcast address (255.255.255.255)
  proc IPv4_broadcast*(): IpAddress

  ## Returns the IPv6 any address (::0), which can be used to listen on all available network adapters
  proc IPv6_any*(): IpAddress

  ## Returns the IPv6 loopback address (::1)
  proc IPv6_loopback*(): IpAddress

  ## Finds the local IP address, usually assigned to eth0 on LAN or wlan0 on WiFi, used to reach an external address. Useful to run local services.
  proc getPrimaryIPAddr*(dest = parseIpAddress("8.8.8.8")): IpAddress
