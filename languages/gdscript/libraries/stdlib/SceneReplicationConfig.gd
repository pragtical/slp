## Configuration for properties to synchronize with a `MultiplayerSynchronizer`.
class SceneReplicationConfig extends Resource:

  ## Adds the property identified by the given `path` to the list of the properties being synchronized, optionally passing an `index`.
  func add_property(path: NodePath, index: int = -1) -> void: pass

  ## Returns a list of synchronized property `NodePath`s.
  func get_properties() -> NodePath[]: pass

  ## Returns `true` if the given `path` is configured for synchronization.
  func has_property(path: NodePath) -> bool: pass

  ## Finds the index of the given `path`.
  func property_get_index(path: NodePath) -> int: pass

  ## Returns the replication mode for the property identified by the given `path`.
  func property_get_replication_mode(path: NodePath) -> int: pass

  ## Returns `true` if the property identified by the given `path` is configured to be synchronized on spawn.
  func property_get_spawn(path: NodePath) -> bool: pass

  ## Returns `true` if the property identified by the given `path` is configured to be synchronized on process.
  func property_get_sync(path: NodePath) -> bool: pass

  ## Returns `true` if the property identified by the given `path` is configured to be reliably synchronized when changes are detected on process.
  func property_get_watch(path: NodePath) -> bool: pass

  ## Sets the synchronization mode for the property identified by the given `path`.
  func property_set_replication_mode(path: NodePath, mode: int) -> void: pass

  ## Sets whether the property identified by the given `path` is configured to be synchronized on spawn.
  func property_set_spawn(path: NodePath, enabled: bool) -> void: pass

  ## Sets whether the property identified by the given `path` is configured to be synchronized on process.
  func property_set_sync(path: NodePath, enabled: bool) -> void: pass

  ## Sets whether the property identified by the given `path` is configured to be reliably synchronized when changes are detected on process.
  func property_set_watch(path: NodePath, enabled: bool) -> void: pass

  ## Removes the property identified by the given `path` from the configuration.
  func remove_property(path: NodePath) -> void: pass

  ## Do not keep the given property synchronized.
  const REPLICATION_MODE_NEVER = 0

  ## Replicate the given property on process by constantly sending updates using unreliable transfer mode.
  const REPLICATION_MODE_ALWAYS = 1

  ## Replicate the given property on process by sending updates using reliable transfer mode when its value changes.
  const REPLICATION_MODE_ON_CHANGE = 2
