## Synchronizes properties from the multiplayer authority to the remote peers.
class MultiplayerSynchronizer extends Node:

  ## Adds a peer visibility filter for this synchronizer.
  func add_visibility_filter(filter: Callable) -> void: pass

  ## Queries the current visibility for peer `peer`.
  func get_visibility_for(peer: int) -> bool: pass

  ## Removes a peer visibility filter from this synchronizer.
  func remove_visibility_filter(filter: Callable) -> void: pass

  ## Sets the visibility of `peer` to `visible`. If `peer` is `0`, the value of `public_visibility` will be updated instead.
  func set_visibility_for(peer: int, visible: bool) -> void: pass

  ## Updates the visibility of `for_peer` according to visibility filters. If `for_peer` is `0` (the default), all peers' visibilties are updated.
  func update_visibility(for_peer: int = 0) -> void: pass

  ## Emitted when a new delta synchronization state is received by this synchronizer after the properties have been updated.
  signal delta_synchronized()

  ## Emitted when a new synchronization state is received by this synchronizer after the properties have been updated.
  signal synchronized()

  ## Emitted when visibility of `for_peer` is updated. See `update_visibility`.
  signal visibility_changed(for_peer: int)

  ## Time interval between delta synchronizations. Used when the replication is set to `SceneReplicationConfig.REPLICATION_MODE_ON_CHANGE`. If set to `0.0` (the default), delta synchronizations happen every network process frame.
  var delta_interval: float

  ## Whether synchronization should be visible to all peers by default. See `set_visibility_for` and `add_visibility_filter` for ways of configuring fine-grained visibility options.
  var public_visibility: bool

  ## Resource containing which properties to synchronize.
  var replication_config: SceneReplicationConfig

  ## Time interval between synchronizations. Used when the replication is set to `SceneReplicationConfig.REPLICATION_MODE_ALWAYS`. If set to `0.0` (the default), synchronizations happen every network process frame.
  var replication_interval: float

  ## Node path that replicated properties are relative to.
  var root_path: NodePath

  ## Specifies when visibility filters are updated.
  var visibility_update_mode: int

  ## Visibility filters are updated during process frames (see `Node.NOTIFICATION_INTERNAL_PROCESS`).
  const VISIBILITY_PROCESS_IDLE = 0

  ## Visibility filters are updated during physics frames (see `Node.NOTIFICATION_INTERNAL_PHYSICS_PROCESS`).
  const VISIBILITY_PROCESS_PHYSICS = 1

  ## Visibility filters are not updated automatically, and must be updated manually by calling `update_visibility`.
  const VISIBILITY_PROCESS_NONE = 2
