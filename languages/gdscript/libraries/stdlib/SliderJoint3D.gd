## A physics joint that restricts the movement of a 3D physics body along an axis relative to another physics body.
class SliderJoint3D extends Joint3D:

  ## Returns the magnitude of the force applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies.
  func get_applied_force() -> float: pass

  ## Returns the magnitude of the torque applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies.
  func get_applied_torque() -> float: pass

  ## Returns the value of the given parameter.
  func get_param(param: int) -> float: pass

  ## Assigns `value` to the given parameter.
  func set_param(param: int, value: float) -> void: pass

  ## The amount of damping of the rotation when the limit is surpassed.
  var angular_limit/damping: float

  ## The lower limit of rotation in the slider.
  var angular_limit/lower_angle: float

  ## The amount of restitution of the rotation when the limit is surpassed.
  var angular_limit/restitution: float

  ## A factor applied to the all rotation once the limit is surpassed.
  var angular_limit/softness: float

  ## The upper limit of rotation in the slider.
  var angular_limit/upper_angle: float

  ## The amount of damping of the rotation in the limits.
  var angular_motion/damping: float

  ## The amount of restitution of the rotation in the limits.
  var angular_motion/restitution: float

  ## A factor applied to the all rotation in the limits.
  var angular_motion/softness: float

  ## The amount of damping of the rotation across axes orthogonal to the slider.
  var angular_ortho/damping: float

  ## The amount of restitution of the rotation across axes orthogonal to the slider.
  var angular_ortho/restitution: float

  ## A factor applied to the all rotation across axes orthogonal to the slider.
  var angular_ortho/softness: float

  ## The amount of damping that happens once the limit defined by [member linear_limit/lower_distance] and [member linear_limit/upper_distance] is surpassed.
  var linear_limit/damping: float

  ## The minimum difference between the pivot points on their X axis before damping happens.
  var linear_limit/lower_distance: float

  ## The amount of restitution once the limits are surpassed. The lower, the more velocity-energy gets lost.
  var linear_limit/restitution: float

  ## A factor applied to the movement across the slider axis once the limits get surpassed. The lower, the slower the movement.
  var linear_limit/softness: float

  ## The maximum difference between the pivot points on their X axis before damping happens.
  var linear_limit/upper_distance: float

  ## The amount of damping inside the slider limits.
  var linear_motion/damping: float

  ## The amount of restitution inside the slider limits.
  var linear_motion/restitution: float

  ## A factor applied to the movement across the slider axis as long as the slider is in the limits. The lower, the slower the movement.
  var linear_motion/softness: float

  ## The amount of damping when movement is across axes orthogonal to the slider.
  var linear_ortho/damping: float

  ## The amount of restitution when movement is across axes orthogonal to the slider.
  var linear_ortho/restitution: float

  ## A factor applied to the movement across axes orthogonal to the slider.
  var linear_ortho/softness: float

  ## Constant for accessing [member linear_limit/upper_distance]. The maximum difference between the pivot points on their X axis before damping happens.
  const PARAM_LINEAR_LIMIT_UPPER = 0

  ## Constant for accessing [member linear_limit/lower_distance]. The minimum difference between the pivot points on their X axis before damping happens.
  const PARAM_LINEAR_LIMIT_LOWER = 1

  ## Constant for accessing [member linear_limit/softness]. A factor applied to the movement across the slider axis once the limits get surpassed. The lower, the slower the movement.
  const PARAM_LINEAR_LIMIT_SOFTNESS = 2

  ## Constant for accessing [member linear_limit/restitution]. The amount of restitution once the limits are surpassed. The lower, the more velocity-energy gets lost.
  const PARAM_LINEAR_LIMIT_RESTITUTION = 3

  ## Constant for accessing [member linear_limit/damping]. The amount of damping once the slider limits are surpassed.
  const PARAM_LINEAR_LIMIT_DAMPING = 4

  ## Constant for accessing [member linear_motion/softness]. A factor applied to the movement across the slider axis as long as the slider is in the limits. The lower, the slower the movement.
  const PARAM_LINEAR_MOTION_SOFTNESS = 5

  ## Constant for accessing [member linear_motion/restitution]. The amount of restitution inside the slider limits.
  const PARAM_LINEAR_MOTION_RESTITUTION = 6

  ## Constant for accessing [member linear_motion/damping]. The amount of damping inside the slider limits.
  const PARAM_LINEAR_MOTION_DAMPING = 7

  ## Constant for accessing [member linear_ortho/softness]. A factor applied to the movement across axes orthogonal to the slider.
  const PARAM_LINEAR_ORTHOGONAL_SOFTNESS = 8

  ## Constant for accessing [member linear_motion/restitution]. The amount of restitution when movement is across axes orthogonal to the slider.
  const PARAM_LINEAR_ORTHOGONAL_RESTITUTION = 9

  ## Constant for accessing [member linear_motion/damping]. The amount of damping when movement is across axes orthogonal to the slider.
  const PARAM_LINEAR_ORTHOGONAL_DAMPING = 10

  ## Constant for accessing [member angular_limit/upper_angle]. The upper limit of rotation in the slider.
  const PARAM_ANGULAR_LIMIT_UPPER = 11

  ## Constant for accessing [member angular_limit/lower_angle]. The lower limit of rotation in the slider.
  const PARAM_ANGULAR_LIMIT_LOWER = 12

  ## Constant for accessing [member angular_limit/softness]. A factor applied to the all rotation once the limit is surpassed.
  const PARAM_ANGULAR_LIMIT_SOFTNESS = 13

  ## Constant for accessing [member angular_limit/restitution]. The amount of restitution of the rotation when the limit is surpassed.
  const PARAM_ANGULAR_LIMIT_RESTITUTION = 14

  ## Constant for accessing [member angular_limit/damping]. The amount of damping of the rotation when the limit is surpassed.
  const PARAM_ANGULAR_LIMIT_DAMPING = 15

  ## Constant for accessing [member angular_motion/softness]. A factor applied to the all rotation in the limits.
  const PARAM_ANGULAR_MOTION_SOFTNESS = 16

  ## Constant for accessing [member angular_motion/restitution]. The amount of restitution of the rotation in the limits.
  const PARAM_ANGULAR_MOTION_RESTITUTION = 17

  ## Constant for accessing [member angular_motion/damping]. The amount of damping of the rotation in the limits.
  const PARAM_ANGULAR_MOTION_DAMPING = 18

  ## Constant for accessing [member angular_ortho/softness]. A factor applied to the all rotation across axes orthogonal to the slider.
  const PARAM_ANGULAR_ORTHOGONAL_SOFTNESS = 19

  ## Constant for accessing [member angular_ortho/restitution]. The amount of restitution of the rotation across axes orthogonal to the slider.
  const PARAM_ANGULAR_ORTHOGONAL_RESTITUTION = 20

  ## Constant for accessing [member angular_ortho/damping]. The amount of damping of the rotation across axes orthogonal to the slider.
  const PARAM_ANGULAR_ORTHOGONAL_DAMPING = 21

  ## Represents the size of the `Param` enum.
  const PARAM_MAX = 22
