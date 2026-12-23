## Provides virtual methods that can be overridden to create custom `PhysicsDirectBodyState2D` implementations.
class PhysicsDirectBodyState2DExtension extends PhysicsDirectBodyState2D:

  ## Overridable version of `PhysicsDirectBodyState2D.add_constant_central_force`.
  func _add_constant_central_force(force: Vector2) -> void: pass

  ## Overridable version of `PhysicsDirectBodyState2D.add_constant_force`.
  func _add_constant_force(force: Vector2, position: Vector2) -> void: pass

  ## Overridable version of `PhysicsDirectBodyState2D.add_constant_torque`.
  func _add_constant_torque(torque: float) -> void: pass

  ## Overridable version of `PhysicsDirectBodyState2D.apply_central_force`.
  func _apply_central_force(force: Vector2) -> void: pass

  ## Overridable version of `PhysicsDirectBodyState2D.apply_central_impulse`.
  func _apply_central_impulse(impulse: Vector2) -> void: pass

  ## Overridable version of `PhysicsDirectBodyState2D.apply_force`.
  func _apply_force(force: Vector2, position: Vector2) -> void: pass

  ## Overridable version of `PhysicsDirectBodyState2D.apply_impulse`.
  func _apply_impulse(impulse: Vector2, position: Vector2) -> void: pass

  ## Overridable version of `PhysicsDirectBodyState2D.apply_torque`.
  func _apply_torque(torque: float) -> void: pass

  ## Overridable version of `PhysicsDirectBodyState2D.apply_torque_impulse`.
  func _apply_torque_impulse(impulse: float) -> void: pass

  ## Implement to override the behavior of `PhysicsDirectBodyState2D.angular_velocity` and its respective getter.
  func _get_angular_velocity() -> float: pass

  ## Implement to override the behavior of `PhysicsDirectBodyState2D.center_of_mass` and its respective getter.
  func _get_center_of_mass() -> Vector2: pass

  ## Implement to override the behavior of `PhysicsDirectBodyState2D.center_of_mass_local` and its respective getter.
  func _get_center_of_mass_local() -> Vector2: pass
  ## Return the collision layer requested by Godot from this `PhysicsDirectBodyState2DExtension` implementation.
  func _get_collision_layer() -> int: pass
  ## Return the collision mask requested by Godot from this `PhysicsDirectBodyState2DExtension` implementation.
  func _get_collision_mask() -> int: pass

  ## Overridable version of `PhysicsDirectBodyState2D.get_constant_force`.
  func _get_constant_force() -> Vector2: pass

  ## Overridable version of `PhysicsDirectBodyState2D.get_constant_torque`.
  func _get_constant_torque() -> float: pass

  ## Overridable version of `PhysicsDirectBodyState2D.get_contact_collider`.
  func _get_contact_collider(contact_idx: int) -> RID: pass

  ## Overridable version of `PhysicsDirectBodyState2D.get_contact_collider_id`.
  func _get_contact_collider_id(contact_idx: int) -> int: pass

  ## Overridable version of `PhysicsDirectBodyState2D.get_contact_collider_object`.
  func _get_contact_collider_object(contact_idx: int) -> Object: pass

  ## Overridable version of `PhysicsDirectBodyState2D.get_contact_collider_position`.
  func _get_contact_collider_position(contact_idx: int) -> Vector2: pass

  ## Overridable version of `PhysicsDirectBodyState2D.get_contact_collider_shape`.
  func _get_contact_collider_shape(contact_idx: int) -> int: pass

  ## Overridable version of `PhysicsDirectBodyState2D.get_contact_collider_velocity_at_position`.
  func _get_contact_collider_velocity_at_position(contact_idx: int) -> Vector2: pass

  ## Overridable version of `PhysicsDirectBodyState2D.get_contact_count`.
  func _get_contact_count() -> int: pass

  ## Overridable version of `PhysicsDirectBodyState2D.get_contact_impulse`.
  func _get_contact_impulse(contact_idx: int) -> Vector2: pass

  ## Overridable version of `PhysicsDirectBodyState2D.get_contact_local_normal`.
  func _get_contact_local_normal(contact_idx: int) -> Vector2: pass

  ## Overridable version of `PhysicsDirectBodyState2D.get_contact_local_position`.
  func _get_contact_local_position(contact_idx: int) -> Vector2: pass

  ## Overridable version of `PhysicsDirectBodyState2D.get_contact_local_shape`.
  func _get_contact_local_shape(contact_idx: int) -> int: pass

  ## Overridable version of `PhysicsDirectBodyState2D.get_contact_local_velocity_at_position`.
  func _get_contact_local_velocity_at_position(contact_idx: int) -> Vector2: pass

  ## Implement to override the behavior of `PhysicsDirectBodyState2D.inverse_inertia` and its respective getter.
  func _get_inverse_inertia() -> float: pass

  ## Implement to override the behavior of `PhysicsDirectBodyState2D.inverse_mass` and its respective getter.
  func _get_inverse_mass() -> float: pass

  ## Implement to override the behavior of `PhysicsDirectBodyState2D.linear_velocity` and its respective getter.
  func _get_linear_velocity() -> Vector2: pass

  ## Overridable version of `PhysicsDirectBodyState2D.get_space_state`.
  func _get_space_state() -> PhysicsDirectSpaceState2D: pass

  ## Implement to override the behavior of `PhysicsDirectBodyState2D.step` and its respective getter.
  func _get_step() -> float: pass

  ## Implement to override the behavior of `PhysicsDirectBodyState2D.total_angular_damp` and its respective getter.
  func _get_total_angular_damp() -> float: pass

  ## Implement to override the behavior of `PhysicsDirectBodyState2D.total_gravity` and its respective getter.
  func _get_total_gravity() -> Vector2: pass

  ## Implement to override the behavior of `PhysicsDirectBodyState2D.total_linear_damp` and its respective getter.
  func _get_total_linear_damp() -> float: pass

  ## Implement to override the behavior of `PhysicsDirectBodyState2D.transform` and its respective getter.
  func _get_transform() -> Transform2D: pass

  ## Overridable version of `PhysicsDirectBodyState2D.get_velocity_at_local_position`.
  func _get_velocity_at_local_position(local_position: Vector2) -> Vector2: pass

  ## Overridable version of `PhysicsDirectBodyState2D.integrate_forces`.
  func _integrate_forces() -> void: pass

  ## Implement to override the behavior of `PhysicsDirectBodyState2D.sleeping` and its respective getter.
  func _is_sleeping() -> bool: pass

  ## Implement to override the behavior of `PhysicsDirectBodyState2D.angular_velocity` and its respective setter.
  func _set_angular_velocity(velocity: float) -> void: pass
  ## Engine callback for set collision layer in `PhysicsDirectBodyState2DExtension`. Implement this hook in the backend to respond to the engine request.
  func _set_collision_layer(layer: int) -> void: pass
  ## Engine callback for set collision mask in `PhysicsDirectBodyState2DExtension`. Implement this hook in the backend to respond to the engine request.
  func _set_collision_mask(mask: int) -> void: pass

  ## Overridable version of `PhysicsDirectBodyState2D.set_constant_force`.
  func _set_constant_force(force: Vector2) -> void: pass

  ## Overridable version of `PhysicsDirectBodyState2D.set_constant_torque`.
  func _set_constant_torque(torque: float) -> void: pass

  ## Implement to override the behavior of `PhysicsDirectBodyState2D.linear_velocity` and its respective setter.
  func _set_linear_velocity(velocity: Vector2) -> void: pass

  ## Implement to override the behavior of `PhysicsDirectBodyState2D.sleeping` and its respective setter.
  func _set_sleep_state(enabled: bool) -> void: pass

  ## Implement to override the behavior of `PhysicsDirectBodyState2D.transform` and its respective setter.
  func _set_transform(transform: Transform2D) -> void: pass
