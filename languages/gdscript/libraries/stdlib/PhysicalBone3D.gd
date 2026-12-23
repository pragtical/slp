## A physics body used to make bones in a `Skeleton3D` react to physics.
class PhysicalBone3D extends PhysicsBody3D:

  ## Called during physics processing, allowing you to read and safely modify the simulation state for the object. By default, it is called before the standard force integration, but the `custom_integrator` property allows you to disable the standard force integration and do fully custom force integration for a body.
  func _integrate_forces(state: PhysicsDirectBodyState3D) -> void: pass

  ## Applies a directional impulse without affecting rotation.
  func apply_central_impulse(impulse: Vector3) -> void: pass

  ## Applies a positioned impulse to the PhysicsBone3D.
  func apply_impulse(impulse: Vector3, position: Vector3 = Vector3(0, 0, 0)) -> void: pass

  ## Returns the unique identifier of the PhysicsBone3D.
  func get_bone_id() -> int: pass

  ## Returns the joint's internal `RID` from the `PhysicsServer3D`.
  func get_joint_rid() -> RID: pass

  ## Returns `true` if the PhysicsBone3D is allowed to simulate physics.
  func get_simulate_physics() -> bool: pass

  ## Returns `true` if the PhysicsBone3D is currently simulating physics.
  func is_simulating_physics() -> bool: pass

  ## Damps the body's rotation. By default, the body will use the [member ProjectSettings.physics/3d/default_angular_damp] project setting or any value override set by an `Area3D` the body is in. Depending on `angular_damp_mode`, you can set `angular_damp` to be added to or to replace the body's damping value.
  var angular_damp: float

  ## Defines how `angular_damp` is applied.
  var angular_damp_mode: int

  ## The PhysicalBone3D's rotational velocity in radians per second.
  var angular_velocity: Vector3

  ## Sets the body's transform.
  var body_offset: Transform3D

  ## The body's bounciness. Values range from `0` (no bounce) to `1` (full bounciness).
  var bounce: float

  ## If `true`, the body is deactivated when there is no movement, so it will not take part in the simulation until it is awakened by an external force.
  var can_sleep: bool

  ## If `true`, the standard force integration (like gravity or damping) will be disabled for this body. Other than collision response, the body will only move as determined by the `_integrate_forces` method, if that virtual method is overridden.
  var custom_integrator: bool

  ## The body's friction, from `0` (frictionless) to `1` (max friction).
  var friction: float

  ## This is multiplied by [member ProjectSettings.physics/3d/default_gravity] to produce this body's gravity. For example, a value of `1.0` will apply normal gravity, `2.0` will apply double the gravity, and `0.5` will apply half the gravity to this body.
  var gravity_scale: float

  ## Sets the joint's transform.
  var joint_offset: Transform3D

  ## Sets the joint's rotation in radians.
  var joint_rotation: Vector3

  ## Sets the joint type.
  var joint_type: int

  ## Damps the body's movement. By default, the body will use [member ProjectSettings.physics/3d/default_linear_damp] or any value override set by an `Area3D` the body is in. Depending on `linear_damp_mode`, `linear_damp` may be added to or replace the body's damping value.
  var linear_damp: float

  ## Defines how `linear_damp` is applied.
  var linear_damp_mode: int

  ## The body's linear velocity in units per second. Can be used sporadically, but don't set this every frame, because physics may run in another thread and runs at a different granularity. Use `_integrate_forces` as your process loop for precise control of the body state.
  var linear_velocity: Vector3

  ## The body's mass.
  var mass: float

  ## In this mode, the body's damping value is added to any value set in areas or the default value.
  const DAMP_MODE_COMBINE = 0

  ## In this mode, the body's damping value replaces any value set in areas or the default value.
  const DAMP_MODE_REPLACE = 1

  ## No joint is applied to the PhysicsBone3D.
  const JOINT_TYPE_NONE = 0

  ## A pin joint is applied to the PhysicsBone3D.
  const JOINT_TYPE_PIN = 1

  ## A cone joint is applied to the PhysicsBone3D.
  const JOINT_TYPE_CONE = 2

  ## A hinge joint is applied to the PhysicsBone3D.
  const JOINT_TYPE_HINGE = 3

  ## A slider joint is applied to the PhysicsBone3D.
  const JOINT_TYPE_SLIDER = 4

  ## A 6 degrees of freedom joint is applied to the PhysicsBone3D.
  const JOINT_TYPE_6DOF = 5
