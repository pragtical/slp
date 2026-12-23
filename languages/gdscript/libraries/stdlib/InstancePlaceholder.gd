## Placeholder for the root `Node` of a `PackedScene`.
class InstancePlaceholder extends Node:

  ## Call this method to actually load in the node. The created node will be placed as a sibling above the `InstancePlaceholder` in the scene tree. The `Node`'s reference is also returned for convenience.
  func create_instance(replace: bool = false, custom_scene: PackedScene = null) -> Node: pass

  ## Gets the path to the `PackedScene` resource file that is loaded by default when calling `create_instance`. Not thread-safe. Use `Object.call_deferred` if calling from a thread.
  func get_instance_path() -> String: pass

  ## Returns the list of properties that will be applied to the node when `create_instance` is called.
  func get_stored_values(with_order: bool = false) -> Dictionary: pass
