## A modifier to transfer parent skeleton poses (or global poses) to child skeletons in model space with different rests.
class RetargetModifier3D extends SkeletonModifier3D:

  ## Returns `true` if `enable` has `TRANSFORM_FLAG_POSITION`.
  func is_position_enabled() -> bool: pass

  ## Returns `true` if `enable` has `TRANSFORM_FLAG_ROTATION`.
  func is_rotation_enabled() -> bool: pass

  ## Returns `true` if `enable` has `TRANSFORM_FLAG_SCALE`.
  func is_scale_enabled() -> bool: pass

  ## Sets `TRANSFORM_FLAG_POSITION` into `enable`.
  func set_position_enabled(enabled: bool) -> void: pass

  ## Sets `TRANSFORM_FLAG_ROTATION` into `enable`.
  func set_rotation_enabled(enabled: bool) -> void: pass

  ## Sets `TRANSFORM_FLAG_SCALE` into `enable`.
  func set_scale_enabled(enabled: bool) -> void: pass

  ## If `true`, copies `Skeleton3D.get_bone_skin_scale` of the source skeleton's bones to the child skeletons' mapped bones.
  var copy_bone_skin_scale: bool

  ## Flags to control the process of the transform elements individually when `use_global_pose` is disabled.
  var enable: int

  ## `SkeletonProfile` for retargeting bones with names matching the bone list.
  var profile: SkeletonProfile

  ## If `false`, in case the target skeleton has fewer bones than the source skeleton, the source bone parent's transform will be ignored.
  var use_global_pose: bool

  ## If set, allows to retarget the position.
  const TRANSFORM_FLAG_POSITION = 1

  ## If set, allows to retarget the rotation.
  const TRANSFORM_FLAG_ROTATION = 2

  ## If set, allows to retarget the scale.
  const TRANSFORM_FLAG_SCALE = 4

  ## If set, allows to retarget the position/rotation/scale.
  const TRANSFORM_FLAG_ALL = 7
