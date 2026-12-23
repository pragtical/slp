## Helper class to implement a DTLS server.
class DTLSServer extends RefCounted:

  ## Setup the DTLS server to use the given `server_options`. See `TLSOptions.server`.
  func setup(server_options: TLSOptions) -> int: pass

  ## Try to initiate the DTLS handshake with the given `udp_peer` which must be already connected (see `PacketPeerUDP.connect_to_host`).
  func take_connection(udp_peer: PacketPeerUDP) -> PacketPeerDTLS: pass
