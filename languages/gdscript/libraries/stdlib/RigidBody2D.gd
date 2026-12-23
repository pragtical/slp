## A 2D physics body that is moved by a physics simulation.
class RigidBody2D extends PhysicsBody2D:

  ## Called during physics processing, allowing you to read and safely modify the simulation state for the object. By default, it is called before the standard force integration, but the `custom_integrator` property allows you to disable the standard force integration and do fully custom force integration for a body.
  func _integrate_forces(state: PhysicsDirectBodyState2D) -> void: pass

  ## Adds a constant directional force without affecting rotation that keeps being applied over time until cleared with `constant_force = Vector2(0, 0)`.
  func add_constant_central_force(force: Vector2) -> void: pass

  ## Adds a constant positioned force to the body that keeps being applied over time until cleared with `constant_force = Vector2(0, 0)`.
  func add_constant_force(force: Vector2, position: Vector2 = Vector2(0, 0)) -> void: pass

  ## Adds a constant rotational force without affecting position that keeps being applied over time until cleared with `constant_torque = 0`.
  func add_constant_torque(torque: float) -> void: pass

  ## Applies a directional force without affecting rotation. A force is time dependent and meant to be applied every physics update.
  func apply_central_force(force: Vector2) -> void: pass

  ## Applies a directional impulse without affecting rotation.
  func apply_central_impulse(impulse: Vector2 = Vector2(0, 0)) -> void: pass

  ## Applies a positioned force to the body. A force is time dependent and meant to be applied every physics update.
  func apply_force(force: Vector2, position: Vector2 = Vector2(0, 0)) -> void: pass

  ## Applies a positioned impulse to the body.
  func apply_impulse(impulse: Vector2, position: Vector2 = Vector2(0, 0)) -> void: pass

  ## Applies a rotational force without affecting position. A force is time dependent and meant to be applied every physics update.
  func apply_torque(torque: float) -> void: pass

  ## Applies a rotational impulse to the body without affecting the position.
  func apply_torque_impulse(torque: float) -> void: pass

  ## Returns a list of the bodies colliding with this one. Requires `contact_monitor` to be set to `true` and `max_contacts_reported` to be set high enough to detect all the collisions.
  func get_colliding_bodies() -> Node2D[]: pass

  ## Returns the number of contacts this body has with other bodies. By default, this returns 0 unless bodies are configured to monitor contacts (see `contact_monitor`).
  func get_contact_count() -> int: pass

  ## Returns the body's velocity at the given relative position.
  func get_velocity_at_local_position(local_position: Vector2) -> Vector2: pass

  ## Returns the body's velocity at the given global position.
  func get_velocity_at_position(global_point: Vector2) -> Vector2: pass

  ## Sets the body's velocity on the given axis. The velocity in the given vector axis will be set as the given vector length. This is useful for jumping behavior.
  func set_axis_velocity(axis_velocity: Vector2) -> void: pass

  ## Emitted when a collision with another `PhysicsBody2D` or `TileMap` occurs. Requires `contact_monitor` to be set to `true` and `max_contacts_reported` to be set high enough to detect all the collisions. `TileMap`s are detected if the `TileSet` has Collision `Shape2D`s.
  signal body_entered(body: Node)

  ## Emitted when the collision with another `PhysicsBody2D` or `TileMap` ends. Requires `contact_monitor` to be set to `true` and `max_contacts_reported` to be set high enough to detect all the collisions. `TileMap`s are detected if the `TileSet` has Collision `Shape2D`s.
  signal body_exited(body: Node)

  ## Emitted when one of this RigidBody2D's `Shape2D`s collides with another `PhysicsBody2D` or `TileMap`'s `Shape2D`s. Requires `contact_monitor` to be set to `true` and `max_contacts_reported` to be set high enough to detect all the collisions. `TileMap`s are detected if the `TileSet` has Collision `Shape2D`s.
  signal body_shape_entered(body_rid: RID, body: Node, body_shape_index: int, local_shape_index: int)

  ## Emitted when the collision between one of this RigidBody2D's `Shape2D`s and another `PhysicsBody2D` or `TileMap`'s `Shape2D`s ends. Requires `contact_monitor` to be set to `true` and `max_contacts_reported` to be set high enough to detect all the collisions. `TileMap`s are detected if the `TileSet` has Collision `Shape2D`s.
  signal body_shape_exited(body_rid: RID, body: Node, body_shape_index: int, local_shape_index: int)

  ## Emitted when the physics engine changes the body's sleeping state.
  signal sleeping_state_changed()

  ## Damps the body's rotation. By default, the body will use the [member ProjectSettings.physics/2d/default_angular_damp] setting or any value override set by an `Area2D` the body is in. Depending on `angular_damp_mode`, you can set `angular_damp` to be added to or to replace the body's damping value.
  var angular_damp: float

  ## Defines how `angular_damp` is applied.
  var angular_damp_mode: int

  ## The body's rotational velocity in radians per second.
  var angular_velocity: float

  ## If `true`, the body can enter sleep mode when there is no movement. See `sleeping`.
  var can_sleep: bool

  ## The body's custom center of mass, relative to the body's origin position, when `center_of_mass_mode` is set to `CENTER_OF_MASS_MODE_CUSTOM`. This is the balanced point of the body, where applied forces only cause linear acceleration. Applying forces outside of the center of mass causes angular acceleration.
  var center_of_mass: Vector2

  ## Defines the way the body's center of mass is set.
  var center_of_mass_mode: int

  ## The body's total constant positional forces applied during each physics update.
  var constant_force: Vector2

  ## The body's total constant rotational forces applied during each physics update.
  var constant_torque: float

  ## If `true`, the RigidBody2D will emit signals when it collides with another body.
  var contact_monitor: bool

  ## Continuous collision detection mode.
  var continuous_cd: int

  ## If `true`, the standard force integration (like gravity or damping) will be disabled for this body. Other than collision response, the body will only move as determined by the `_integrate_forces` method, if that virtual method is overridden.
  var custom_integrator: bool

  ## If `true`, the body is frozen. Gravity and forces are not applied anymore.
  var freeze: bool

  ## The body's freeze mode. Determines the body's behavior when `freeze` is `true`.
  var freeze_mode: int

  ## Multiplies the gravity applied to the body. The body's gravity is calculated from the [member ProjectSettings.physics/2d/default_gravity] project setting and/or any additional gravity vector applied by `Area2D`s.
  var gravity_scale: float

  ## The body's moment of inertia. This is like mass, but for rotation: it determines how much torque it takes to rotate the body. The moment of inertia is usually computed automatically from the mass and the shapes, but this property allows you to set a custom value.
  var inertia: float

  ## Damps the body's movement. By default, the body will use the [member ProjectSettings.physics/2d/default_linear_damp] setting or any value override set by an `Area2D` the body is in. Depending on `linear_damp_mode`, you can set `linear_damp` to be added to or to replace the body's damping value.
  var linear_damp: float

  ## Defines how `linear_damp` is applied.
  var linear_damp_mode: int

  ## The body's linear velocity in pixels per second. Can be used sporadically, but don't set this every frame, because physics may run in another thread and runs at a different granularity. Use `_integrate_forces` as your process loop for precise control of the body state.
  var linear_velocity: Vector2

  ## If `true`, the body cannot rotate. Gravity and forces only apply linear movement.
  var lock_rotation: bool

  ## The body's mass.
  var mass: float

  ## The maximum number of contacts that will be recorded. Requires a value greater than 0 and `contact_monitor` to be set to `true` to start to register contacts. Use `get_contact_count` to retrieve the count or `get_colliding_bodies` to retrieve bodies that have been collided with.
  var max_contacts_reported: int

  ## The physics material override for the body.
  var physics_material_override: PhysicsMaterial

  ## If `true`, the body will not move and will not calculate forces until woken up by another body through, for example, a collision, or by using the `apply_impulse` or `apply_force` methods.
  var sleeping: bool

  ## Static body freeze mode (default). The body is not affected by gravity and forces. It can be only moved by user code and doesn't collide with other bodies along its path.
  const FREEZE_MODE_STATIC = 0

  ## Kinematic body freeze mode. Similar to `FREEZE_MODE_STATIC`, but collides with other bodies along its path when moved. Useful for a frozen body that needs to be animated.
  const FREEZE_MODE_KINEMATIC = 1

  ## In this mode, the body's center of mass is calculated automatically based on its shapes. This assumes that the shapes' origins are also their center of mass.
  const CENTER_OF_MASS_MODE_AUTO = 0

  ## In this mode, the body's center of mass is set through `center_of_mass`. Defaults to the body's origin position.
  const CENTER_OF_MASS_MODE_CUSTOM = 1

  ## In this mode, the body's damping value is added to any value set in areas or the default value.
  const DAMP_MODE_COMBINE = 0

  ## In this mode, the body's damping value replaces any value set in areas or the default value.
  const DAMP_MODE_REPLACE = 1

  ## Continuous collision detection disabled. This is the fastest way to detect body collisions, but can miss small, fast-moving objects.
  const CCD_MODE_DISABLED = 0

  ## Continuous collision detection enabled using raycasting. This is faster than shapecasting but less precise.
  const CCD_MODE_CAST_RAY = 1

  ## Continuous collision detection enabled using shapecasting. This is the slowest CCD method and the most precise.
  const CCD_MODE_CAST_SHAPE = 2
