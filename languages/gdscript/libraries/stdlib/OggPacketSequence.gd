## A sequence of Ogg packets.
class OggPacketSequence extends Resource:

  ## The length of this stream, in seconds.
  func get_length() -> float: pass

  ## Contains the granule positions for each page in this packet sequence.
  var granule_positions: PackedInt64Array

  ## Contains the raw packets that make up this OggPacketSequence.
  var packet_data: Array[]

  ## Holds sample rate information about this sequence. Must be set by another class that actually understands the codec.
  var sampling_rate: float
