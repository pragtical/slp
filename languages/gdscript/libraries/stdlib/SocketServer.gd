## An abstract class for servers based on sockets.
class SocketServer extends RefCounted:

  ## Returns `true` if a connection is available for taking.
  func is_connection_available() -> bool: pass

  ## Returns `true` if the server is currently listening for connections.
  func is_listening() -> bool: pass

  ## Stops listening.
  func stop() -> void: pass

  ## If a connection is available, returns a StreamPeerSocket with the connection.
  func take_socket_connection() -> StreamPeerSocket: pass
