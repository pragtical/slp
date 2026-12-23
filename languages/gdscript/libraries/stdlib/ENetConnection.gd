## A wrapper class for an [url=http://enet.bespin.org/group__host.html]ENetHost[/url].
class ENetConnection extends RefCounted:

  ## Adjusts the bandwidth limits of a host.
  func bandwidth_limit(in_bandwidth: int = 0, out_bandwidth: int = 0) -> void: pass

  ## Queues a `packet` to be sent to all peers associated with the host over the specified `channel`. See `ENetPacketPeer` `FLAG_*` constants for available packet flags.
  func broadcast(channel: int, packet: PackedByteArray, flags: int) -> void: pass

  ## Limits the maximum allowed channels of future incoming connections.
  func channel_limit(limit: int) -> void: pass

  ## Sets the compression method used for network packets. These have different tradeoffs of compression speed versus bandwidth, you may need to test which one works best for your use case if you use compression at all.
  func compress(mode: int) -> void: pass

  ## Initiates a connection to a foreign `address` using the specified `port` and allocating the requested `channels`. Optional `data` can be passed during connection in the form of a 32 bit integer.
  func connect_to_host(address: String, port: int, channels: int = 0, data: int = 0) -> ENetPacketPeer: pass

  ## Creates an ENetHost that allows up to `max_peers` connected peers, each allocating up to `max_channels` channels, optionally limiting bandwidth to `in_bandwidth` and `out_bandwidth` (if greater than zero).
  func create_host(max_peers: int = 32, max_channels: int = 0, in_bandwidth: int = 0, out_bandwidth: int = 0) -> int: pass

  ## Creates an ENetHost bound to the given `bind_address` and `bind_port` that allows up to `max_peers` connected peers, each allocating up to `max_channels` channels, optionally limiting bandwidth to `in_bandwidth` and `out_bandwidth` (if greater than zero).
  func create_host_bound(bind_address: String, bind_port: int, max_peers: int = 32, max_channels: int = 0, in_bandwidth: int = 0, out_bandwidth: int = 0) -> int: pass

  ## Destroys the host and all resources associated with it.
  func destroy() -> void: pass

  ## Configure this ENetHost to use the custom Godot extension allowing DTLS encryption for ENet clients. Call this before `connect_to_host` to have ENet connect using DTLS validating the server certificate against `hostname`. You can pass the optional `client_options` parameter to customize the trusted certification authorities, or disable the common name verification. See `TLSOptions.client` and `TLSOptions.client_unsafe`.
  func dtls_client_setup(hostname: String, client_options: TLSOptions = null) -> int: pass

  ## Configure this ENetHost to use the custom Godot extension allowing DTLS encryption for ENet servers. Call this right after `create_host_bound` to have ENet expect peers to connect using DTLS. See `TLSOptions.server`.
  func dtls_server_setup(server_options: TLSOptions) -> int: pass

  ## Sends any queued packets on the host specified to its designated peers.
  func flush() -> void: pass

  ## Returns the local port to which this peer is bound.
  func get_local_port() -> int: pass

  ## Returns the maximum number of channels allowed for connected peers.
  func get_max_channels() -> int: pass

  ## Returns the list of peers associated with this host.
  func get_peers() -> ENetPacketPeer[]: pass

  ## Returns and resets host statistics.
  func pop_statistic(statistic: int) -> float: pass

  ## Configures the DTLS server to automatically drop new connections.
  func refuse_new_connections(refuse: bool) -> void: pass

  ## Waits for events on this connection and shuttles packets between the host and its peers, with the given `timeout` (in milliseconds). The returned `Array` will have 4 elements. An `EventType`, the `ENetPacketPeer` which generated the event, the event associated data (if any), the event associated channel (if any). If the generated event is `EVENT_RECEIVE`, the received packet will be queued to the associated `ENetPacketPeer`.
  func service(timeout: int = 0) -> Array: pass

  ## Sends a `packet` toward a destination from the address and port currently bound by this ENetConnection instance.
  func socket_send(destination_address: String, destination_port: int, packet: PackedByteArray) -> void: pass

  ## No compression. This uses the most bandwidth, but has the upside of requiring the fewest CPU resources. This option may also be used to make network debugging using tools like Wireshark easier.
  const COMPRESS_NONE = 0

  ## ENet's built-in range encoding. Works well on small packets, but is not the most efficient algorithm on packets larger than 4 KB.
  const COMPRESS_RANGE_CODER = 1

  ## [url=https://fastlz.org/]FastLZ[/url] compression. This option uses less CPU resources compared to `COMPRESS_ZLIB`, at the expense of using more bandwidth.
  const COMPRESS_FASTLZ = 2

  ## [url=https://www.zlib.net/]Zlib[/url] compression. This option uses less bandwidth compared to `COMPRESS_FASTLZ`, at the expense of using more CPU resources.
  const COMPRESS_ZLIB = 3

  ## [url=https://facebook.github.io/zstd/]Zstandard[/url] compression. Note that this algorithm is not very efficient on packets smaller than 4 KB. Therefore, it's recommended to use other compression algorithms in most cases.
  const COMPRESS_ZSTD = 4

  ## An error occurred during `service`. You will likely need to `destroy` the host and recreate it.
  const EVENT_ERROR = -1

  ## No event occurred within the specified time limit.
  const EVENT_NONE = 0

  ## A connection request initiated by enet_host_connect has completed. The array will contain the peer which successfully connected.
  const EVENT_CONNECT = 1

  ## A peer has disconnected. This event is generated on a successful completion of a disconnect initiated by `ENetPacketPeer.peer_disconnect`, if a peer has timed out, or if a connection request initialized by `connect_to_host` has timed out. The array will contain the peer which disconnected. The data field contains user supplied data describing the disconnection, or 0, if none is available.
  const EVENT_DISCONNECT = 2

  ## A packet has been received from a peer. The array will contain the peer which sent the packet and the channel number upon which the packet was received. The received packet will be queued to the associated `ENetPacketPeer`.
  const EVENT_RECEIVE = 3

  ## Total data sent.
  const HOST_TOTAL_SENT_DATA = 0

  ## Total UDP packets sent.
  const HOST_TOTAL_SENT_PACKETS = 1

  ## Total data received.
  const HOST_TOTAL_RECEIVED_DATA = 2

  ## Total UDP packets received.
  const HOST_TOTAL_RECEIVED_PACKETS = 3
