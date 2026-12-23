## A TCP server.
class TCPServer extends SocketServer:

  ## Returns the local port this server is listening to.
  func get_local_port() -> int: pass

  ## Listen on the `port` binding to `bind_address`.
  func listen(port: int, bind_address: String = "*") -> int: pass

  ## If a connection is available, returns a StreamPeerTCP with the connection.
  func take_connection() -> StreamPeerTCP: pass
