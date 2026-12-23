## Exchange packets over a WebRTC peer connection. Wait for the channel to open before sending.
class WebRTCDataChannel extends PacketPeer:

  ## Closes this data channel, notifying the other peer.
  func close() -> void: pass

  ## Returns the number of bytes currently queued to be sent over this channel.
  func get_buffered_amount() -> int: pass

  ## Returns the ID assigned to this channel during creation (or auto-assigned during negotiation).
  func get_id() -> int: pass

  ## Returns the label assigned to this channel during creation.
  func get_label() -> String: pass

  ## Returns the `maxPacketLifeTime` value assigned to this channel during creation.
  func get_max_packet_life_time() -> int: pass

  ## Returns the `maxRetransmits` value assigned to this channel during creation.
  func get_max_retransmits() -> int: pass

  ## Returns the sub-protocol assigned to this channel during creation. An empty string if not specified.
  func get_protocol() -> String: pass

  ## Returns the current state of this channel.
  func get_ready_state() -> int: pass

  ## Returns `true` if this channel was created with out-of-band configuration.
  func is_negotiated() -> bool: pass

  ## Returns `true` if this channel was created with ordering enabled (default).
  func is_ordered() -> bool: pass

  ## Reserved, but not used for now.
  func poll() -> int: pass

  ## Returns `true` if the last received packet was transferred as text. See `write_mode`.
  func was_string_packet() -> bool: pass

  ## The transfer mode to use when sending outgoing packet. Either text or binary.
  var write_mode: int

  ## Tells the channel to send data over this channel as text. An external peer (non-Godot) would receive this as a string.
  const WRITE_MODE_TEXT = 0

  ## Tells the channel to send data over this channel as binary. An external peer (non-Godot) would receive this as array buffer or blob.
  const WRITE_MODE_BINARY = 1

  ## The channel was created, but it's still trying to connect.
  const STATE_CONNECTING = 0

  ## The channel is currently open, and data can flow over it.
  const STATE_OPEN = 1

  ## The channel is being closed, no new messages will be accepted, but those already in queue will be flushed.
  const STATE_CLOSING = 2

  ## The channel was closed, or connection failed.
  const STATE_CLOSED = 3
