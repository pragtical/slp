## UDP packet peer.
class PacketPeerUDP extends PacketPeer:

  ## Binds this `PacketPeerUDP` to the specified `port` and `bind_address` with a buffer size `recv_buf_size`, allowing it to receive incoming packets.
  func bind(port: int, bind_address: String = "*", recv_buf_size: int = 65536) -> int: pass

  ## Closes the `PacketPeerUDP`'s underlying UDP socket.
  func close() -> void: pass

  ## Calling this method connects this UDP peer to the given `host`/`port` pair. UDP is in reality connectionless, so this option only means that incoming packets from different addresses are automatically discarded, and that outgoing packets are always sent to the connected address (future calls to `set_dest_address` are not allowed). This method does not send any data to the remote peer, to do that, use `PacketPeer.put_var` or `PacketPeer.put_packet` as usual. See also `UDPServer`.
  func connect_to_host(host: String, port: int) -> int: pass

  ## Returns the local port to which this peer is bound.
  func get_local_port() -> int: pass

  ## Returns the IP of the remote peer that sent the last packet(that was received with `PacketPeer.get_packet` or `PacketPeer.get_var`).
  func get_packet_ip() -> String: pass

  ## Returns the port of the remote peer that sent the last packet(that was received with `PacketPeer.get_packet` or `PacketPeer.get_var`).
  func get_packet_port() -> int: pass

  ## Returns whether this `PacketPeerUDP` is bound to an address and can receive packets.
  func is_bound() -> bool: pass

  ## Returns `true` if the UDP socket is open and has been connected to a remote address. See `connect_to_host`.
  func is_socket_connected() -> bool: pass

  ## Joins the multicast group specified by `multicast_address` using the interface identified by `interface_name`.
  func join_multicast_group(multicast_address: String, interface_name: String) -> int: pass

  ## Removes the interface identified by `interface_name` from the multicast group specified by `multicast_address`.
  func leave_multicast_group(multicast_address: String, interface_name: String) -> int: pass

  ## Enable or disable sending of broadcast packets (e.g. `set_dest_address("255.255.255.255", 4343)`. This option is disabled by default.
  func set_broadcast_enabled(enabled: bool) -> void: pass

  ## Sets the destination address and port for sending packets and variables. A hostname will be resolved using DNS if needed.
  func set_dest_address(host: String, port: int) -> int: pass

  ## Waits for a packet to arrive on the bound address. See `bind`.
  func wait() -> int: pass
