## Implement packet I/O and connection state for a custom WebRTC data channel.
class WebRTCDataChannelExtension extends WebRTCDataChannel:

  ## Required implementation of `WebRTCDataChannel.close()`. Closes this data channel, notifying the other peer.
  func _close() -> void: pass

  ## Implement `_get_available_packet_count` in a custom `WebRTCDataChannelExtension` backend.
  func _get_available_packet_count() -> int: pass

  ## Required implementation of `WebRTCDataChannel.get_buffered_amount()`. Returns the number of bytes currently queued to be sent over this channel.
  func _get_buffered_amount() -> int: pass

  ## Required implementation of `WebRTCDataChannel.get_id()`. Returns the ID assigned to this channel during creation (or auto-assigned during negotiation).
  func _get_id() -> int: pass

  ## Required implementation of `WebRTCDataChannel.get_label()`. Returns the label assigned to this channel during creation.
  func _get_label() -> String: pass

  ## Required implementation of `WebRTCDataChannel.get_max_packet_life_time()`. Returns the `maxPacketLifeTime` value assigned to this channel during creation.
  func _get_max_packet_life_time() -> int: pass

  ## Implement `_get_max_packet_size` in a custom `WebRTCDataChannelExtension` backend.
  func _get_max_packet_size() -> int: pass

  ## Required implementation of `WebRTCDataChannel.get_max_retransmits()`. Returns the `maxRetransmits` value assigned to this channel during creation.
  func _get_max_retransmits() -> int: pass

  ## Implement `_get_packet` in a custom `WebRTCDataChannelExtension` backend.
  func _get_packet(r_buffer: const uint8_t **, r_buffer_size: int32_t*) -> int: pass

  ## Required implementation of `WebRTCDataChannel.get_protocol()`. Returns the sub-protocol assigned to this channel during creation. An empty string if not specified.
  func _get_protocol() -> String: pass

  ## Required implementation of `WebRTCDataChannel.get_ready_state()`. Returns the current state of this channel.
  func _get_ready_state() -> int: pass

  ## Implement `_get_write_mode` in a custom `WebRTCDataChannelExtension` backend.
  func _get_write_mode() -> int: pass

  ## Required implementation of `WebRTCDataChannel.is_negotiated()`. Returns `true` if this channel was created with out-of-band configuration.
  func _is_negotiated() -> bool: pass

  ## Required implementation of `WebRTCDataChannel.is_ordered()`. Returns `true` if this channel was created with ordering enabled (default).
  func _is_ordered() -> bool: pass

  ## Required implementation of `WebRTCDataChannel.poll()`. Reserved, but not used for now.
  func _poll() -> int: pass

  ## Implement `_put_packet` in a custom `WebRTCDataChannelExtension` backend.
  func _put_packet(buffer: const uint8_t*, buffer_size: int) -> int: pass

  ## Implement `_set_write_mode` in a custom `WebRTCDataChannelExtension` backend.
  func _set_write_mode(write_mode: int) -> void: pass

  ## Required implementation of `WebRTCDataChannel.was_string_packet()`. Returns `true` if the last received packet was transferred as text. See `write_mode`.
  func _was_string_packet() -> bool: pass
