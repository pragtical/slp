## Base class for WebSocket server and client.
class WebSocketMultiplayerPeer extends MultiplayerPeer:

  ## Starts a new multiplayer client connecting to the given `url`. TLS certificates will be verified against the hostname when connecting using the `wss://` protocol. You can pass the optional `tls_client_options` parameter to customize the trusted certification authorities, or disable the common name verification. See `TLSOptions.client` and `TLSOptions.client_unsafe`.
  func create_client(url: String, tls_client_options: TLSOptions = null) -> int: pass

  ## Starts a new multiplayer server listening on the given `port`. You can optionally specify a `bind_address`, and provide valid `tls_server_options` to use TLS. See `TLSOptions.server`.
  func create_server(port: int, bind_address: String = "*", tls_server_options: TLSOptions = null) -> int: pass

  ## Returns the `WebSocketPeer` associated to the given `peer_id`.
  func get_peer(peer_id: int) -> WebSocketPeer: pass

  ## Returns the IP address of the given peer.
  func get_peer_address(id: int) -> String: pass

  ## Returns the remote port of the given peer.
  func get_peer_port(id: int) -> int: pass

  ## The extra headers to use during handshake. See `WebSocketPeer.handshake_headers` for more details.
  var handshake_headers: PackedStringArray

  ## The maximum time each peer can stay in a connecting state before being dropped.
  var handshake_timeout: float

  ## The inbound buffer size for connected peers. See `WebSocketPeer.inbound_buffer_size` for more details.
  var inbound_buffer_size: int

  ## The maximum number of queued packets for connected peers. See `WebSocketPeer.max_queued_packets` for more details.
  var max_queued_packets: int

  ## The outbound buffer size for connected peers. See `WebSocketPeer.outbound_buffer_size` for more details.
  var outbound_buffer_size: int

  ## The supported WebSocket sub-protocols. See `WebSocketPeer.supported_protocols` for more details.
  var supported_protocols: PackedStringArray
