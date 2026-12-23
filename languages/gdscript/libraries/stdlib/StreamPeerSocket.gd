## Abstract base class for interacting with socket streams.
class StreamPeerSocket extends StreamPeer:

  ## Disconnects from host.
  func disconnect_from_host() -> void: pass

  ## Returns the status of the connection.
  func get_status() -> int: pass

  ## Polls the socket, updating its state. See `get_status`.
  func poll() -> int: pass

  ## The initial status of the `StreamPeerSocket`. This is also the status after disconnecting.
  const STATUS_NONE = 0

  ## A status representing a `StreamPeerSocket` that is connecting to a host.
  const STATUS_CONNECTING = 1

  ## A status representing a `StreamPeerSocket` that is connected to a host.
  const STATUS_CONNECTED = 2

  ## A status representing a `StreamPeerSocket` in error state.
  const STATUS_ERROR = 3
