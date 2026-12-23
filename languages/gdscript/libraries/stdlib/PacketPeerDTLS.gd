## DTLS packet peer.
class PacketPeerDTLS extends PacketPeer:

  ## Connects a `packet_peer` beginning the DTLS handshake using the underlying `PacketPeerUDP` which must be connected (see `PacketPeerUDP.connect_to_host`). You can optionally specify the `client_options` to be used while verifying the TLS connections. See `TLSOptions.client` and `TLSOptions.client_unsafe`.
  func connect_to_peer(packet_peer: PacketPeerUDP, hostname: String, client_options: TLSOptions = null) -> int: pass

  ## Disconnects this peer, terminating the DTLS session.
  func disconnect_from_peer() -> void: pass

  ## Returns the status of the connection.
  func get_status() -> int: pass

  ## Poll the connection to check for incoming packets. Call this frequently to update the status and keep the connection working.
  func poll() -> void: pass

  ## A status representing a `PacketPeerDTLS` that is disconnected.
  const STATUS_DISCONNECTED = 0

  ## A status representing a `PacketPeerDTLS` that is currently performing the handshake with a remote peer.
  const STATUS_HANDSHAKING = 1

  ## A status representing a `PacketPeerDTLS` that is connected to a remote peer.
  const STATUS_CONNECTED = 2

  ## A status representing a `PacketPeerDTLS` in a generic error state.
  const STATUS_ERROR = 3

  ## An error status that shows a mismatch in the DTLS certificate domain presented by the host and the domain requested for validation.
  const STATUS_ERROR_HOSTNAME_MISMATCH = 4
