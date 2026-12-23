## A 3D physics body specialized for characters moved by script.
class CharacterBody3D extends PhysicsBody3D:

  ## Allows to manually apply a snap to the floor regardless of the body's velocity. This function does nothing when `is_on_floor` returns `true`.
  func apply_floor_snap() -> void: pass

  ## Returns the floor's collision angle at the last collision point according to `up_direction`, which is `Vector3.UP` by default. This value is always positive and only valid after calling `move_and_slide` and when `is_on_floor` returns `true`.
  func get_floor_angle(up_direction: Vector3 = Vector3(0, 1, 0)) -> float: pass

  ## Returns the collision normal of the floor at the last collision point. Only valid after calling `move_and_slide` and when `is_on_floor` returns `true`.
  func get_floor_normal() -> Vector3: pass

  ## Returns the last motion applied to the `CharacterBody3D` during the last call to `move_and_slide`. The movement can be split into multiple motions when sliding occurs, and this method return the last one, which is useful to retrieve the current direction of the movement.
  func get_last_motion() -> Vector3: pass

  ## Returns a `KinematicCollision3D` if a collision occurred. The returned value contains information about the latest collision that occurred during the last call to `move_and_slide`. Returns `null` if no collision occurred. See also `get_slide_collision`.
  func get_last_slide_collision() -> KinematicCollision3D: pass

  ## Returns the angular velocity of the platform at the last collision point. Only valid after calling `move_and_slide`.
  func get_platform_angular_velocity() -> Vector3: pass

  ## Returns the linear velocity of the platform at the last collision point. Only valid after calling `move_and_slide`.
  func get_platform_velocity() -> Vector3: pass

  ## Returns the travel (position delta) that occurred during the last call to `move_and_slide`.
  func get_position_delta() -> Vector3: pass

  ## Returns the current real velocity since the last call to `move_and_slide`. For example, when you climb a slope, you will move diagonally even though the velocity is horizontal. This method returns the diagonal movement, as opposed to `velocity` which returns the requested velocity. This value is in global coordinates.
  func get_real_velocity() -> Vector3: pass

  ## Returns a `KinematicCollision3D`, which contains information about a collision that occurred during the last call to `move_and_slide`. Since the body can collide several times in a single call to `move_and_slide`, you must specify the index of the collision in the range 0 to (`get_slide_collision_count` - 1). See also `get_last_slide_collision`.
  func get_slide_collision(slide_idx: int) -> KinematicCollision3D: pass

  ## Returns the number of times the body collided and changed direction during the last call to `move_and_slide`.
  func get_slide_collision_count() -> int: pass

  ## Returns the collision normal of the wall at the last collision point. Only valid after calling `move_and_slide` and when `is_on_wall` returns `true`.
  func get_wall_normal() -> Vector3: pass

  ## Returns `true` if the body collided with the ceiling on the last call of `move_and_slide`. Otherwise, returns `false`. The `up_direction` and `floor_max_angle` are used to determine whether a surface is "ceiling" or not.
  func is_on_ceiling() -> bool: pass

  ## Returns `true` if the body collided only with the ceiling on the last call of `move_and_slide`. Otherwise, returns `false`. The `up_direction` and `floor_max_angle` are used to determine whether a surface is "ceiling" or not.
  func is_on_ceiling_only() -> bool: pass

  ## Returns `true` if the body collided with the floor on the last call of `move_and_slide`. Otherwise, returns `false`. The `up_direction` and `floor_max_angle` are used to determine whether a surface is "floor" or not.
  func is_on_floor() -> bool: pass

  ## Returns `true` if the body collided only with the floor on the last call of `move_and_slide`. Otherwise, returns `false`. The `up_direction` and `floor_max_angle` are used to determine whether a surface is "floor" or not.
  func is_on_floor_only() -> bool: pass

  ## Returns `true` if the body collided with a wall on the last call of `move_and_slide`. Otherwise, returns `false`. The `up_direction` and `floor_max_angle` are used to determine whether a surface is "wall" or not.
  func is_on_wall() -> bool: pass

  ## Returns `true` if the body collided only with a wall on the last call of `move_and_slide`. Otherwise, returns `false`. The `up_direction` and `floor_max_angle` are used to determine whether a surface is "wall" or not.
  func is_on_wall_only() -> bool: pass

  ## Moves the body based on `velocity`. If the body collides with another, it will slide along the other body rather than stop immediately. If the other body is a `CharacterBody3D` or `RigidBody3D`, it will also be affected by the motion of the other body. You can use this to make moving and rotating platforms, or to make nodes push other nodes.
  func move_and_slide() -> bool: pass

  ## If `true`, the body will be able to move on the floor only. This option avoids to be able to walk on walls, it will however allow to slide down along them.
  var floor_block_on_wall: bool

  ## If `false` (by default), the body will move faster on downward slopes and slower on upward slopes.
  var floor_constant_speed: bool

  ## Maximum angle (in radians) where a slope is still considered a floor (or a ceiling), rather than a wall, when calling `move_and_slide`. The default value equals 45 degrees.
  var floor_max_angle: float

  ## Sets a snapping distance. When set to a value different from `0.0`, the body is kept attached to slopes when calling `move_and_slide`. The snapping vector is determined by the given distance along the opposite direction of the `up_direction`.
  var floor_snap_length: float

  ## If `true`, the body will not slide on slopes when calling `move_and_slide` when the body is standing still.
  var floor_stop_on_slope: bool

  ## Maximum number of times the body can change direction before it stops when calling `move_and_slide`. Must be greater than zero.
  var max_slides: int

  ## Sets the motion mode which defines the behavior of `move_and_slide`.
  var motion_mode: int

  ## Collision layers that will be included for detecting floor bodies that will act as moving platforms to be followed by the `CharacterBody3D`. By default, all floor bodies are detected and propagate their velocity.
  var platform_floor_layers: int

  ## Sets the behavior to apply when you leave a moving platform. By default, to be physically accurate, when you leave the last platform velocity is applied.
  var platform_on_leave: int

  ## Collision layers that will be included for detecting wall bodies that will act as moving platforms to be followed by the `CharacterBody3D`. By default, all wall bodies are ignored.
  var platform_wall_layers: int

  ## Extra margin used for collision recovery when calling `move_and_slide`.
  var safe_margin: float

  ## If `true`, during a jump against the ceiling, the body will slide, if `false` it will be stopped and will fall vertically.
  var slide_on_ceiling: bool

  ## Vector pointing upwards, used to determine what is a wall and what is a floor (or a ceiling) when calling `move_and_slide`. Defaults to `Vector3.UP`. As the vector will be normalized it can't be equal to `Vector3.ZERO`, if you want all collisions to be reported as walls, consider using `MOTION_MODE_FLOATING` as `motion_mode`.
  var up_direction: Vector3

  ## Current velocity vector (typically meters per second), used and modified during calls to `move_and_slide`. This value is in global coordinates.
  var velocity: Vector3

  ## Minimum angle (in radians) where the body is allowed to slide when it encounters a wall. The default value equals 15 degrees. When `motion_mode` is `MOTION_MODE_GROUNDED`, it only affects movement if `floor_block_on_wall` is `true`.
  var wall_min_slide_angle: float

  ## Apply when notions of walls, ceiling and floor are relevant. In this mode the body motion will react to slopes (acceleration/slowdown). This mode is suitable for grounded games like platformers.
  const MOTION_MODE_GROUNDED = 0

  ## Apply when there is no notion of floor or ceiling. All collisions will be reported as `on_wall`. In this mode, when you slide, the speed will always be constant. This mode is suitable for games without ground like space games.
  const MOTION_MODE_FLOATING = 1

  ## Add the last platform velocity to the `velocity` when you leave a moving platform.
  const PLATFORM_ON_LEAVE_ADD_VELOCITY = 0

  ## Add the last platform velocity to the `velocity` when you leave a moving platform, but any downward motion is ignored. It's useful to keep full jump height even when the platform is moving down.
  const PLATFORM_ON_LEAVE_ADD_UPWARD_VELOCITY = 1

  ## Do nothing when leaving a platform.
  const PLATFORM_ON_LEAVE_DO_NOTHING = 2
