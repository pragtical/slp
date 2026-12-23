## A physics joint that attaches two 2D physics bodies at a single point, allowing them to freely rotate.
class PinJoint2D extends Joint2D:

  ## If `true`, the pin maximum and minimum rotation, defined by `angular_limit_lower` and `angular_limit_upper` are applied.
  var angular_limit_enabled: bool

  ## The minimum rotation. Only active if `angular_limit_enabled` is `true`.
  var angular_limit_lower: float

  ## The maximum rotation. Only active if `angular_limit_enabled` is `true`.
  var angular_limit_upper: float

  ## When activated, a motor turns the pin.
  var motor_enabled: bool

  ## Target speed for the motor. In radians per second.
  var motor_target_velocity: float

  ## The higher this value, the more the bond to the pinned partner can flex.
  var softness: float
