## A node that may modify a Skeleton3D's bones.
class SkeletonModifier3D extends Node3D:

  ## Override this virtual method to implement a custom skeleton modifier. You should do things like get the `Skeleton3D`'s current pose and apply the pose here.
  func _process_modification() -> void: pass

  ## Override this virtual method to implement a custom skeleton modifier. You should do things like get the `Skeleton3D`'s current pose and apply the pose here.
  func _process_modification_with_delta(delta: float) -> void: pass

  ## Called when the skeleton is changed.
  func _skeleton_changed(old_skeleton: Skeleton3D, new_skeleton: Skeleton3D) -> void: pass

  ## Called when bone names and indices need to be validated, such as when entering the scene tree or changing skeleton.
  func _validate_bone_names() -> void: pass

  ## Returns the parent `Skeleton3D` node if it exists. Otherwise, returns `null`.
  func get_skeleton() -> Skeleton3D: pass

  ## Notifies when the modification have been finished.
  signal modification_processed()

  ## If `true`, the `SkeletonModifier3D` will be processing.
  var active: bool

  ## Sets the influence of the modification.
  var influence: float

  ## Enumerated value for the +X axis.
  const BONE_AXIS_PLUS_X = 0

  ## Enumerated value for the -X axis.
  const BONE_AXIS_MINUS_X = 1

  ## Enumerated value for the +Y axis.
  const BONE_AXIS_PLUS_Y = 2

  ## Enumerated value for the -Y axis.
  const BONE_AXIS_MINUS_Y = 3

  ## Enumerated value for the +Z axis.
  const BONE_AXIS_PLUS_Z = 4

  ## Enumerated value for the -Z axis.
  const BONE_AXIS_MINUS_Z = 5

  ## Enumerated value for the +X axis.
  const BONE_DIRECTION_PLUS_X = 0

  ## Enumerated value for the -X axis.
  const BONE_DIRECTION_MINUS_X = 1

  ## Enumerated value for the +Y axis.
  const BONE_DIRECTION_PLUS_Y = 2

  ## Enumerated value for the -Y axis.
  const BONE_DIRECTION_MINUS_Y = 3

  ## Enumerated value for the +Z axis.
  const BONE_DIRECTION_PLUS_Z = 4

  ## Enumerated value for the -Z axis.
  const BONE_DIRECTION_MINUS_Z = 5

  ## Enumerated value for the axis from a parent bone to the child bone.
  const BONE_DIRECTION_FROM_PARENT = 6

  ## Enumerated value for the case when the axis is undefined.
  const SECONDARY_DIRECTION_NONE = 0

  ## Enumerated value for the +X axis.
  const SECONDARY_DIRECTION_PLUS_X = 1

  ## Enumerated value for the -X axis.
  const SECONDARY_DIRECTION_MINUS_X = 2

  ## Enumerated value for the +Y axis.
  const SECONDARY_DIRECTION_PLUS_Y = 3

  ## Enumerated value for the -Y axis.
  const SECONDARY_DIRECTION_MINUS_Y = 4

  ## Enumerated value for the +Z axis.
  const SECONDARY_DIRECTION_PLUS_Z = 5

  ## Enumerated value for the -Z axis.
  const SECONDARY_DIRECTION_MINUS_Z = 6

  ## Enumerated value for an optional axis.
  const SECONDARY_DIRECTION_CUSTOM = 7

  ## Enumerated value for the rotation of the X axis.
  const ROTATION_AXIS_X = 0

  ## Enumerated value for the rotation of the Y axis.
  const ROTATION_AXIS_Y = 1

  ## Enumerated value for the rotation of the Z axis.
  const ROTATION_AXIS_Z = 2

  ## Enumerated value for the unconstrained rotation.
  const ROTATION_AXIS_ALL = 3

  ## Enumerated value for an optional rotation axis.
  const ROTATION_AXIS_CUSTOM = 4
