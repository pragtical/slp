## A pre-parsed scene tree path.
class NodePath:

  ## Returns a copy of this node path with a colon character (`:`) prefixed, transforming it to a pure property path with no node names (relative to the current node).
  func get_as_property_path() -> NodePath: pass

  ## Returns all node names concatenated with a slash character (`/`) as a single `StringName`.
  func get_concatenated_names() -> StringName: pass

  ## Returns all property subnames concatenated with a colon character (`:`) as a single `StringName`.
  func get_concatenated_subnames() -> StringName: pass

  ## Returns the node name indicated by `idx`, starting from 0. If `idx` is out of bounds, an error is generated. See also `get_subname_count` and `get_name_count`.
  func get_name(idx: int) -> StringName: pass

  ## Returns the number of node names in the path. Property subnames are not included.
  func get_name_count() -> int: pass

  ## Returns the property name indicated by `idx`, starting from 0. If `idx` is out of bounds, an error is generated. See also `get_subname_count`.
  func get_subname(idx: int) -> StringName: pass

  ## Returns the number of property names ("subnames") in the path. Each subname in the node path is listed after a colon character (`:`).
  func get_subname_count() -> int: pass

  ## Returns the 32-bit hash value representing the node path's contents.
  func hash() -> int: pass

  ## Returns `true` if the node path is absolute. Unlike a relative path, an absolute path is represented by a leading slash character (`/`) and always begins from the `SceneTree`. It can be used to reliably access nodes from the root node (e.g. `"/root/Global"` if an autoload named "Global" exists).
  func is_absolute() -> bool: pass

  ## Returns `true` if the node path has been constructed from an empty `String` (`""`).
  func is_empty() -> bool: pass

  ## Returns the slice of the `NodePath`, from `begin` (inclusive) to `end` (exclusive), as a new `NodePath`.
  func slice(begin: int, end: int = 2147483647) -> NodePath: pass
