## Helper class to implement a UDP server.
class UDPServer extends RefCounted:

  ## Returns the local port this server is listening to.
  func get_local_port() -> int: pass

  ## Returns `true` if a packet with a new address/port combination was received on the socket.
  func is_connection_available() -> bool: pass

  ## Returns `true` if the socket is open and listening on a port.
  func is_listening() -> bool: pass

  ## Starts the server by opening a UDP socket listening on the given `port`. You can optionally specify a `bind_address` to only listen for packets sent to that address. See also `PacketPeerUDP.bind`.
  func listen(port: int, bind_address: String = "*") -> int: pass

  ## Call this method at regular intervals (e.g. inside `Node._process`) to process new packets. Any packet from a known address/port pair will be delivered to the appropriate `PacketPeerUDP`, while any packet received from an unknown address/port pair will be added as a pending connection (see `is_connection_available` and `take_connection`). The maximum number of pending connections is defined via `max_pending_connections`.
  func poll() -> int: pass

  ## Stops the server, closing the UDP socket if open. Will close all connected `PacketPeerUDP` accepted via `take_connection` (remote peers will not be notified).
  func stop() -> void: pass

  ## Returns the first pending connection (connected to the appropriate address/port). Will return `null` if no new connection is available. See also `is_connection_available`, `PacketPeerUDP.connect_to_host`.
  func take_connection() -> PacketPeerUDP: pass

  ## Define the maximum number of pending connections, during `poll`, any new pending connection exceeding that value will be automatically dropped. Setting this value to `0` effectively prevents any new pending connection to be accepted (e.g. when all your players have connected).
  var max_pending_connections: int
