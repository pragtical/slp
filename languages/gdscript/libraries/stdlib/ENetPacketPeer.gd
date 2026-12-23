## A wrapper class for an [url=http://enet.bespin.org/group__peer.html]ENetPeer[/url].
class ENetPacketPeer extends PacketPeer:

  ## Returns the number of channels allocated for communication with peer.
  func get_channels() -> int: pass

  ## Returns the ENet flags of the next packet in the received queue. See `FLAG_*` constants for available packet flags. Note that not all flags are replicated from the sending peer to the receiving peer.
  func get_packet_flags() -> int: pass

  ## Returns the IP address of this peer.
  func get_remote_address() -> String: pass

  ## Returns the remote port of this peer.
  func get_remote_port() -> int: pass

  ## Returns the current peer state.
  func get_state() -> int: pass

  ## Returns the requested `statistic` for this peer.
  func get_statistic(statistic: int) -> float: pass

  ## Returns `true` if the peer is currently active (i.e. the associated `ENetConnection` is still valid).
  func is_active() -> bool: pass

  ## Request a disconnection from a peer. An `ENetConnection.EVENT_DISCONNECT` will be generated during `ENetConnection.service` once the disconnection is complete.
  func peer_disconnect(data: int = 0) -> void: pass

  ## Request a disconnection from a peer, but only after all queued outgoing packets are sent. An `ENetConnection.EVENT_DISCONNECT` will be generated during `ENetConnection.service` once the disconnection is complete.
  func peer_disconnect_later(data: int = 0) -> void: pass

  ## Force an immediate disconnection from a peer. No `ENetConnection.EVENT_DISCONNECT` will be generated. The foreign peer is not guaranteed to receive the disconnect notification, and is reset immediately upon return from this function.
  func peer_disconnect_now(data: int = 0) -> void: pass

  ## Sends a ping request to a peer. ENet automatically pings all connected peers at regular intervals, however, this function may be called to ensure more frequent ping requests.
  func ping() -> void: pass

  ## Sets the `ping_interval` in milliseconds at which pings will be sent to a peer. Pings are used both to monitor the liveness of the connection and also to dynamically adjust the throttle during periods of low traffic so that the throttle has reasonable responsiveness during traffic spikes. The default ping interval is `500` milliseconds.
  func ping_interval(ping_interval: int) -> void: pass

  ## Forcefully disconnects a peer. The foreign host represented by the peer is not notified of the disconnection and will timeout on its connection to the local host.
  func reset() -> void: pass

  ## Queues a `packet` to be sent over the specified `channel`. See `FLAG_*` constants for available packet flags.
  func send(channel: int, packet: PackedByteArray, flags: int) -> int: pass

  ## Sets the timeout parameters for a peer. The timeout parameters control how and when a peer will timeout from a failure to acknowledge reliable traffic. Timeout values are expressed in milliseconds.
  func set_timeout(timeout: int, timeout_min: int, timeout_max: int) -> void: pass

  ## Configures throttle parameter for a peer.
  func throttle_configure(interval: int, acceleration: int, deceleration: int) -> void: pass

  ## The peer is disconnected.
  const STATE_DISCONNECTED = 0

  ## The peer is currently attempting to connect.
  const STATE_CONNECTING = 1

  ## The peer has acknowledged the connection request.
  const STATE_ACKNOWLEDGING_CONNECT = 2

  ## The peer is currently connecting.
  const STATE_CONNECTION_PENDING = 3

  ## The peer has successfully connected, but is not ready to communicate with yet (`STATE_CONNECTED`).
  const STATE_CONNECTION_SUCCEEDED = 4

  ## The peer is currently connected and ready to communicate with.
  const STATE_CONNECTED = 5

  ## The peer is expected to disconnect after it has no more outgoing packets to send.
  const STATE_DISCONNECT_LATER = 6

  ## The peer is currently disconnecting.
  const STATE_DISCONNECTING = 7

  ## The peer has acknowledged the disconnection request.
  const STATE_ACKNOWLEDGING_DISCONNECT = 8

  ## The peer has lost connection, but is not considered truly disconnected (as the peer didn't acknowledge the disconnection request).
  const STATE_ZOMBIE = 9

  ## Mean packet loss of reliable packets as a ratio with respect to the `PACKET_LOSS_SCALE`.
  const PEER_PACKET_LOSS = 0

  ## Packet loss variance.
  const PEER_PACKET_LOSS_VARIANCE = 1

  ## The time at which packet loss statistics were last updated (in milliseconds since the connection started). The interval for packet loss statistics updates is 10 seconds, and at least one packet must have been sent since the last statistics update.
  const PEER_PACKET_LOSS_EPOCH = 2

  ## Mean packet round trip time for reliable packets.
  const PEER_ROUND_TRIP_TIME = 3

  ## Variance of the mean round trip time.
  const PEER_ROUND_TRIP_TIME_VARIANCE = 4

  ## Last recorded round trip time for a reliable packet.
  const PEER_LAST_ROUND_TRIP_TIME = 5

  ## Variance of the last trip time recorded.
  const PEER_LAST_ROUND_TRIP_TIME_VARIANCE = 6

  ## The peer's current throttle status.
  const PEER_PACKET_THROTTLE = 7

  ## The maximum number of unreliable packets that should not be dropped. This value is always greater than or equal to `1`. The initial value is equal to `PACKET_THROTTLE_SCALE`.
  const PEER_PACKET_THROTTLE_LIMIT = 8

  ## Internal value used to increment the packet throttle counter. The value is hardcoded to `7` and cannot be changed. You probably want to look at `PEER_PACKET_THROTTLE_ACCELERATION` instead.
  const PEER_PACKET_THROTTLE_COUNTER = 9

  ## The time at which throttle statistics were last updated (in milliseconds since the connection started). The interval for throttle statistics updates is `PEER_PACKET_THROTTLE_INTERVAL`.
  const PEER_PACKET_THROTTLE_EPOCH = 10

  ## The throttle's acceleration factor. Higher values will make ENet adapt to fluctuating network conditions faster, causing unrelaible packets to be sent more often. The default value is `2`.
  const PEER_PACKET_THROTTLE_ACCELERATION = 11

  ## The throttle's deceleration factor. Higher values will make ENet adapt to fluctuating network conditions faster, causing unrelaible packets to be sent less often. The default value is `2`.
  const PEER_PACKET_THROTTLE_DECELERATION = 12

  ## The interval over which the lowest mean round trip time should be measured for use by the throttle mechanism (in milliseconds). The default value is `5000`.
  const PEER_PACKET_THROTTLE_INTERVAL = 13

  ## The reference scale for packet loss. See `get_statistic` and `PEER_PACKET_LOSS`.
  const PACKET_LOSS_SCALE = 65536

  ## The reference value for throttle configuration. The default value is `32`. See `throttle_configure`.
  const PACKET_THROTTLE_SCALE = 32

  ## Mark the packet to be sent as reliable.
  const FLAG_RELIABLE = 1

  ## Mark the packet to be sent unsequenced (unreliable).
  const FLAG_UNSEQUENCED = 2

  ## Mark the packet to be sent unreliable even if the packet is too big and needs fragmentation (increasing the chance of it being dropped).
  const FLAG_UNRELIABLE_FRAGMENT = 8
