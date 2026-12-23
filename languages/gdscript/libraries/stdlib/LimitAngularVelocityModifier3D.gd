## Limit bone rotation angular velocity.
class LimitAngularVelocityModifier3D extends SkeletonModifier3D:

  ## Clear all chains.
  func clear_chains() -> void: pass

  ## Returns the end bone index of the bone chain.
  func get_end_bone(index: int) -> int: pass

  ## Returns the end bone name of the bone chain.
  func get_end_bone_name(index: int) -> String: pass

  ## Returns the root bone index of the bone chain.
  func get_root_bone(index: int) -> int: pass

  ## Returns the root bone name of the bone chain.
  func get_root_bone_name(index: int) -> String: pass

  ## Sets the reference pose for angle comparison to the current pose with the influence of constraints removed. This function is automatically triggered when joints change or upon activation.
  func reset() -> void: pass

  ## Sets the end bone index of the bone chain.
  func set_end_bone(index: int, bone: int) -> void: pass

  ## Sets the end bone name of the bone chain.
  func set_end_bone_name(index: int, bone_name: String) -> void: pass

  ## Sets the root bone index of the bone chain.
  func set_root_bone(index: int, bone: int) -> void: pass

  ## Sets the root bone name of the bone chain.
  func set_root_bone_name(index: int, bone_name: String) -> void: pass

  ## The number of chains.
  var chain_count: int

  ## If `true`, the modifier processes bones not included in the bone list.
  var exclude: bool

  ## The number of joints in the list which created by chains dynamically.
  var joint_count: int

  ## The maximum angular velocity per second.
  var max_angular_velocity: float
