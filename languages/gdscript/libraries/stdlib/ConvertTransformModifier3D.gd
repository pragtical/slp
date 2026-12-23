## A `SkeletonModifier3D` that apply transform to the bone which converted from reference.
class ConvertTransformModifier3D extends BoneConstraint3D:

  ## Returns the axis of the remapping destination transform.
  func get_apply_axis(index: int) -> int: pass

  ## Returns the maximum value of the remapping destination range.
  func get_apply_range_max(index: int) -> float: pass

  ## Returns the minimum value of the remapping destination range.
  func get_apply_range_min(index: int) -> float: pass

  ## Returns the operation of the remapping destination transform.
  func get_apply_transform_mode(index: int) -> int: pass

  ## Returns the axis of the remapping source transform.
  func get_reference_axis(index: int) -> int: pass

  ## Returns the maximum value of the remapping source range.
  func get_reference_range_max(index: int) -> float: pass

  ## Returns the minimum value of the remapping source range.
  func get_reference_range_min(index: int) -> float: pass

  ## Returns the operation of the remapping source transform.
  func get_reference_transform_mode(index: int) -> int: pass

  ## Returns `true` if the additive option is enabled in the setting at `index`.
  func is_additive(index: int) -> bool: pass

  ## Returns `true` if the global option is enabled in the setting at `index`.
  func is_global(index: int) -> bool: pass

  ## Returns `true` if the relative option is enabled in the setting at `index`.
  func is_relative(index: int) -> bool: pass

  ## Sets additive option in the setting at `index` to `enabled`. This mainly affects the process of applying transform to the `BoneConstraint3D.set_apply_bone`.
  func set_additive(index: int, enabled: bool) -> void: pass

  ## Sets the axis of the remapping destination transform.
  func set_apply_axis(index: int, axis: int) -> void: pass

  ## Sets the maximum value of the remapping destination range.
  func set_apply_range_max(index: int, range_max: float) -> void: pass

  ## Sets the minimum value of the remapping destination range.
  func set_apply_range_min(index: int, range_min: float) -> void: pass

  ## Sets the operation of the remapping destination transform.
  func set_apply_transform_mode(index: int, transform_mode: int) -> void: pass

  ## Sets the global option in the setting at `index` to `enabled`.
  func set_global(index: int, enabled: bool) -> void: pass

  ## Sets the axis of the remapping source transform.
  func set_reference_axis(index: int, axis: int) -> void: pass

  ## Sets the maximum value of the remapping source range.
  func set_reference_range_max(index: int, range_max: float) -> void: pass

  ## Sets the minimum value of the remapping source range.
  func set_reference_range_min(index: int, range_min: float) -> void: pass

  ## Sets the operation of the remapping source transform.
  func set_reference_transform_mode(index: int, transform_mode: int) -> void: pass

  ## Sets relative option in the setting at `index` to `enabled`.
  func set_relative(index: int, enabled: bool) -> void: pass

  ## The number of settings in the modifier.
  var setting_count: int

  ## Convert with position. Transfer the difference.
  const TRANSFORM_MODE_POSITION = 0

  ## Convert with rotation. The angle is the roll for the specified axis.
  const TRANSFORM_MODE_ROTATION = 1

  ## Convert with scale. Transfers the ratio, not the difference.
  const TRANSFORM_MODE_SCALE = 2
