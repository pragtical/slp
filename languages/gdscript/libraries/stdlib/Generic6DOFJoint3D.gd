## A physics joint that allows for complex movement and rotation between two 3D physics bodies.
class Generic6DOFJoint3D extends Joint3D:

  ## Clears the quaternion angular target. After clearing, the joint is driven by `PARAM_ANGULAR_SPRING_EQUILIBRIUM_POINT` on each axis as configured.
  func clear_angular_target_rotation() -> void: pass

  ## Returns the joint's current angular target as a body-space quaternion. If no explicit target was set via `set_angular_target_rotation`, the value is derived from `PARAM_ANGULAR_SPRING_EQUILIBRIUM_POINT` on backends that support it; other backends return the identity quaternion.
  func get_angular_target_rotation() -> Quaternion: pass

  ## Returns the magnitude of the force applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies.
  func get_applied_force() -> float: pass

  ## Returns the magnitude of the torque applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies.
  func get_applied_torque() -> float: pass
  ## Read the joint’s X-axis switch identified by a `FLAG_*` constant.
  func get_flag_x(flag: int) -> bool: pass
  ## Read the joint’s Y-axis switch identified by a `FLAG_*` constant.
  func get_flag_y(flag: int) -> bool: pass
  ## Read the joint’s Z-axis switch identified by a `FLAG_*` constant.
  func get_flag_z(flag: int) -> bool: pass
  ## Read the joint’s X-axis parameter identified by a `PARAM_*` constant. Use radians for angular limits.
  func get_param_x(param: int) -> float: pass
  ## Read the joint’s Y-axis parameter identified by a `PARAM_*` constant. Use radians for angular limits.
  func get_param_y(param: int) -> float: pass
  ## Read the joint’s Z-axis parameter identified by a `PARAM_*` constant. Use radians for angular limits.
  func get_param_z(param: int) -> float: pass

  ## Returns `true` if a quaternion angular target was explicitly set via `set_angular_target_rotation` and has not been cleared. Returns `false` when the joint is driven by `PARAM_ANGULAR_SPRING_EQUILIBRIUM_POINT` only.
  func has_target_rotation() -> bool: pass

  ## Sets the target angular orientation as a body-space quaternion describing the desired orientation of body B relative to body A. Replaces any previously set target and supersedes `PARAM_ANGULAR_SPRING_EQUILIBRIUM_POINT` until `clear_angular_target_rotation` is called.
  func set_angular_target_rotation(target_rotation: Quaternion) -> void: pass
  ## Change the joint’s X-axis switch identified by a `FLAG_*` constant.
  func set_flag_x(flag: int, value: bool) -> void: pass
  ## Change the joint’s Y-axis switch identified by a `FLAG_*` constant.
  func set_flag_y(flag: int, value: bool) -> void: pass
  ## Change the joint’s Z-axis switch identified by a `FLAG_*` constant.
  func set_flag_z(flag: int, value: bool) -> void: pass
  ## Change the joint’s X-axis parameter identified by a `PARAM_*` constant. Use radians for angular limits.
  func set_param_x(param: int, value: float) -> void: pass
  ## Change the joint’s Y-axis parameter identified by a `PARAM_*` constant. Use radians for angular limits.
  func set_param_y(param: int, value: float) -> void: pass
  ## Change the joint’s Z-axis parameter identified by a `PARAM_*` constant. Use radians for angular limits.
  func set_param_z(param: int, value: float) -> void: pass

  ## The maximum torque the joint can apply around the X angular axis. Used by both the spring drive and the angular motor; supersedes [member angular_motor_x/force_limit] when explicitly set.
  var angular_drive_x/torque_limit: float

  ## The maximum torque the joint can apply around the Y angular axis. Used by both the spring drive and the angular motor; supersedes [member angular_motor_y/force_limit] when explicitly set.
  var angular_drive_y/torque_limit: float

  ## The maximum torque the joint can apply around the Z angular axis. Used by both the spring drive and the angular motor; supersedes [member angular_motor_z/force_limit] when explicitly set.
  var angular_drive_z/torque_limit: float

  ## The amount of rotational damping across the X axis.
  var angular_limit_x/damping: float

  ## If `true`, rotation across the X axis is limited.
  var angular_limit_x/enabled: bool

  ## When rotating across the X axis, this error tolerance factor defines how much the correction gets slowed down. The lower, the slower.
  var angular_limit_x/erp: float

  ## The maximum amount of force that can occur, when rotating around the X axis.
  var angular_limit_x/force_limit: float

  ## The minimum rotation in negative direction to break loose and rotate around the X axis.
  var angular_limit_x/lower_angle: float

  ## The amount of rotational restitution across the X axis. The lower, the more restitution occurs.
  var angular_limit_x/restitution: float

  ## The speed of all rotations across the X axis.
  var angular_limit_x/softness: float

  ## The minimum rotation in positive direction to break loose and rotate around the X axis.
  var angular_limit_x/upper_angle: float

  ## The amount of rotational damping across the Y axis. The lower, the more damping occurs.
  var angular_limit_y/damping: float

  ## If `true`, rotation across the Y axis is limited.
  var angular_limit_y/enabled: bool

  ## When rotating across the Y axis, this error tolerance factor defines how much the correction gets slowed down. The lower, the slower.
  var angular_limit_y/erp: float

  ## The maximum amount of force that can occur, when rotating around the Y axis.
  var angular_limit_y/force_limit: float

  ## The minimum rotation in negative direction to break loose and rotate around the Y axis.
  var angular_limit_y/lower_angle: float

  ## The amount of rotational restitution across the Y axis. The lower, the more restitution occurs.
  var angular_limit_y/restitution: float

  ## The speed of all rotations across the Y axis.
  var angular_limit_y/softness: float

  ## The minimum rotation in positive direction to break loose and rotate around the Y axis.
  var angular_limit_y/upper_angle: float

  ## The amount of rotational damping across the Z axis. The lower, the more damping occurs.
  var angular_limit_z/damping: float

  ## If `true`, rotation across the Z axis is limited.
  var angular_limit_z/enabled: bool

  ## When rotating across the Z axis, this error tolerance factor defines how much the correction gets slowed down. The lower, the slower.
  var angular_limit_z/erp: float

  ## The maximum amount of force that can occur, when rotating around the Z axis.
  var angular_limit_z/force_limit: float

  ## The minimum rotation in negative direction to break loose and rotate around the Z axis.
  var angular_limit_z/lower_angle: float

  ## The amount of rotational restitution across the Z axis. The lower, the more restitution occurs.
  var angular_limit_z/restitution: float

  ## The speed of all rotations across the Z axis.
  var angular_limit_z/softness: float

  ## The minimum rotation in positive direction to break loose and rotate around the Z axis.
  var angular_limit_z/upper_angle: float

  ## If `true`, a rotating motor at the X axis is enabled.
  var angular_motor_x/enabled: bool

  ## Maximum acceleration for the motor at the X axis.
  var angular_motor_x/force_limit: float

  ## Target speed for the motor at the X axis.
  var angular_motor_x/target_velocity: float

  ## If `true`, a rotating motor at the Y axis is enabled.
  var angular_motor_y/enabled: bool

  ## Maximum acceleration for the motor at the Y axis.
  var angular_motor_y/force_limit: float

  ## Target speed for the motor at the Y axis.
  var angular_motor_y/target_velocity: float

  ## If `true`, a rotating motor at the Z axis is enabled.
  var angular_motor_z/enabled: bool

  ## Maximum acceleration for the motor at the Z axis.
  var angular_motor_z/force_limit: float

  ## Target speed for the motor at the Z axis.
  var angular_motor_z/target_velocity: float
  ## Angular spring x damping for `Generic6DOFJoint3D`. Defaults to `0.0`. Change it with `set_param_x()`.
  var angular_spring_x/damping: float
  ## Angular spring x enabled for `Generic6DOFJoint3D`. Defaults to `false`. Change it with `set_flag_x()`.
  var angular_spring_x/enabled: bool
  ## Angular spring x equilibrium point for `Generic6DOFJoint3D`. Defaults to `0.0`. Change it with `set_param_x()`.
  var angular_spring_x/equilibrium_point: float
  ## Angular spring x stiffness for `Generic6DOFJoint3D`. Defaults to `0.0`. Change it with `set_param_x()`.
  var angular_spring_x/stiffness: float
  ## Angular spring y damping for `Generic6DOFJoint3D`. Defaults to `0.0`. Change it with `set_param_y()`.
  var angular_spring_y/damping: float
  ## Angular spring y enabled for `Generic6DOFJoint3D`. Defaults to `false`. Change it with `set_flag_y()`.
  var angular_spring_y/enabled: bool
  ## Angular spring y equilibrium point for `Generic6DOFJoint3D`. Defaults to `0.0`. Change it with `set_param_y()`.
  var angular_spring_y/equilibrium_point: float
  ## Angular spring y stiffness for `Generic6DOFJoint3D`. Defaults to `0.0`. Change it with `set_param_y()`.
  var angular_spring_y/stiffness: float
  ## Angular spring z damping for `Generic6DOFJoint3D`. Defaults to `0.0`. Change it with `set_param_z()`.
  var angular_spring_z/damping: float
  ## Angular spring z enabled for `Generic6DOFJoint3D`. Defaults to `false`. Change it with `set_flag_z()`.
  var angular_spring_z/enabled: bool
  ## Angular spring z equilibrium point for `Generic6DOFJoint3D`. Defaults to `0.0`. Change it with `set_param_z()`.
  var angular_spring_z/equilibrium_point: float
  ## Angular spring z stiffness for `Generic6DOFJoint3D`. Defaults to `0.0`. Change it with `set_param_z()`.
  var angular_spring_z/stiffness: float

  ## The maximum force the joint can apply along the X linear axis. Used by both the spring drive and the linear motor; supersedes [member linear_motor_x/force_limit] when explicitly set.
  var linear_drive_x/force_limit: float

  ## The maximum force the joint can apply along the Y linear axis. Used by both the spring drive and the linear motor; supersedes [member linear_motor_y/force_limit] when explicitly set.
  var linear_drive_y/force_limit: float

  ## The maximum force the joint can apply along the Z linear axis. Used by both the spring drive and the linear motor; supersedes [member linear_motor_z/force_limit] when explicitly set.
  var linear_drive_z/force_limit: float

  ## The amount of damping that happens at the X motion.
  var linear_limit_x/damping: float

  ## If `true`, the linear motion across the X axis is limited.
  var linear_limit_x/enabled: bool

  ## The minimum difference between the pivot points' X axis.
  var linear_limit_x/lower_distance: float

  ## The amount of restitution on the X axis movement. The lower, the more momentum gets lost.
  var linear_limit_x/restitution: float

  ## A factor applied to the movement across the X axis. The lower, the slower the movement.
  var linear_limit_x/softness: float

  ## The maximum difference between the pivot points' X axis.
  var linear_limit_x/upper_distance: float

  ## The amount of damping that happens at the Y motion.
  var linear_limit_y/damping: float

  ## If `true`, the linear motion across the Y axis is limited.
  var linear_limit_y/enabled: bool

  ## The minimum difference between the pivot points' Y axis.
  var linear_limit_y/lower_distance: float

  ## The amount of restitution on the Y axis movement. The lower, the more momentum gets lost.
  var linear_limit_y/restitution: float

  ## A factor applied to the movement across the Y axis. The lower, the slower the movement.
  var linear_limit_y/softness: float

  ## The maximum difference between the pivot points' Y axis.
  var linear_limit_y/upper_distance: float

  ## The amount of damping that happens at the Z motion.
  var linear_limit_z/damping: float

  ## If `true`, the linear motion across the Z axis is limited.
  var linear_limit_z/enabled: bool

  ## The minimum difference between the pivot points' Z axis.
  var linear_limit_z/lower_distance: float

  ## The amount of restitution on the Z axis movement. The lower, the more momentum gets lost.
  var linear_limit_z/restitution: float

  ## A factor applied to the movement across the Z axis. The lower, the slower the movement.
  var linear_limit_z/softness: float

  ## The maximum difference between the pivot points' Z axis.
  var linear_limit_z/upper_distance: float

  ## If `true`, then there is a linear motor on the X axis. It will attempt to reach the target velocity while staying within the force limits.
  var linear_motor_x/enabled: bool

  ## The maximum force the linear motor can apply on the X axis while trying to reach the target velocity.
  var linear_motor_x/force_limit: float

  ## The speed that the linear motor will attempt to reach on the X axis.
  var linear_motor_x/target_velocity: float

  ## If `true`, then there is a linear motor on the Y axis. It will attempt to reach the target velocity while staying within the force limits.
  var linear_motor_y/enabled: bool

  ## The maximum force the linear motor can apply on the Y axis while trying to reach the target velocity.
  var linear_motor_y/force_limit: float

  ## The speed that the linear motor will attempt to reach on the Y axis.
  var linear_motor_y/target_velocity: float

  ## If `true`, then there is a linear motor on the Z axis. It will attempt to reach the target velocity while staying within the force limits.
  var linear_motor_z/enabled: bool

  ## The maximum force the linear motor can apply on the Z axis while trying to reach the target velocity.
  var linear_motor_z/force_limit: float

  ## The speed that the linear motor will attempt to reach on the Z axis.
  var linear_motor_z/target_velocity: float
  ## Linear spring x damping for `Generic6DOFJoint3D`. Defaults to `0.01`. Change it with `set_param_x()`.
  var linear_spring_x/damping: float
  ## Linear spring x enabled for `Generic6DOFJoint3D`. Defaults to `false`. Change it with `set_flag_x()`.
  var linear_spring_x/enabled: bool
  ## Linear spring x equilibrium point for `Generic6DOFJoint3D`. Defaults to `0.0`. Change it with `set_param_x()`.
  var linear_spring_x/equilibrium_point: float
  ## Linear spring x stiffness for `Generic6DOFJoint3D`. Defaults to `0.01`. Change it with `set_param_x()`.
  var linear_spring_x/stiffness: float
  ## Linear spring y damping for `Generic6DOFJoint3D`. Defaults to `0.01`. Change it with `set_param_y()`.
  var linear_spring_y/damping: float
  ## Linear spring y enabled for `Generic6DOFJoint3D`. Defaults to `false`. Change it with `set_flag_y()`.
  var linear_spring_y/enabled: bool
  ## Linear spring y equilibrium point for `Generic6DOFJoint3D`. Defaults to `0.0`. Change it with `set_param_y()`.
  var linear_spring_y/equilibrium_point: float
  ## Linear spring y stiffness for `Generic6DOFJoint3D`. Defaults to `0.01`. Change it with `set_param_y()`.
  var linear_spring_y/stiffness: float
  ## Linear spring z damping for `Generic6DOFJoint3D`. Defaults to `0.01`. Change it with `set_param_z()`.
  var linear_spring_z/damping: float
  ## Linear spring z enabled for `Generic6DOFJoint3D`. Defaults to `false`. Change it with `set_flag_z()`.
  var linear_spring_z/enabled: bool
  ## Linear spring z equilibrium point for `Generic6DOFJoint3D`. Defaults to `0.0`. Change it with `set_param_z()`.
  var linear_spring_z/equilibrium_point: float
  ## Linear spring z stiffness for `Generic6DOFJoint3D`. Defaults to `0.01`. Change it with `set_param_z()`.
  var linear_spring_z/stiffness: float

  ## The minimum difference between the pivot points' axes.
  const PARAM_LINEAR_LOWER_LIMIT = 0

  ## The maximum difference between the pivot points' axes.
  const PARAM_LINEAR_UPPER_LIMIT = 1

  ## A factor applied to the movement across the axes. The lower, the slower the movement.
  const PARAM_LINEAR_LIMIT_SOFTNESS = 2

  ## The amount of restitution on the axes' movement. The lower, the more momentum gets lost.
  const PARAM_LINEAR_RESTITUTION = 3

  ## The amount of damping that happens at the linear motion across the axes.
  const PARAM_LINEAR_DAMPING = 4

  ## The velocity the linear motor will try to reach.
  const PARAM_LINEAR_MOTOR_TARGET_VELOCITY = 5

  ## The maximum force the linear motor will apply while trying to reach the velocity target.
  const PARAM_LINEAR_MOTOR_FORCE_LIMIT = 6
  ## Select param linear spring stiffness in `Param`. Compare against the named constant when interpreting the returned setting.
  const PARAM_LINEAR_SPRING_STIFFNESS = 7
  ## Select param linear spring damping in `Param`. Compare against the named constant when interpreting the returned setting.
  const PARAM_LINEAR_SPRING_DAMPING = 8
  ## Select param linear spring equilibrium point in `Param`. Compare against the named constant when interpreting the returned setting.
  const PARAM_LINEAR_SPRING_EQUILIBRIUM_POINT = 9

  ## The minimum rotation in negative direction to break loose and rotate around the axes.
  const PARAM_ANGULAR_LOWER_LIMIT = 10

  ## The minimum rotation in positive direction to break loose and rotate around the axes.
  const PARAM_ANGULAR_UPPER_LIMIT = 11

  ## The speed of all rotations across the axes.
  const PARAM_ANGULAR_LIMIT_SOFTNESS = 12

  ## The amount of rotational damping across the axes. The lower, the more damping occurs.
  const PARAM_ANGULAR_DAMPING = 13

  ## The amount of rotational restitution across the axes. The lower, the more restitution occurs.
  const PARAM_ANGULAR_RESTITUTION = 14

  ## The maximum amount of force that can occur, when rotating around the axes.
  const PARAM_ANGULAR_FORCE_LIMIT = 15

  ## When rotating across the axes, this error tolerance factor defines how much the correction gets slowed down. The lower, the slower.
  const PARAM_ANGULAR_ERP = 16

  ## Target speed for the motor at the axes.
  const PARAM_ANGULAR_MOTOR_TARGET_VELOCITY = 17

  ## Maximum acceleration for the motor at the axes.
  const PARAM_ANGULAR_MOTOR_FORCE_LIMIT = 18
  ## Select param angular spring stiffness in `Param`. Compare against the named constant when interpreting the returned setting.
  const PARAM_ANGULAR_SPRING_STIFFNESS = 19
  ## Select param angular spring damping in `Param`. Compare against the named constant when interpreting the returned setting.
  const PARAM_ANGULAR_SPRING_DAMPING = 20
  ## Select param angular spring equilibrium point in `Param`. Compare against the named constant when interpreting the returned setting.
  const PARAM_ANGULAR_SPRING_EQUILIBRIUM_POINT = 21

  ## The maximum force the joint can apply along this linear axis.
  const PARAM_LINEAR_DRIVE_FORCE_LIMIT = 22

  ## The maximum torque the joint can apply around this angular axis.
  const PARAM_ANGULAR_DRIVE_TORQUE_LIMIT = 23

  ## Represents the size of the `Param` enum.
  const PARAM_MAX = 24

  ## If enabled, linear motion is possible within the given limits.
  const FLAG_ENABLE_LINEAR_LIMIT = 0

  ## If enabled, rotational motion is possible within the given limits.
  const FLAG_ENABLE_ANGULAR_LIMIT = 1
  ## Select flag enable linear spring in `Flag`. Compare against the named constant when interpreting the returned setting.
  const FLAG_ENABLE_LINEAR_SPRING = 3
  ## Select flag enable angular spring in `Flag`. Compare against the named constant when interpreting the returned setting.
  const FLAG_ENABLE_ANGULAR_SPRING = 2

  ## If enabled, there is a rotational or angular motor across these axes.
  const FLAG_ENABLE_ANGULAR_MOTOR = 4

  ## If enabled, there is a rotational or angular motor across these axes.
  const FLAG_ENABLE_MOTOR = 4

  ## If enabled, there is a linear motor across these axes.
  const FLAG_ENABLE_LINEAR_MOTOR = 5

  ## Represents the size of the `Flag` enum.
  const FLAG_MAX = 6
