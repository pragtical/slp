## Rotation based intersection of two circles inverse kinematics solver.
class TwoBoneIK3D extends IKModifier3D:

  ## Returns the end bone index.
  func get_end_bone(index: int) -> int: pass

  ## Returns the end bone's tail direction when `is_end_bone_extended` is `true`.
  func get_end_bone_direction(index: int) -> int: pass

  ## Returns the end bone tail length of the bone chain when `is_end_bone_extended` is `true`.
  func get_end_bone_length(index: int) -> float: pass

  ## Returns the end bone name.
  func get_end_bone_name(index: int) -> String: pass

  ## Returns the middle bone index.
  func get_middle_bone(index: int) -> int: pass

  ## Returns the middle bone name.
  func get_middle_bone_name(index: int) -> String: pass

  ## Returns the pole direction.
  func get_pole_direction(index: int) -> int: pass

  ## Returns the pole direction vector.
  func get_pole_direction_vector(index: int) -> Vector3: pass

  ## Returns the pole target node that constructs a plane which the joints are all on and the pole is trying to direct.
  func get_pole_node(index: int) -> NodePath: pass

  ## Returns the root bone index.
  func get_root_bone(index: int) -> int: pass

  ## Returns the root bone name.
  func get_root_bone_name(index: int) -> String: pass

  ## Returns the target node that the end bone is trying to reach.
  func get_target_node(index: int) -> NodePath: pass

  ## Returns `true` if the end bone is extended to have a tail.
  func is_end_bone_extended(index: int) -> bool: pass

  ## Returns `true` if the end bone is extended from the middle bone as a virtual bone.
  func is_using_virtual_end(index: int) -> bool: pass

  ## Sets the end bone index.
  func set_end_bone(index: int, bone: int) -> void: pass

  ## Sets the end bone tail direction when `is_end_bone_extended` is `true`.
  func set_end_bone_direction(index: int, bone_direction: int) -> void: pass

  ## Sets the end bone tail length when `is_end_bone_extended` is `true`.
  func set_end_bone_length(index: int, length: float) -> void: pass

  ## Sets the end bone name.
  func set_end_bone_name(index: int, bone_name: String) -> void: pass

  ## If `enabled` is `true`, the end bone is extended to have a tail.
  func set_extend_end_bone(index: int, enabled: bool) -> void: pass

  ## Sets the middle bone index.
  func set_middle_bone(index: int, bone: int) -> void: pass

  ## Sets the middle bone name.
  func set_middle_bone_name(index: int, bone_name: String) -> void: pass

  ## Sets the pole direction.
  func set_pole_direction(index: int, direction: int) -> void: pass

  ## Sets the pole direction vector.
  func set_pole_direction_vector(index: int, vector: Vector3) -> void: pass

  ## Sets the pole target node that constructs a plane which the joints are all on and the pole is trying to direct.
  func set_pole_node(index: int, pole_node: NodePath) -> void: pass

  ## Sets the root bone index.
  func set_root_bone(index: int, bone: int) -> void: pass

  ## Sets the root bone name.
  func set_root_bone_name(index: int, bone_name: String) -> void: pass

  ## Sets the target node that the end bone is trying to reach.
  func set_target_node(index: int, target_node: NodePath) -> void: pass

  ## If `enabled` is `true`, the end bone is extended from the middle bone as a virtual bone.
  func set_use_virtual_end(index: int, enabled: bool) -> void: pass

  ## The number of settings.
  var setting_count: int
