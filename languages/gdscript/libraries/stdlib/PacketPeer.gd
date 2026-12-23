## Abstraction and base class for packet-based protocols.
class PacketPeer extends RefCounted:

  ## Returns the number of packets currently available in the ring-buffer.
  func get_available_packet_count() -> int: pass

  ## Gets a raw packet.
  func get_packet() -> PackedByteArray: pass

  ## Returns the error state of the last packet received (via `get_packet` and `get_var`).
  func get_packet_error() -> int: pass

  ## Gets a Variant. If `allow_objects` is `true`, decoding objects is allowed.
  func get_var(allow_objects: bool = false) -> Variant: pass

  ## Sends a raw packet.
  func put_packet(buffer: PackedByteArray) -> int: pass

  ## Sends a `Variant` as a packet. If `full_objects` is `true`, encoding objects is allowed (and can potentially include code).
  func put_var(var: Variant, full_objects: bool = false) -> int: pass

  ## Maximum buffer size allowed when encoding `Variant`s. Raise this value to support heavier memory allocations.
  var encode_buffer_max_size: int
