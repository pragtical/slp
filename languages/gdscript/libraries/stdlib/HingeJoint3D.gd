## A physics joint that restricts the rotation of a 3D physics body around an axis relative to another physics body.
class HingeJoint3D extends Joint3D:

  ## Returns the magnitude of the force applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies.
  func get_applied_force() -> float: pass

  ## Returns the magnitude of the torque applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies.
  func get_applied_torque() -> float: pass

  ## Returns the value of the specified flag.
  func get_flag(flag: int) -> bool: pass

  ## Returns the value of the specified parameter.
  func get_param(param: int) -> float: pass

  ## If `true`, enables the specified flag.
  func set_flag(flag: int, enabled: bool) -> void: pass

  ## Sets the value of the specified parameter.
  func set_param(param: int, value: float) -> void: pass

  ## The speed with which the rotation across the axis perpendicular to the hinge gets corrected.
  var angular_limit/bias: float

  ## If `true`, the hinges maximum and minimum rotation, defined by [member angular_limit/lower] and [member angular_limit/upper] has effects.
  var angular_limit/enable: bool

  ## The minimum rotation. Only active if [member angular_limit/enable] is `true`.
  var angular_limit/lower: float

  ## The lower this value, the more the rotation gets slowed down.
  var angular_limit/relaxation: float
  ## Returns the value of the specified parameter.
  var angular_limit/softness: float

  ## The maximum rotation. Only active if [member angular_limit/enable] is `true`.
  var angular_limit/upper: float

  ## When activated, a motor turns the hinge.
  var motor/enable: bool

  ## Maximum acceleration for the motor.
  var motor/max_impulse: float

  ## Target speed for the motor.
  var motor/target_velocity: float

  ## The speed with which the two bodies get pulled together when they move in different directions.
  var params/bias: float

  ## The speed with which the two bodies get pulled together when they move in different directions.
  const PARAM_BIAS = 0

  ## The maximum rotation. Only active if [member angular_limit/enable] is `true`.
  const PARAM_LIMIT_UPPER = 1

  ## The minimum rotation. Only active if [member angular_limit/enable] is `true`.
  const PARAM_LIMIT_LOWER = 2

  ## The speed with which the rotation across the axis perpendicular to the hinge gets corrected.
  const PARAM_LIMIT_BIAS = 3
  ## Select param limit softness in `Param`. Compare against the named constant when interpreting the returned setting.
  const PARAM_LIMIT_SOFTNESS = 4

  ## The lower this value, the more the rotation gets slowed down.
  const PARAM_LIMIT_RELAXATION = 5

  ## Target speed for the motor.
  const PARAM_MOTOR_TARGET_VELOCITY = 6

  ## Maximum acceleration for the motor.
  const PARAM_MOTOR_MAX_IMPULSE = 7

  ## Represents the size of the `Param` enum.
  const PARAM_MAX = 8

  ## If `true`, the hinges maximum and minimum rotation, defined by [member angular_limit/lower] and [member angular_limit/upper] has effects.
  const FLAG_USE_LIMIT = 0

  ## When activated, a motor turns the hinge.
  const FLAG_ENABLE_MOTOR = 1

  ## Represents the size of the `Flag` enum.
  const FLAG_MAX = 2
