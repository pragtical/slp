## Provides direct access to a physics body in the `PhysicsServer3D`.
class PhysicsDirectBodyState3D extends Object:

  ## Adds a constant directional force without affecting rotation that keeps being applied over time until cleared with `constant_force = Vector3(0, 0, 0)`.
  func add_constant_central_force(force: Vector3 = Vector3(0, 0, 0)) -> void: pass

  ## Adds a constant positioned force to the body that keeps being applied over time until cleared with `constant_force = Vector3(0, 0, 0)`.
  func add_constant_force(force: Vector3, position: Vector3 = Vector3(0, 0, 0)) -> void: pass

  ## Adds a constant rotational force without affecting position that keeps being applied over time until cleared with `constant_torque = Vector3(0, 0, 0)`.
  func add_constant_torque(torque: Vector3) -> void: pass

  ## Applies a directional force without affecting rotation. A force is time dependent and meant to be applied every physics update.
  func apply_central_force(force: Vector3 = Vector3(0, 0, 0)) -> void: pass

  ## Applies a directional impulse without affecting rotation.
  func apply_central_impulse(impulse: Vector3 = Vector3(0, 0, 0)) -> void: pass

  ## Applies a positioned force to the body. A force is time dependent and meant to be applied every physics update.
  func apply_force(force: Vector3, position: Vector3 = Vector3(0, 0, 0)) -> void: pass

  ## Applies a positioned impulse to the body.
  func apply_impulse(impulse: Vector3, position: Vector3 = Vector3(0, 0, 0)) -> void: pass

  ## Applies a rotational force without affecting position. A force is time dependent and meant to be applied every physics update.
  func apply_torque(torque: Vector3) -> void: pass

  ## Applies a rotational impulse to the body without affecting the position.
  func apply_torque_impulse(impulse: Vector3) -> void: pass

  ## Returns the body's total constant positional forces applied during each physics update.
  func get_constant_force() -> Vector3: pass

  ## Returns the body's total constant rotational forces applied during each physics update.
  func get_constant_torque() -> Vector3: pass

  ## Returns the collider's `RID`.
  func get_contact_collider(contact_idx: int) -> RID: pass

  ## Returns the collider's object id.
  func get_contact_collider_id(contact_idx: int) -> int: pass

  ## Returns the collider object.
  func get_contact_collider_object(contact_idx: int) -> Object: pass

  ## Returns the position of the contact point on the collider in the global coordinate system.
  func get_contact_collider_position(contact_idx: int) -> Vector3: pass

  ## Returns the collider's shape index.
  func get_contact_collider_shape(contact_idx: int) -> int: pass

  ## Returns the linear velocity vector at the collider's contact point.
  func get_contact_collider_velocity_at_position(contact_idx: int) -> Vector3: pass

  ## Returns the number of contacts this body has with other bodies.
  func get_contact_count() -> int: pass

  ## Impulse created by the contact.
  func get_contact_impulse(contact_idx: int) -> Vector3: pass

  ## Returns the local normal at the contact point.
  func get_contact_local_normal(contact_idx: int) -> Vector3: pass

  ## Returns the position of the contact point on the body in the global coordinate system.
  func get_contact_local_position(contact_idx: int) -> Vector3: pass

  ## Returns the local shape index of the collision.
  func get_contact_local_shape(contact_idx: int) -> int: pass

  ## Returns the linear velocity vector at the body's contact point.
  func get_contact_local_velocity_at_position(contact_idx: int) -> Vector3: pass

  ## Returns the current state of the space, useful for queries.
  func get_space_state() -> PhysicsDirectSpaceState3D: pass

  ## Returns the body's velocity at the given relative position.
  func get_velocity_at_local_position(local_position: Vector3) -> Vector3: pass

  ## Updates the body's linear and angular velocity by applying gravity and damping for the equivalent of one physics tick.
  func integrate_forces() -> void: pass

  ## Sets the body's total constant positional forces applied during each physics update.
  func set_constant_force(force: Vector3) -> void: pass

  ## Sets the body's total constant rotational forces applied during each physics update.
  func set_constant_torque(torque: Vector3) -> void: pass

  ## The body's rotational velocity in radians per second.
  var angular_velocity: Vector3

  ## The body's center of mass position relative to the body's center in the global coordinate system.
  var center_of_mass: Vector3

  ## The body's center of mass position in the body's local coordinate system.
  var center_of_mass_local: Vector3

  ## The body's collision layer.
  var collision_layer: int

  ## The body's collision mask.
  var collision_mask: int

  ## The inverse of the inertia of the body.
  var inverse_inertia: Vector3

  ## The inverse of the inertia tensor of the body.
  var inverse_inertia_tensor: Basis

  ## The inverse of the mass of the body.
  var inverse_mass: float

  ## The body's linear velocity in units per second.
  var linear_velocity: Vector3
  ## Principal inertia axes for `PhysicsDirectBodyState3D`.
  var principal_inertia_axes: Basis

  ## If `true`, this body is currently sleeping (not active).
  var sleeping: bool

  ## The timestep (delta) used for the simulation.
  var step: float

  ## The rate at which the body stops rotating, if there are not any other forces moving it.
  var total_angular_damp: float

  ## The total gravity vector being currently applied to this body.
  var total_gravity: Vector3

  ## The rate at which the body stops moving, if there are not any other forces moving it.
  var total_linear_damp: float

  ## The body's transformation matrix.
  var transform: Transform3D
