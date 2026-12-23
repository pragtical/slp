## A `SkeletonModifier3D` that apply transform to the bone which copied from reference.
class CopyTransformModifier3D extends BoneConstraint3D:

  ## Returns the axis flags of the setting at `index`.
  func get_axis_flags(index: int) -> int: pass

  ## Returns the copy flags of the setting at `index`.
  func get_copy_flags(index: int) -> int: pass

  ## Returns the invert flags of the setting at `index`.
  func get_invert_flags(index: int) -> int: pass

  ## Returns `true` if the additive option is enabled in the setting at `index`.
  func is_additive(index: int) -> bool: pass

  ## Returns `true` if the enable flags has the flag for the X-axis in the setting at `index`. See also `set_axis_flags`.
  func is_axis_x_enabled(index: int) -> bool: pass

  ## Returns `true` if the invert flags has the flag for the X-axis in the setting at `index`. See also `set_invert_flags`.
  func is_axis_x_inverted(index: int) -> bool: pass

  ## Returns `true` if the enable flags has the flag for the Y-axis in the setting at `index`. See also `set_axis_flags`.
  func is_axis_y_enabled(index: int) -> bool: pass

  ## Returns `true` if the invert flags has the flag for the Y-axis in the setting at `index`. See also `set_invert_flags`.
  func is_axis_y_inverted(index: int) -> bool: pass

  ## Returns `true` if the enable flags has the flag for the Z-axis in the setting at `index`. See also `set_axis_flags`.
  func is_axis_z_enabled(index: int) -> bool: pass

  ## Returns `true` if the invert flags has the flag for the Z-axis in the setting at `index`. See also `set_invert_flags`.
  func is_axis_z_inverted(index: int) -> bool: pass

  ## Returns `true` if the global option is enabled in the setting at `index`.
  func is_global(index: int) -> bool: pass

  ## Returns `true` if the copy flags has the flag for the position in the setting at `index`. See also `set_copy_flags`.
  func is_position_copying(index: int) -> bool: pass

  ## Returns `true` if the relative option is enabled in the setting at `index`.
  func is_relative(index: int) -> bool: pass

  ## Returns `true` if the copy flags has the flag for the rotation in the setting at `index`. See also `set_copy_flags`.
  func is_rotation_copying(index: int) -> bool: pass

  ## Returns `true` if the copy flags has the flag for the scale in the setting at `index`. See also `set_copy_flags`.
  func is_scale_copying(index: int) -> bool: pass

  ## Sets additive option in the setting at `index` to `enabled`. This mainly affects the process of applying transform to the `BoneConstraint3D.set_apply_bone`.
  func set_additive(index: int, enabled: bool) -> void: pass

  ## Sets the flags to copy axes. If the flag is valid, the axis is copied.
  func set_axis_flags(index: int, axis_flags: int) -> void: pass

  ## If `enabled` is `true`, the X-axis will be copied.
  func set_axis_x_enabled(index: int, enabled: bool) -> void: pass

  ## If `enabled` is `true`, the X-axis will be inverted.
  func set_axis_x_inverted(index: int, enabled: bool) -> void: pass

  ## If `enabled` is `true`, the Y-axis will be copied.
  func set_axis_y_enabled(index: int, enabled: bool) -> void: pass

  ## If `enabled` is `true`, the Y-axis will be inverted.
  func set_axis_y_inverted(index: int, enabled: bool) -> void: pass

  ## If `enabled` is `true`, the Z-axis will be copied.
  func set_axis_z_enabled(index: int, enabled: bool) -> void: pass

  ## If `enabled` is `true`, the Z-axis will be inverted.
  func set_axis_z_inverted(index: int, enabled: bool) -> void: pass

  ## Sets the flags to process the transform operations. If the flag is valid, the transform operation is processed.
  func set_copy_flags(index: int, copy_flags: int) -> void: pass

  ## If `enabled` is `true`, the position will be copied.
  func set_copy_position(index: int, enabled: bool) -> void: pass

  ## If `enabled` is `true`, the rotation will be copied.
  func set_copy_rotation(index: int, enabled: bool) -> void: pass

  ## If `enabled` is `true`, the scale will be copied.
  func set_copy_scale(index: int, enabled: bool) -> void: pass

  ## Sets the global option in the setting at `index` to `enabled`.
  func set_global(index: int, enabled: bool) -> void: pass

  ## Sets the flags to inverte axes. If the flag is valid, the axis is copied.
  func set_invert_flags(index: int, axis_flags: int) -> void: pass

  ## Sets relative option in the setting at `index` to `enabled`.
  func set_relative(index: int, enabled: bool) -> void: pass

  ## The number of settings in the modifier.
  var setting_count: int

  ## If set, allows to copy the position.
  const TRANSFORM_FLAG_POSITION = 1

  ## If set, allows to copy the rotation.
  const TRANSFORM_FLAG_ROTATION = 2

  ## If set, allows to copy the scale.
  const TRANSFORM_FLAG_SCALE = 4

  ## If set, allows to copy the position/rotation/scale.
  const TRANSFORM_FLAG_ALL = 7

  ## If set, allows to process the X-axis.
  const AXIS_FLAG_X = 1

  ## If set, allows to process the Y-axis.
  const AXIS_FLAG_Y = 2

  ## If set, allows to process the Z-axis.
  const AXIS_FLAG_Z = 4

  ## If set, allows to process the all axes.
  const AXIS_FLAG_ALL = 7
