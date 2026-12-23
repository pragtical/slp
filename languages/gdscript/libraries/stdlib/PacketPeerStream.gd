## Wrapper to use a PacketPeer over a StreamPeer.
class PacketPeerStream extends PacketPeer:
  ## Input buffer maximum size for `PacketPeerStream`. Defaults to `65532`. Change it with `set_input_buffer_max_size()`.
  var input_buffer_max_size: int
  ## Output buffer maximum size for `PacketPeerStream`. Defaults to `65532`. Change it with `set_output_buffer_max_size()`.
  var output_buffer_max_size: int

  ## The wrapped `StreamPeer` object.
  var stream_peer: StreamPeer
