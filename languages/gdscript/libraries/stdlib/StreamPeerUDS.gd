## A stream peer that handles UNIX Domain Socket (UDS) connections.
class StreamPeerUDS extends StreamPeerSocket:

  ## Opens the UDS socket, and binds it to the specified socket path.
  func bind(path: String) -> int: pass

  ## Connects to the specified UNIX Domain Socket path. Returns `OK` on success.
  func connect_to_host(path: String) -> int: pass

  ## Returns the socket path of this peer.
  func get_connected_path() -> String: pass
