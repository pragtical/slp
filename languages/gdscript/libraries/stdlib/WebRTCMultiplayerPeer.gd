## A simple interface to create a peer-to-peer mesh network composed of `WebRTCPeerConnection` that is compatible with the `MultiplayerAPI`.
class WebRTCMultiplayerPeer extends MultiplayerPeer:

  ## Add a new peer to the mesh with the given `peer_id`. The `WebRTCPeerConnection` must be in state `WebRTCPeerConnection.STATE_NEW`.
  func add_peer(peer: WebRTCPeerConnection, peer_id: int, unreliable_lifetime: int = 1) -> int: pass

  ## Initialize the multiplayer peer as a client with the given `peer_id` (must be between 2 and 2147483647). In this mode, you should only call `add_peer` once and with `peer_id` of `1`. This mode enables `MultiplayerPeer.is_server_relay_supported`, allowing the upper `MultiplayerAPI` layer to perform peer exchange and packet relaying.
  func create_client(peer_id: int, channels_config: Array = []) -> int: pass

  ## Initialize the multiplayer peer as a mesh (i.e. all peers connect to each other) with the given `peer_id` (must be between 1 and 2147483647).
  func create_mesh(peer_id: int, channels_config: Array = []) -> int: pass

  ## Initialize the multiplayer peer as a server (with unique ID of `1`). This mode enables `MultiplayerPeer.is_server_relay_supported`, allowing the upper `MultiplayerAPI` layer to perform peer exchange and packet relaying.
  func create_server(channels_config: Array = []) -> int: pass

  ## Returns a dictionary representation of the peer with given `peer_id` with three keys. `"connection"` containing the `WebRTCPeerConnection` to this peer, `"channels"` an array of three `WebRTCDataChannel`, and `"connected"` a boolean representing if the peer connection is currently connected (all three channels are open).
  func get_peer(peer_id: int) -> Dictionary: pass

  ## Returns a dictionary which keys are the peer ids and values the peer representation as in `get_peer`.
  func get_peers() -> Dictionary: pass

  ## Returns `true` if the given `peer_id` is in the peers map (it might not be connected though).
  func has_peer(peer_id: int) -> bool: pass

  ## Remove the peer with given `peer_id` from the mesh. If the peer was connected, and `MultiplayerPeer.peer_connected` was emitted for it, then `MultiplayerPeer.peer_disconnected` will be emitted.
  func remove_peer(peer_id: int) -> void: pass
