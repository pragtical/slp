## Class that can be inherited to implement custom multiplayer API networking layers via GDExtension.
class MultiplayerPeerExtension extends MultiplayerPeer:

  ## Called when the multiplayer peer should be immediately closed (see `MultiplayerPeer.close`).
  func _close() -> void: pass

  ## Called when the connected `peer` should be forcibly disconnected (see `MultiplayerPeer.disconnect_peer`).
  func _disconnect_peer(peer: int, force: bool) -> void: pass

  ## Called when the available packet count is internally requested by the `MultiplayerAPI`.
  func _get_available_packet_count() -> int: pass

  ## Called when the connection status is requested on the `MultiplayerPeer` (see `MultiplayerPeer.get_connection_status`).
  func _get_connection_status() -> int: pass

  ## Called when the maximum allowed packet size (in bytes) is requested by the `MultiplayerAPI`.
  func _get_max_packet_size() -> int: pass

  ## Called when a packet needs to be received by the `MultiplayerAPI`, with `r_buffer_size` being the size of the binary `r_buffer` in bytes.
  func _get_packet(r_buffer: const uint8_t **, r_buffer_size: int32_t*) -> int: pass

  ## Called to get the channel over which the next available packet was received. See `MultiplayerPeer.get_packet_channel`.
  func _get_packet_channel() -> int: pass

  ## Called to get the transfer mode the remote peer used to send the next available packet. See `MultiplayerPeer.get_packet_mode`.
  func _get_packet_mode() -> int: pass

  ## Called when the ID of the `MultiplayerPeer` who sent the most recent packet is requested (see `MultiplayerPeer.get_packet_peer`).
  func _get_packet_peer() -> int: pass

  ## Called when a packet needs to be received by the `MultiplayerAPI`, if `_get_packet` isn't implemented. Use this when extending this class via GDScript.
  func _get_packet_script() -> PackedByteArray: pass

  ## Called when the transfer channel to use is read on this `MultiplayerPeer` (see `MultiplayerPeer.transfer_channel`).
  func _get_transfer_channel() -> int: pass

  ## Called when the transfer mode to use is read on this `MultiplayerPeer` (see `MultiplayerPeer.transfer_mode`).
  func _get_transfer_mode() -> int: pass

  ## Called when the unique ID of this `MultiplayerPeer` is requested (see `MultiplayerPeer.get_unique_id`). The value must be between `1` and `2147483647`.
  func _get_unique_id() -> int: pass

  ## Called when the "refuse new connections" status is requested on this `MultiplayerPeer` (see `MultiplayerPeer.refuse_new_connections`).
  func _is_refusing_new_connections() -> bool: pass

  ## Called when the "is server" status is requested on the `MultiplayerAPI`. See `MultiplayerAPI.is_server`.
  func _is_server() -> bool: pass

  ## Called to check if the server can act as a relay in the current configuration. See `MultiplayerPeer.is_server_relay_supported`.
  func _is_server_relay_supported() -> bool: pass

  ## Called when the `MultiplayerAPI` is polled. See `MultiplayerAPI.poll`.
  func _poll() -> void: pass

  ## Called when a packet needs to be sent by the `MultiplayerAPI`, with `buffer_size` being the size of the binary `buffer` in bytes.
  func _put_packet(buffer: const uint8_t*, buffer_size: int) -> int: pass

  ## Called when a packet needs to be sent by the `MultiplayerAPI`, if `_put_packet` isn't implemented. Use this when extending this class via GDScript.
  func _put_packet_script(buffer: PackedByteArray) -> int: pass

  ## Called when the "refuse new connections" status is set on this `MultiplayerPeer` (see `MultiplayerPeer.refuse_new_connections`).
  func _set_refuse_new_connections(enable: bool) -> void: pass

  ## Called when the target peer to use is set for this `MultiplayerPeer` (see `MultiplayerPeer.set_target_peer`).
  func _set_target_peer(peer: int) -> void: pass

  ## Called when the channel to use is set for this `MultiplayerPeer` (see `MultiplayerPeer.transfer_channel`).
  func _set_transfer_channel(channel: int) -> void: pass

  ## Called when the transfer mode is set on this `MultiplayerPeer` (see `MultiplayerPeer.transfer_mode`).
  func _set_transfer_mode(mode: int) -> void: pass
