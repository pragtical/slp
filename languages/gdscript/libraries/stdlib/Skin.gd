## A list of inverse bind poses and corresponding bones.
class Skin extends Resource:

  ## Adds a bind pose matrix of `pose` and associated bone index `bone` to the bind pose list and increases the bind count by 1.
  func add_bind(bone: int, pose: Transform3D) -> void: pass

  ## Like `add_bind` but adds a bone `name` instead of a bone index.
  func add_named_bind(name: String, pose: Transform3D) -> void: pass

  ## Clears the bind pose list.
  func clear_binds() -> void: pass

  ## Returns the bone index associated with bind pose `bind_index`.
  func get_bind_bone(bind_index: int) -> int: pass

  ## Returns the length of the bind pose list.
  func get_bind_count() -> int: pass

  ## Returns the bone name associated with bind pose `bind_index`.
  func get_bind_name(bind_index: int) -> StringName: pass

  ## Returns the bind pose matrix at `bind_index`.
  func get_bind_pose(bind_index: int) -> Transform3D: pass

  ## Sets the bone index of bind pose `bind_index` to the given index `bone`.
  func set_bind_bone(bind_index: int, bone: int) -> void: pass

  ## Resizes the bind pose list to a length of `bind_count`.
  func set_bind_count(bind_count: int) -> void: pass

  ## Sets the name of the bone in bind pose `bind_index` to `name`.
  func set_bind_name(bind_index: int, name: StringName) -> void: pass

  ## Sets the bind pose `bind_index` with the given offset matrix `pose`.
  func set_bind_pose(bind_index: int, pose: Transform3D) -> void: pass
