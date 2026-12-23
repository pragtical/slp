## The `LookAtModifier3D` rotates a bone to look at a target.
class LookAtModifier3D extends SkeletonModifier3D:

  ## Returns the remaining seconds of the time-based interpolation.
  func get_interpolation_remaining() -> float: pass

  ## Returns `true` if time-based interpolation is running. If `false`, it is equivalent to `get_interpolation_remaining` returning `0.0`.
  func is_interpolating() -> bool: pass

  ## Returns whether the target is within the angle limitations. It is useful for unsetting the `target_node` when the target is outside of the angle limitations.
  func is_target_within_limitation() -> bool: pass

  ## Index of the `bone_name` in the parent `Skeleton3D`.
  var bone: int

  ## The bone name of the `Skeleton3D` that the modification will operate on.
  var bone_name: String

  ## The duration of the time-based interpolation. Interpolation is triggered at the following cases:
  var duration: float

  ## The ease type of the time-based interpolation. See also `Tween.EaseType`.
  var ease_type: int

  ## The forward axis of the bone. This `SkeletonModifier3D` modifies the bone so that this axis points toward the `target_node`.
  var forward_axis: int

  ## Index of the `origin_bone_name` in the parent `Skeleton3D`.
  var origin_bone: int

  ## If `origin_from` is `ORIGIN_FROM_SPECIFIC_BONE`, the bone global pose position specified for this is used as origin.
  var origin_bone_name: String

  ## If `origin_from` is `ORIGIN_FROM_EXTERNAL_NODE`, the global position of the `Node3D` specified for this is used as origin.
  var origin_external_node: NodePath

  ## This value determines from what origin is retrieved for use in the calculation of the forward vector.
  var origin_from: int

  ## The offset of the bone pose origin. Matching the origins by offset is useful for cases where multiple bones must always face the same direction, such as the eyes.
  var origin_offset: Vector3

  ## If the target passes through too close to the origin than this value, time-based interpolation is used even if the target is within the angular limitations, to prevent the angular velocity from becoming too high.
  var origin_safe_margin: float

  ## The threshold to start damping for `primary_limit_angle`. It provides non-linear (b-spline) interpolation, let it feel more resistance the more it rotate to the edge limit. This is useful for simulating the limits of human motion.
  var primary_damp_threshold: float

  ## The limit angle of the primary rotation when `symmetry_limitation` is `true`, in radians.
  var primary_limit_angle: float

  ## The threshold to start damping for `primary_negative_limit_angle`.
  var primary_negative_damp_threshold: float

  ## The limit angle of negative side of the primary rotation when `symmetry_limitation` is `false`, in radians.
  var primary_negative_limit_angle: float

  ## The threshold to start damping for `primary_positive_limit_angle`.
  var primary_positive_damp_threshold: float

  ## The limit angle of positive side of the primary rotation when `symmetry_limitation` is `false`, in radians.
  var primary_positive_limit_angle: float

  ## The axis of the first rotation. This `SkeletonModifier3D` works by compositing the rotation by Euler angles to prevent to rotate the `forward_axis`.
  var primary_rotation_axis: int

  ## The relative option. If `true`, the rotation is applied relative to the pose. If `false`, the rotation is applied relative to the rest. It means to replace the current pose with the `LookAtModifier3D`'s result.
  var relative: bool

  ## The threshold to start damping for `secondary_limit_angle`.
  var secondary_damp_threshold: float

  ## The limit angle of the secondary rotation when `symmetry_limitation` is `true`, in radians.
  var secondary_limit_angle: float

  ## The threshold to start damping for `secondary_negative_limit_angle`.
  var secondary_negative_damp_threshold: float

  ## The limit angle of negative side of the secondary rotation when `symmetry_limitation` is `false`, in radians.
  var secondary_negative_limit_angle: float

  ## The threshold to start damping for `secondary_positive_limit_angle`.
  var secondary_positive_damp_threshold: float

  ## The limit angle of positive side of the secondary rotation when `symmetry_limitation` is `false`, in radians.
  var secondary_positive_limit_angle: float

  ## If `true`, the limitations are spread from the bone symmetrically.
  var symmetry_limitation: bool

  ## The `NodePath` to the node that is the target for the look at modification. This node is what the modification will rotate the bone to.
  var target_node: NodePath

  ## The transition type of the time-based interpolation. See also `Tween.TransitionType`.
  var transition_type: int

  ## If `true`, limits the amount of rotation. For example, this helps to prevent a character's neck from rotating 360 degrees.
  var use_angle_limitation: bool

  ## If `true`, the angle limitation and the rotation axes are applied based on the `Skeleton3D.get_bone_rest`.
  var use_rest_for_limitation: bool

  ## If `true`, provides rotation by two axes.
  var use_secondary_rotation: bool

  ## The bone rest position of the bone specified in `bone` is used as origin.
  const ORIGIN_FROM_SELF = 0

  ## The bone global pose position of the bone specified in `origin_bone` is used as origin.
  const ORIGIN_FROM_SPECIFIC_BONE = 1

  ## The global position of the `Node3D` specified in `origin_external_node` is used as origin.
  const ORIGIN_FROM_EXTERNAL_NODE = 2
