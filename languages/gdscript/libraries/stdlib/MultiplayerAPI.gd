## High-level multiplayer API interface.
class MultiplayerAPI extends RefCounted:

  ## Returns a new instance of the default MultiplayerAPI.
  static func create_default_interface() -> MultiplayerAPI: pass

  ## Returns the default MultiplayerAPI implementation class name. This is usually `"SceneMultiplayer"` when `SceneMultiplayer` is available. See `set_default_interface`.
  static func get_default_interface() -> StringName: pass

  ## Returns the peer IDs of all connected peers of this MultiplayerAPI's `multiplayer_peer`.
  func get_peers() -> PackedInt32Array: pass

  ## Returns the sender's peer ID for the RPC currently being executed.
  func get_remote_sender_id() -> int: pass

  ## Returns the unique peer ID of this MultiplayerAPI's `multiplayer_peer`.
  func get_unique_id() -> int: pass

  ## Returns `true` if there is a `multiplayer_peer` set.
  func has_multiplayer_peer() -> bool: pass

  ## Returns `true` if this MultiplayerAPI's `multiplayer_peer` is valid and in server mode (listening for connections).
  func is_server() -> bool: pass

  ## Notifies the MultiplayerAPI of a new `configuration` for the given `object`. This method is used internally by `SceneTree` to configure the root path for this MultiplayerAPI (passing `null` and a valid `NodePath` as `configuration`). This method can be further used by MultiplayerAPI implementations to provide additional features, refer to specific implementation (e.g. `SceneMultiplayer`) for details on how they use it.
  func object_configuration_add(object: Object, configuration: Variant) -> int: pass

  ## Notifies the MultiplayerAPI to remove a `configuration` for the given `object`. This method is used internally by `SceneTree` to configure the root path for this MultiplayerAPI (passing `null` and an empty `NodePath` as `configuration`). This method can be further used by MultiplayerAPI implementations to provide additional features, refer to specific implementation (e.g. `SceneMultiplayer`) for details on how they use it.
  func object_configuration_remove(object: Object, configuration: Variant) -> int: pass

  ## Method used for polling the MultiplayerAPI. You only need to worry about this if you set `SceneTree.multiplayer_poll` to `false`. By default, `SceneTree` will poll its MultiplayerAPI(s) for you.
  func poll() -> int: pass

  ## Sends an RPC to the target `peer`. The given `method` will be called on the remote `object` with the provided `arguments`. The RPC may also be called locally depending on the implementation and RPC configuration. See `Node.rpc` and `Node.rpc_config`.
  func rpc(peer: int, object: Object, method: StringName, arguments: Array = []) -> int: pass

  ## Sets the default MultiplayerAPI implementation class. This method can be used by modules and extensions to configure which implementation will be used by `SceneTree` when the engine starts.
  static func set_default_interface(interface_name: StringName) -> void: pass

  ## Emitted when this MultiplayerAPI's `multiplayer_peer` successfully connected to a server. Only emitted on clients.
  signal connected_to_server()

  ## Emitted when this MultiplayerAPI's `multiplayer_peer` fails to establish a connection to a server. Only emitted on clients.
  signal connection_failed()

  ## Emitted when this MultiplayerAPI's `multiplayer_peer` connects with a new peer. ID is the peer ID of the new peer. Clients get notified when other clients connect to the same server. Upon connecting to a server, a client also receives this signal for the server (with ID being 1).
  signal peer_connected(id: int)

  ## Emitted when this MultiplayerAPI's `multiplayer_peer` disconnects from a peer. Clients get notified when other clients disconnect from the same server.
  signal peer_disconnected(id: int)

  ## Emitted when this MultiplayerAPI's `multiplayer_peer` disconnects from server. Only emitted on clients.
  signal server_disconnected()

  ## The peer object to handle the RPC system (effectively enabling networking when set). Depending on the peer itself, the MultiplayerAPI will become a network server (check with `is_server`) and will set root node's network mode to authority, or it will become a regular client peer. All child nodes are set to inherit the network mode by default. Handling of networking-related events (connection, disconnection, new clients) is done by connecting to MultiplayerAPI's signals.
  var multiplayer_peer: MultiplayerPeer

  ## Used with `Node.rpc_config` to disable a method or property for all RPC calls, making it unavailable. Default for all methods.
  const RPC_MODE_DISABLED = 0

  ## Used with `Node.rpc_config` to set a method to be callable remotely by any peer. Analogous to the `@rpc("any_peer")` annotation. Calls are accepted from all remote peers, no matter if they are node's authority or not.
  const RPC_MODE_ANY_PEER = 1

  ## Used with `Node.rpc_config` to set a method to be callable remotely only by the current multiplayer authority (which is the server by default). Analogous to the `@rpc("authority")` annotation. See `Node.set_multiplayer_authority`.
  const RPC_MODE_AUTHORITY = 2
