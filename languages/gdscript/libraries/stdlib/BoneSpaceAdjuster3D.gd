## Inputs a scale and converts it to the position of a child bone.
class BoneSpaceAdjuster3D extends SkeletonModifier3D:

  ## Clears all settings.
  func clear_setting() -> void: pass

  ## Returns the scaled bone of the setting at `index`.
  func get_bone(index: int) -> int: pass

  ## Returns the scaled bone name of the setting at `index`.
  func get_bone_name(index: int) -> StringName: pass

  ## Returns the scale of the setting at `index`.
  func get_bone_scale(index: int) -> Vector3: pass

  ## Returns whether to use the `skin_scale` property of a `Skeleton3D`'s bone of the setting at `index`.
  func is_using_bone_skin_scale(index: int) -> bool: pass

  ## Sets the scaled bone of the setting at `index`.
  func set_bone(index: int, bone: int) -> void: pass

  ## Sets the scaled bone name of the setting at `index`.
  func set_bone_name(index: int, bone_name: StringName) -> void: pass

  ## When `is_using_bone_skin_scale` returns `false`, sets the scale of the setting at `index`.
  func set_bone_scale(index: int, scale: Vector3) -> void: pass

  ## Sets whether to use the `skin_scale` property of a `Skeleton3D`'s bone of the setting at `index`.
  func set_use_bone_skin_scale(index: int, enabled: bool) -> void: pass

  ## The number of settings in the modifier.
  var setting_size: int

  ## If `true`, this modifier processes all bones for which `Skeleton3D.get_bone_skin_scale` is not `Vector3(1, 1, 1)`.
  var use_bone_skin_scale_for_all_bones: bool
