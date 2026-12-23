## A Unix Domain Socket (UDS) server.
class UDSServer extends SocketServer:

  ## Listens on the socket at `path`. The socket file will be created at the specified path.
  func listen(path: String) -> int: pass

  ## If a connection is available, returns a StreamPeerUDS with the connection.
  func take_connection() -> StreamPeerUDS: pass
