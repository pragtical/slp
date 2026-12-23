## Abstract class for specialized `PacketPeer`s used by the `MultiplayerAPI`.
class MultiplayerPeer extends PacketPeer:

  ## Immediately close the multiplayer peer returning to the state `CONNECTION_DISCONNECTED`. Connected peers will be dropped without emitting `peer_disconnected`.
  func close() -> void: pass

  ## Disconnects the given `peer` from this host. If `force` is `true` the `peer_disconnected` signal will not be emitted for this peer.
  func disconnect_peer(peer: int, force: bool = false) -> void: pass

  ## Returns a randomly generated integer that can be used as a network unique ID.
  func generate_unique_id() -> int: pass

  ## Returns the current state of the connection.
  func get_connection_status() -> int: pass

  ## Returns the channel over which the next available packet was received. See `PacketPeer.get_available_packet_count`.
  func get_packet_channel() -> int: pass

  ## Returns the transfer mode the remote peer used to send the next available packet. See `PacketPeer.get_available_packet_count`.
  func get_packet_mode() -> int: pass

  ## Returns the ID of the `MultiplayerPeer` who sent the next available packet. See `PacketPeer.get_available_packet_count`.
  func get_packet_peer() -> int: pass

  ## Returns the ID of this `MultiplayerPeer`.
  func get_unique_id() -> int: pass

  ## Returns `true` if the server can act as a relay in the current configuration. That is, if the higher level `MultiplayerAPI` should notify connected clients of other peers, and implement a relay protocol to allow communication between them.
  func is_server_relay_supported() -> bool: pass

  ## Waits up to 1 second to receive a new network event.
  func poll() -> void: pass

  ## Sets the peer to which packets will be sent.
  func set_target_peer(id: int) -> void: pass

  ## Emitted when a remote peer connects.
  signal peer_connected(id: int)

  ## Emitted when a remote peer has disconnected.
  signal peer_disconnected(id: int)

  ## If `true`, this `MultiplayerPeer` refuses new connections.
  var refuse_new_connections: bool

  ## The channel to use to send packets. Many network APIs such as ENet and WebRTC allow the creation of multiple independent channels which behaves, in a way, like separate connections. This means that reliable data will only block delivery of other packets on that channel, and ordering will only be in respect to the channel the packet is being sent on. Using different channels to send different and independent state updates is a common way to optimize network usage and decrease latency in fast-paced games.
  var transfer_channel: int

  ## The manner in which to send packets to the target peer. See the `set_target_peer` method.
  var transfer_mode: int

  ## The MultiplayerPeer is disconnected.
  const CONNECTION_DISCONNECTED = 0

  ## The MultiplayerPeer is currently connecting to a server.
  const CONNECTION_CONNECTING = 1

  ## This MultiplayerPeer is connected.
  const CONNECTION_CONNECTED = 2

  ## Packets are sent to all connected peers.
  const TARGET_PEER_BROADCAST = 0

  ## Packets are sent to the remote peer acting as server.
  const TARGET_PEER_SERVER = 1

  ## Packets are not acknowledged, no resend attempts are made for lost packets. Packets may arrive in any order. Potentially faster than `TRANSFER_MODE_UNRELIABLE_ORDERED`. Use for non-critical data, and always consider whether the order matters.
  const TRANSFER_MODE_UNRELIABLE = 0

  ## Packets are not acknowledged, no resend attempts are made for lost packets. Packets are received in the order they were sent in. Potentially faster than `TRANSFER_MODE_RELIABLE`. Use for non-critical data or data that would be outdated if received late due to resend attempt(s) anyway, for example movement and positional data.
  const TRANSFER_MODE_UNRELIABLE_ORDERED = 1

  ## Packets must be received and resend attempts should be made until the packets are acknowledged. Packets must be received in the order they were sent in. Most reliable transfer mode, but potentially the slowest due to the overhead. Use for critical data that must be transmitted and arrive in order, for example an ability being triggered or a chat message. Consider carefully if the information really is critical, and use sparingly.
  const TRANSFER_MODE_RELIABLE = 2
