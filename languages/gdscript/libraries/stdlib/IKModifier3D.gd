## A node for inverse kinematics which may modify more than one bone.
class IKModifier3D extends SkeletonModifier3D:

  ## Clears all settings.
  func clear_settings() -> void: pass

  ## Returns the number of settings.
  func get_setting_count() -> int: pass

  ## Resets a state with respect to the current bone pose.
  func reset() -> void: pass

  ## Sets the number of settings.
  func set_setting_count(count: int) -> void: pass

  ## If `true`, the solver retrieves the bone axis from the bone pose every frame.
  var mutable_bone_axes: bool
