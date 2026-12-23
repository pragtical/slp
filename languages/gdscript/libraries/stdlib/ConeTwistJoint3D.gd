## A physics joint that connects two 3D physics bodies in a way that simulates a ball-and-socket joint.
class ConeTwistJoint3D extends Joint3D:

  ## Returns the magnitude of the force applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies.
  func get_applied_force() -> float: pass

  ## Returns the magnitude of the torque applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies.
  func get_applied_torque() -> float: pass

  ## Returns the value of the specified parameter.
  func get_param(param: int) -> float: pass

  ## Sets the value of the specified parameter.
  func set_param(param: int, value: float) -> void: pass

  ## The speed with which the swing or twist will take place.
  var bias: float

  ## Defines, how fast the swing- and twist-speed-difference on both sides gets synced.
  var relaxation: float

  ## The ease with which the joint starts to twist. If it's too low, it takes more force to start twisting the joint.
  var softness: float

  ## Swing is rotation from side to side, around the axis perpendicular to the twist axis.
  var swing_span: float

  ## Twist is the rotation around the twist axis, this value defined how far the joint can twist.
  var twist_span: float

  ## Swing is rotation from side to side, around the axis perpendicular to the twist axis.
  const PARAM_SWING_SPAN = 0

  ## Twist is the rotation around the twist axis, this value defined how far the joint can twist.
  const PARAM_TWIST_SPAN = 1

  ## The speed with which the swing or twist will take place.
  const PARAM_BIAS = 2

  ## The ease with which the joint starts to twist. If it's too low, it takes more force to start twisting the joint.
  const PARAM_SOFTNESS = 3

  ## Defines, how fast the swing- and twist-speed-difference on both sides gets synced.
  const PARAM_RELAXATION = 4

  ## Represents the size of the `Param` enum.
  const PARAM_MAX = 5
