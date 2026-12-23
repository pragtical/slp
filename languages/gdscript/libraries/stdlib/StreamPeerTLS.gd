## A stream peer that handles TLS connections.
class StreamPeerTLS extends StreamPeer:

  ## Accepts a peer connection as a server using the given `server_options`. See `TLSOptions.server`.
  func accept_stream(stream: StreamPeer, server_options: TLSOptions) -> int: pass

  ## Connects to a peer using an underlying `StreamPeer` `stream` and verifying the remote certificate is correctly signed for the given `common_name`. You can pass the optional `client_options` parameter to customize the trusted certification authorities, or disable the common name verification. See `TLSOptions.client` and `TLSOptions.client_unsafe`.
  func connect_to_stream(stream: StreamPeer, common_name: String, client_options: TLSOptions = null) -> int: pass

  ## Disconnects from host.
  func disconnect_from_stream() -> void: pass

  ## Returns the status of the connection.
  func get_status() -> int: pass

  ## Returns the underlying `StreamPeer` connection, used in `accept_stream` or `connect_to_stream`.
  func get_stream() -> StreamPeer: pass

  ## Poll the connection to check for incoming bytes. Call this right before `StreamPeer.get_available_bytes` for it to work properly.
  func poll() -> void: pass

  ## A status representing a `StreamPeerTLS` that is disconnected.
  const STATUS_DISCONNECTED = 0

  ## A status representing a `StreamPeerTLS` during handshaking.
  const STATUS_HANDSHAKING = 1

  ## A status representing a `StreamPeerTLS` that is connected to a host.
  const STATUS_CONNECTED = 2

  ## A status representing a `StreamPeerTLS` in error state.
  const STATUS_ERROR = 3

  ## An error status that shows a mismatch in the TLS certificate domain presented by the host and the domain requested for validation.
  const STATUS_ERROR_HOSTNAME_MISMATCH = 4
