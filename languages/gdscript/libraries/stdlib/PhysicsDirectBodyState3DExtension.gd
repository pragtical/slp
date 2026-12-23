## Provides virtual methods that can be overridden to create custom `PhysicsDirectBodyState3D` implementations.
class PhysicsDirectBodyState3DExtension extends PhysicsDirectBodyState3D:

  ## Required implementation of `PhysicsDirectBodyState3D.add_constant_central_force()`. Adds a constant directional force without affecting rotation that keeps being applied over time until cleared with `constant_force = Vector3(0, 0, 0)`.
  func _add_constant_central_force(force: Vector3) -> void: pass

  ## Required implementation of `PhysicsDirectBodyState3D.add_constant_force()`. Adds a constant positioned force to the body that keeps being applied over time until cleared with `constant_force = Vector3(0, 0, 0)`.
  func _add_constant_force(force: Vector3, position: Vector3) -> void: pass

  ## Required implementation of `PhysicsDirectBodyState3D.add_constant_torque()`. Adds a constant rotational force without affecting position that keeps being applied over time until cleared with `constant_torque = Vector3(0, 0, 0)`.
  func _add_constant_torque(torque: Vector3) -> void: pass

  ## Required implementation of `PhysicsDirectBodyState3D.apply_central_force()`. Applies a directional force without affecting rotation. A force is time dependent and meant to be applied every physics update.
  func _apply_central_force(force: Vector3) -> void: pass

  ## Required implementation of `PhysicsDirectBodyState3D.apply_central_impulse()`. Applies a directional impulse without affecting rotation.
  func _apply_central_impulse(impulse: Vector3) -> void: pass

  ## Required implementation of `PhysicsDirectBodyState3D.apply_force()`. Applies a positioned force to the body. A force is time dependent and meant to be applied every physics update.
  func _apply_force(force: Vector3, position: Vector3) -> void: pass

  ## Required implementation of `PhysicsDirectBodyState3D.apply_impulse()`. Applies a positioned impulse to the body.
  func _apply_impulse(impulse: Vector3, position: Vector3) -> void: pass

  ## Required implementation of `PhysicsDirectBodyState3D.apply_torque()`. Applies a rotational force without affecting position. A force is time dependent and meant to be applied every physics update.
  func _apply_torque(torque: Vector3) -> void: pass

  ## Required implementation of `PhysicsDirectBodyState3D.apply_torque_impulse()`. Applies a rotational impulse to the body without affecting the position.
  func _apply_torque_impulse(impulse: Vector3) -> void: pass
  ## Return the angular velocity requested by Godot from this `PhysicsDirectBodyState3DExtension` implementation.
  func _get_angular_velocity() -> Vector3: pass
  ## Return the center of mass requested by Godot from this `PhysicsDirectBodyState3DExtension` implementation.
  func _get_center_of_mass() -> Vector3: pass
  ## Return the center of mass local requested by Godot from this `PhysicsDirectBodyState3DExtension` implementation.
  func _get_center_of_mass_local() -> Vector3: pass
  ## Return the collision layer requested by Godot from this `PhysicsDirectBodyState3DExtension` implementation.
  func _get_collision_layer() -> int: pass
  ## Return the collision mask requested by Godot from this `PhysicsDirectBodyState3DExtension` implementation.
  func _get_collision_mask() -> int: pass

  ## Required implementation of `PhysicsDirectBodyState3D.get_constant_force()`. Returns the body's total constant positional forces applied during each physics update.
  func _get_constant_force() -> Vector3: pass

  ## Required implementation of `PhysicsDirectBodyState3D.get_constant_torque()`. Returns the body's total constant rotational forces applied during each physics update.
  func _get_constant_torque() -> Vector3: pass

  ## Required implementation of `PhysicsDirectBodyState3D.get_contact_collider()`. Returns the collider's `RID`.
  func _get_contact_collider(contact_idx: int) -> RID: pass

  ## Required implementation of `PhysicsDirectBodyState3D.get_contact_collider_id()`. Returns the collider's object id.
  func _get_contact_collider_id(contact_idx: int) -> int: pass

  ## Required implementation of `PhysicsDirectBodyState3D.get_contact_collider_object()`. Returns the collider object.
  func _get_contact_collider_object(contact_idx: int) -> Object: pass

  ## Required implementation of `PhysicsDirectBodyState3D.get_contact_collider_position()`. Returns the position of the contact point on the collider in the global coordinate system.
  func _get_contact_collider_position(contact_idx: int) -> Vector3: pass

  ## Required implementation of `PhysicsDirectBodyState3D.get_contact_collider_shape()`. Returns the collider's shape index.
  func _get_contact_collider_shape(contact_idx: int) -> int: pass

  ## Required implementation of `PhysicsDirectBodyState3D.get_contact_collider_velocity_at_position()`. Returns the linear velocity vector at the collider's contact point.
  func _get_contact_collider_velocity_at_position(contact_idx: int) -> Vector3: pass

  ## Required implementation of `PhysicsDirectBodyState3D.get_contact_count()`. Returns the number of contacts this body has with other bodies.
  func _get_contact_count() -> int: pass

  ## Required implementation of `PhysicsDirectBodyState3D.get_contact_impulse()`. Impulse created by the contact.
  func _get_contact_impulse(contact_idx: int) -> Vector3: pass

  ## Required implementation of `PhysicsDirectBodyState3D.get_contact_local_normal()`. Returns the local normal at the contact point.
  func _get_contact_local_normal(contact_idx: int) -> Vector3: pass

  ## Required implementation of `PhysicsDirectBodyState3D.get_contact_local_position()`. Returns the position of the contact point on the body in the global coordinate system.
  func _get_contact_local_position(contact_idx: int) -> Vector3: pass

  ## Required implementation of `PhysicsDirectBodyState3D.get_contact_local_shape()`. Returns the local shape index of the collision.
  func _get_contact_local_shape(contact_idx: int) -> int: pass

  ## Required implementation of `PhysicsDirectBodyState3D.get_contact_local_velocity_at_position()`. Returns the linear velocity vector at the body's contact point.
  func _get_contact_local_velocity_at_position(contact_idx: int) -> Vector3: pass
  ## Return the inverse inertia requested by Godot from this `PhysicsDirectBodyState3DExtension` implementation.
  func _get_inverse_inertia() -> Vector3: pass
  ## Return the inverse inertia tensor requested by Godot from this `PhysicsDirectBodyState3DExtension` implementation.
  func _get_inverse_inertia_tensor() -> Basis: pass
  ## Return the inverse mass requested by Godot from this `PhysicsDirectBodyState3DExtension` implementation.
  func _get_inverse_mass() -> float: pass
  ## Return the linear velocity requested by Godot from this `PhysicsDirectBodyState3DExtension` implementation.
  func _get_linear_velocity() -> Vector3: pass
  ## Return the principal inertia axes requested by Godot from this `PhysicsDirectBodyState3DExtension` implementation.
  func _get_principal_inertia_axes() -> Basis: pass

  ## Required implementation of `PhysicsDirectBodyState3D.get_space_state()`. Returns the current state of the space, useful for queries.
  func _get_space_state() -> PhysicsDirectSpaceState3D: pass
  ## Return the step requested by Godot from this `PhysicsDirectBodyState3DExtension` implementation.
  func _get_step() -> float: pass
  ## Return the total angular damp requested by Godot from this `PhysicsDirectBodyState3DExtension` implementation.
  func _get_total_angular_damp() -> float: pass
  ## Return the total gravity requested by Godot from this `PhysicsDirectBodyState3DExtension` implementation.
  func _get_total_gravity() -> Vector3: pass
  ## Return the total linear damp requested by Godot from this `PhysicsDirectBodyState3DExtension` implementation.
  func _get_total_linear_damp() -> float: pass
  ## Return the transform requested by Godot from this `PhysicsDirectBodyState3DExtension` implementation.
  func _get_transform() -> Transform3D: pass

  ## Required implementation of `PhysicsDirectBodyState3D.get_velocity_at_local_position()`. Returns the body's velocity at the given relative position.
  func _get_velocity_at_local_position(local_position: Vector3) -> Vector3: pass

  ## Required implementation of `PhysicsDirectBodyState3D.integrate_forces()`. Updates the body's linear and angular velocity by applying gravity and damping for the equivalent of one physics tick.
  func _integrate_forces() -> void: pass
  ## Report whether this backend is sleeping when Godot queries `PhysicsDirectBodyState3DExtension`.
  func _is_sleeping() -> bool: pass
  ## Engine callback for set angular velocity in `PhysicsDirectBodyState3DExtension`. Implement this hook in the backend to respond to the engine request.
  func _set_angular_velocity(velocity: Vector3) -> void: pass
  ## Engine callback for set collision layer in `PhysicsDirectBodyState3DExtension`. Implement this hook in the backend to respond to the engine request.
  func _set_collision_layer(layer: int) -> void: pass
  ## Engine callback for set collision mask in `PhysicsDirectBodyState3DExtension`. Implement this hook in the backend to respond to the engine request.
  func _set_collision_mask(mask: int) -> void: pass

  ## Required implementation of `PhysicsDirectBodyState3D.set_constant_force()`. Sets the body's total constant positional forces applied during each physics update.
  func _set_constant_force(force: Vector3) -> void: pass

  ## Required implementation of `PhysicsDirectBodyState3D.set_constant_torque()`. Sets the body's total constant rotational forces applied during each physics update.
  func _set_constant_torque(torque: Vector3) -> void: pass
  ## Engine callback for set linear velocity in `PhysicsDirectBodyState3DExtension`. Implement this hook in the backend to respond to the engine request.
  func _set_linear_velocity(velocity: Vector3) -> void: pass
  ## Engine callback for set sleep state in `PhysicsDirectBodyState3DExtension`. Implement this hook in the backend to respond to the engine request.
  func _set_sleep_state(enabled: bool) -> void: pass
  ## Engine callback for set transform in `PhysicsDirectBodyState3DExtension`. Implement this hook in the backend to respond to the engine request.
  func _set_transform(transform: Transform3D) -> void: pass
