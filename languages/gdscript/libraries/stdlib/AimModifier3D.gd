## The `AimModifier3D` rotates a bone to look at a reference bone.
class AimModifier3D extends BoneConstraint3D:

  ## Returns the forward axis of the bone.
  func get_forward_axis(index: int) -> int: pass

  ## Returns the axis of the first rotation. It is enabled only if `is_using_euler` is `true`.
  func get_primary_rotation_axis(index: int) -> int: pass

  ## Returns `true` if the relative option is enabled in the setting at `index`.
  func is_relative(index: int) -> bool: pass

  ## Returns `true` if it provides rotation with using euler.
  func is_using_euler(index: int) -> bool: pass

  ## Returns `true` if it provides rotation by two axes. It is enabled only if `is_using_euler` is `true`.
  func is_using_secondary_rotation(index: int) -> bool: pass

  ## Sets the forward axis of the bone.
  func set_forward_axis(index: int, axis: int) -> void: pass

  ## Sets the axis of the first rotation. It is enabled only if `is_using_euler` is `true`.
  func set_primary_rotation_axis(index: int, axis: int) -> void: pass

  ## Sets relative option in the setting at `index` to `enabled`.
  func set_relative(index: int, enabled: bool) -> void: pass

  ## If sets `enabled` to `true`, it provides rotation with using euler.
  func set_use_euler(index: int, enabled: bool) -> void: pass

  ## If sets `enabled` to `true`, it provides rotation by two axes. It is enabled only if `is_using_euler` is `true`.
  func set_use_secondary_rotation(index: int, enabled: bool) -> void: pass

  ## The number of settings in the modifier.
  var setting_count: int
