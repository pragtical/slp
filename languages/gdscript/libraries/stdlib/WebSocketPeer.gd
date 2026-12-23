## A WebSocket connection.
class WebSocketPeer extends PacketPeer:

  ## Accepts a peer connection performing the HTTP handshake as a WebSocket server. The `stream` must be a valid TCP stream retrieved via `TCPServer.take_connection`, or a TLS stream accepted via `StreamPeerTLS.accept_stream`.
  func accept_stream(stream: StreamPeer) -> int: pass

  ## Closes this WebSocket connection.
  func close(code: int = 1000, reason: String = "") -> void: pass

  ## Connects to the given URL. TLS certificates will be verified against the hostname when connecting using the `wss://` protocol. You can pass the optional `tls_client_options` parameter to customize the trusted certification authorities, or disable the common name verification. See `TLSOptions.client` and `TLSOptions.client_unsafe`.
  func connect_to_url(url: String, tls_client_options: TLSOptions = null) -> int: pass

  ## Returns the received WebSocket close frame status code, or `-1` when the connection was not cleanly closed. Only call this method when `get_ready_state` returns `STATE_CLOSED`.
  func get_close_code() -> int: pass

  ## Returns the received WebSocket close frame status reason string. Only call this method when `get_ready_state` returns `STATE_CLOSED`.
  func get_close_reason() -> String: pass

  ## Returns the IP address of the connected peer.
  func get_connected_host() -> String: pass

  ## Returns the remote port of the connected peer.
  func get_connected_port() -> int: pass

  ## Returns the current amount of data in the outbound websocket buffer. Note: Web exports use WebSocket.bufferedAmount, while other platforms use an internal buffer.
  func get_current_outbound_buffered_amount() -> int: pass

  ## Returns the ready state of the connection.
  func get_ready_state() -> int: pass

  ## Returns the URL requested by this peer. The URL is derived from the `url` passed to `connect_to_url` or from the HTTP headers when acting as server (i.e. when using `accept_stream`).
  func get_requested_url() -> String: pass

  ## Returns the selected WebSocket sub-protocol for this connection or an empty string if the sub-protocol has not been selected yet.
  func get_selected_protocol() -> String: pass

  ## Updates the connection state and receive incoming packets. Call this function regularly to keep it in a clean state.
  func poll() -> void: pass

  ## Sends the given `message` using the desired `write_mode`. When sending a `String`, prefer using `send_text`.
  func send(message: PackedByteArray, write_mode: int = 1) -> int: pass

  ## Sends the given `message` using WebSocket text mode. Prefer this method over `PacketPeer.put_packet` when interacting with third-party text-based API (e.g. when using `JSON` formatted messages).
  func send_text(message: String) -> int: pass

  ## Disable Nagle's algorithm on the underlying TCP socket (default). See `StreamPeerTCP.set_no_delay` for more information.
  func set_no_delay(enabled: bool) -> void: pass

  ## Returns `true` if the last received packet was sent as a text payload. See `WriteMode`.
  func was_string_packet() -> bool: pass

  ## The extra HTTP headers to be sent during the WebSocket handshake.
  var handshake_headers: PackedStringArray

  ## The interval (in seconds) at which the peer will automatically send WebSocket "ping" control frames. When set to `0`, no "ping" control frames will be sent.
  var heartbeat_interval: float

  ## The size of the input buffer in bytes (roughly the maximum amount of memory that will be allocated for the inbound packets).
  var inbound_buffer_size: int

  ## The maximum amount of packets that will be allowed in the queues (both inbound and outbound).
  var max_queued_packets: int

  ## The size of the input buffer in bytes (roughly the maximum amount of memory that will be allocated for the outbound packets).
  var outbound_buffer_size: int

  ## The WebSocket sub-protocols allowed during the WebSocket handshake.
  var supported_protocols: PackedStringArray

  ## Specifies that WebSockets messages should be transferred as text payload (only valid UTF-8 is allowed).
  const WRITE_MODE_TEXT = 0

  ## Specifies that WebSockets messages should be transferred as binary payload (any byte combination is allowed).
  const WRITE_MODE_BINARY = 1

  ## Socket has been created. The connection is not yet open.
  const STATE_CONNECTING = 0

  ## The connection is open and ready to communicate.
  const STATE_OPEN = 1

  ## The connection is in the process of closing. This means a close request has been sent to the remote peer but confirmation has not been received.
  const STATE_CLOSING = 2

  ## The connection is closed or couldn't be opened.
  const STATE_CLOSED = 3
