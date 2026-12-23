## Packet peer extension implementation. Its engine interface includes `_get_available_packet_count`, `_get_max_packet_size`, `_get_packet` and `_put_packet`.
class PacketPeerExtension extends PacketPeer:

  ## Required implementation of `PacketPeer.get_available_packet_count()`. Returns the number of packets currently available in the ring-buffer.
  func _get_available_packet_count() -> int: pass
  ## Return the max packet size requested by Godot from this `PacketPeerExtension` implementation.
  func _get_max_packet_size() -> int: pass

  ## Override for `PacketPeer.get_packet()`. Gets a raw packet.
  func _get_packet(r_buffer: const uint8_t **, r_buffer_size: int32_t*) -> int: pass

  ## Override for `PacketPeer.put_packet()`. Sends a raw packet.
  func _put_packet(buffer: const uint8_t*, buffer_size: int) -> int: pass
