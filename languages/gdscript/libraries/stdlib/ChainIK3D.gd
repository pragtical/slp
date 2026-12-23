## A `SkeletonModifier3D` to apply inverse kinematics to bone chains containing an arbitrary number of bones.
class ChainIK3D extends IKModifier3D:

  ## Returns the end bone index of the bone chain.
  func get_end_bone(index: int) -> int: pass

  ## Returns the tail direction of the end bone of the bone chain when `is_end_bone_extended` is `true`.
  func get_end_bone_direction(index: int) -> int: pass

  ## Returns the end bone tail length of the bone chain when `is_end_bone_extended` is `true`.
  func get_end_bone_length(index: int) -> float: pass

  ## Returns the end bone name of the bone chain.
  func get_end_bone_name(index: int) -> String: pass

  ## Returns the bone index at `joint` in the bone chain's joint list.
  func get_joint_bone(index: int, joint: int) -> int: pass

  ## Returns the bone name at `joint` in the bone chain's joint list.
  func get_joint_bone_name(index: int, joint: int) -> String: pass

  ## Returns the joint count of the bone chain's joint list.
  func get_joint_count(index: int) -> int: pass

  ## Returns the root bone index of the bone chain.
  func get_root_bone(index: int) -> int: pass

  ## Returns the root bone name of the bone chain.
  func get_root_bone_name(index: int) -> String: pass

  ## Returns `true` if the end bone is extended to have a tail.
  func is_end_bone_extended(index: int) -> bool: pass

  ## Sets the end bone index of the bone chain.
  func set_end_bone(index: int, bone: int) -> void: pass

  ## Sets the end bone tail direction of the bone chain when `is_end_bone_extended` is `true`.
  func set_end_bone_direction(index: int, bone_direction: int) -> void: pass

  ## Sets the end bone tail length of the bone chain when `is_end_bone_extended` is `true`.
  func set_end_bone_length(index: int, length: float) -> void: pass

  ## Sets the end bone name of the bone chain.
  func set_end_bone_name(index: int, bone_name: String) -> void: pass

  ## If `enabled` is `true`, the end bone is extended to have a tail.
  func set_extend_end_bone(index: int, enabled: bool) -> void: pass

  ## Sets the root bone index of the bone chain.
  func set_root_bone(index: int, bone: int) -> void: pass

  ## Sets the root bone name of the bone chain.
  func set_root_bone_name(index: int, bone_name: String) -> void: pass
