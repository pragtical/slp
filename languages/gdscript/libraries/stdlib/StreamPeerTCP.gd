## A stream peer that handles TCP connections.
class StreamPeerTCP extends StreamPeerSocket:

  ## Opens the TCP socket, and binds it to the specified local address.
  func bind(port: int, host: String = "*") -> int: pass

  ## Connects to the specified `host:port` pair. A hostname will be resolved if valid. Returns `OK` on success.
  func connect_to_host(host: String, port: int) -> int: pass

  ## Returns the IP of this peer.
  func get_connected_host() -> String: pass

  ## Returns the port of this peer.
  func get_connected_port() -> int: pass

  ## Returns the local port to which this peer is bound.
  func get_local_port() -> int: pass

  ## If `enabled` is `true`, packets will be sent immediately. If `enabled` is `false` (the default), packet transfers will be delayed and combined using [url=https://en.wikipedia.org/wiki/Nagle%27s_algorithm]Nagle's algorithm[/url].
  func set_no_delay(enabled: bool) -> void: pass
