## A server interface for low-level 3D physics access.
class PhysicsServer3D extends Object:

  ## Adds a shape to the area, along with a transform matrix. Shapes are usually referenced by their index, so you should track which shape has a given index.
  func area_add_shape(area: RID, shape: RID, transform: Transform3D = Transform3D(1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0), disabled: bool = false) -> void: pass

  ## Assigns the area to a descendant of `Object`, so it can exist in the node tree.
  func area_attach_object_instance_id(area: RID, id: int) -> void: pass

  ## Removes all shapes from an area. It does not delete the shapes, so they can be reassigned later.
  func area_clear_shapes(area: RID) -> void: pass

  ## Creates a 3D area object in the physics server, and returns the `RID` that identifies it. The default settings for the created area include a collision layer and mask set to `1`, and `monitorable` set to `false`.
  func area_create() -> RID: pass

  ## Returns the physics layer or layers an area belongs to.
  func area_get_collision_layer(area: RID) -> int: pass

  ## Returns the physics layer or layers an area can contact with.
  func area_get_collision_mask(area: RID) -> int: pass

  ## Gets the instance ID of the object the area is assigned to.
  func area_get_object_instance_id(area: RID) -> int: pass

  ## Returns an area parameter value. A list of available parameters is on the `AreaParameter` constants.
  func area_get_param(area: RID, param: int) -> Variant: pass

  ## Returns the `RID` of the nth shape of an area.
  func area_get_shape(area: RID, shape_idx: int) -> RID: pass

  ## Returns the number of shapes assigned to an area.
  func area_get_shape_count(area: RID) -> int: pass

  ## Returns the transform matrix of a shape within an area.
  func area_get_shape_transform(area: RID, shape_idx: int) -> Transform3D: pass

  ## Returns the space assigned to the area.
  func area_get_space(area: RID) -> RID: pass

  ## Returns the transform matrix for an area.
  func area_get_transform(area: RID) -> Transform3D: pass

  ## Removes a shape from an area. It does not delete the shape, so it can be reassigned later.
  func area_remove_shape(area: RID, shape_idx: int) -> void: pass

  ## Sets the area's area monitor callback. This callback will be called when any other (shape of an) area enters or exits (a shape of) the given area, and must take the following five parameters:
  func area_set_area_monitor_callback(area: RID, callback: Callable) -> void: pass

  ## Assigns the area to one or many physics layers.
  func area_set_collision_layer(area: RID, layer: int) -> void: pass

  ## Sets which physics layers the area will monitor.
  func area_set_collision_mask(area: RID, mask: int) -> void: pass

  ## Sets the area's body monitor callback. This callback will be called when any other (shape of a) body enters or exits (a shape of) the given area, and must take the following five parameters:
  func area_set_monitor_callback(area: RID, callback: Callable) -> void: pass
  ## Choose whether monitoring areas can detect this area. This is independent of whether this area monitors others.
  func area_set_monitorable(area: RID, monitorable: bool) -> void: pass

  ## Sets the value for an area parameter. A list of available parameters is on the `AreaParameter` constants.
  func area_set_param(area: RID, param: int, value: Variant) -> void: pass

  ## Sets object pickable with rays.
  func area_set_ray_pickable(area: RID, enable: bool) -> void: pass

  ## Substitutes a given area shape by another. The old shape is selected by its index, the new one by its `RID`.
  func area_set_shape(area: RID, shape_idx: int, shape: RID) -> void: pass
  ## Enable or disable the collision shape at the specified index without removing it from the shape list.
  func area_set_shape_disabled(area: RID, shape_idx: int, disabled: bool) -> void: pass

  ## Sets the transform matrix for an area shape.
  func area_set_shape_transform(area: RID, shape_idx: int, transform: Transform3D) -> void: pass

  ## Assigns a space to the area.
  func area_set_space(area: RID, space: RID) -> void: pass

  ## Sets the transform matrix for an area.
  func area_set_transform(area: RID, transform: Transform3D) -> void: pass

  ## Adds a body to the list of bodies exempt from collisions.
  func body_add_collision_exception(body: RID, excepted_body: RID) -> void: pass

  ## Adds a constant directional force without affecting rotation that keeps being applied over time until cleared with `body_set_constant_force(body, Vector3(0, 0, 0))`.
  func body_add_constant_central_force(body: RID, force: Vector3) -> void: pass

  ## Adds a constant positioned force to the body that keeps being applied over time until cleared with `body_set_constant_force(body, Vector3(0, 0, 0))`.
  func body_add_constant_force(body: RID, force: Vector3, position: Vector3 = Vector3(0, 0, 0)) -> void: pass

  ## Adds a constant rotational force without affecting position that keeps being applied over time until cleared with `body_set_constant_torque(body, Vector3(0, 0, 0))`.
  func body_add_constant_torque(body: RID, torque: Vector3) -> void: pass

  ## Adds a shape to the body, along with a transform matrix. Shapes are usually referenced by their index, so you should track which shape has a given index.
  func body_add_shape(body: RID, shape: RID, transform: Transform3D = Transform3D(1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0), disabled: bool = false) -> void: pass

  ## Applies a directional force without affecting rotation. A force is time dependent and meant to be applied every physics update.
  func body_apply_central_force(body: RID, force: Vector3) -> void: pass

  ## Applies a directional impulse without affecting rotation.
  func body_apply_central_impulse(body: RID, impulse: Vector3) -> void: pass

  ## Applies a positioned force to the body. A force is time dependent and meant to be applied every physics update.
  func body_apply_force(body: RID, force: Vector3, position: Vector3 = Vector3(0, 0, 0)) -> void: pass

  ## Applies a positioned impulse to the body.
  func body_apply_impulse(body: RID, impulse: Vector3, position: Vector3 = Vector3(0, 0, 0)) -> void: pass

  ## Applies a rotational force without affecting position. A force is time dependent and meant to be applied every physics update.
  func body_apply_torque(body: RID, torque: Vector3) -> void: pass

  ## Applies a rotational impulse to the body without affecting the position.
  func body_apply_torque_impulse(body: RID, impulse: Vector3) -> void: pass

  ## Assigns the body to a descendant of `Object`, so it can exist in the node tree.
  func body_attach_object_instance_id(body: RID, id: int) -> void: pass

  ## Removes all shapes from a body.
  func body_clear_shapes(body: RID) -> void: pass

  ## Creates a 3D body object in the physics server, and returns the `RID` that identifies it. The default settings for the created area include a collision layer and mask set to `1`, and body mode set to `BODY_MODE_RIGID`.
  func body_create() -> RID: pass

  ## Returns the physics layer or layers a body belongs to.
  func body_get_collision_layer(body: RID) -> int: pass

  ## Returns the physics layer or layers a body can collide with.
  func body_get_collision_mask(body: RID) -> int: pass

  ## Returns the body's collision priority.
  func body_get_collision_priority(body: RID) -> float: pass

  ## Returns the body's total constant positional forces applied during each physics update.
  func body_get_constant_force(body: RID) -> Vector3: pass

  ## Returns the body's total constant rotational forces applied during each physics update.
  func body_get_constant_torque(body: RID) -> Vector3: pass

  ## Returns the `PhysicsDirectBodyState3D` of the body. Returns `null` if the body is destroyed or removed from the physics space.
  func body_get_direct_state(body: RID) -> PhysicsDirectBodyState3D: pass

  ## Returns the maximum contacts that can be reported. See `body_set_max_contacts_reported`.
  func body_get_max_contacts_reported(body: RID) -> int: pass

  ## Returns the body mode.
  func body_get_mode(body: RID) -> int: pass

  ## Gets the instance ID of the object the area is assigned to.
  func body_get_object_instance_id(body: RID) -> int: pass

  ## Returns the value of a body parameter. A list of available parameters is on the `BodyParameter` constants.
  func body_get_param(body: RID, param: int) -> Variant: pass

  ## Returns the `RID` of the nth shape of a body.
  func body_get_shape(body: RID, shape_idx: int) -> RID: pass

  ## Returns the number of shapes assigned to a body.
  func body_get_shape_count(body: RID) -> int: pass

  ## Returns the transform matrix of a body shape.
  func body_get_shape_transform(body: RID, shape_idx: int) -> Transform3D: pass

  ## Returns the `RID` of the space assigned to a body.
  func body_get_space(body: RID) -> RID: pass

  ## Returns a body state.
  func body_get_state(body: RID, state: int) -> Variant: pass
  ## Return whether motion along or about the requested body axis is locked.
  func body_is_axis_locked(body: RID, axis: int) -> bool: pass

  ## If `true`, the continuous collision detection mode is enabled.
  func body_is_continuous_collision_detection_enabled(body: RID) -> bool: pass

  ## Returns `true` if the body is omitting the standard force integration. See `body_set_omit_force_integration`.
  func body_is_omitting_force_integration(body: RID) -> bool: pass

  ## Removes a body from the list of bodies exempt from collisions.
  func body_remove_collision_exception(body: RID, excepted_body: RID) -> void: pass

  ## Removes a shape from a body. The shape is not deleted, so it can be reused afterwards.
  func body_remove_shape(body: RID, shape_idx: int) -> void: pass

  ## Restores the default inertia and center of mass based on shapes to cancel any custom values previously set using `body_set_param`.
  func body_reset_mass_properties(body: RID) -> void: pass
  ## Lock or unlock a linear or angular degree of freedom on the body. Choose the axis with `BODY_AXIS_*`.
  func body_set_axis_lock(body: RID, axis: int, lock: bool) -> void: pass

  ## Sets an axis velocity. The velocity in the given vector axis will be set as the given vector length. This is useful for jumping behavior.
  func body_set_axis_velocity(body: RID, axis_velocity: Vector3) -> void: pass

  ## Sets the physics layer or layers a body belongs to.
  func body_set_collision_layer(body: RID, layer: int) -> void: pass

  ## Sets the physics layer or layers a body can collide with.
  func body_set_collision_mask(body: RID, mask: int) -> void: pass

  ## Sets the body's collision priority.
  func body_set_collision_priority(body: RID, priority: float) -> void: pass

  ## Sets the body's total constant positional forces applied during each physics update.
  func body_set_constant_force(body: RID, force: Vector3) -> void: pass

  ## Sets the body's total constant rotational forces applied during each physics update.
  func body_set_constant_torque(body: RID, torque: Vector3) -> void: pass

  ## If `true`, the continuous collision detection mode is enabled.
  func body_set_enable_continuous_collision_detection(body: RID, enable: bool) -> void: pass

  ## Sets the body's custom force integration callback function to `callable`. Use an empty `Callable` ([code skip-lint]Callable()[/code]) to clear the custom callback.
  func body_set_force_integration_callback(body: RID, callable: Callable, userdata: Variant = null) -> void: pass

  ## Sets the maximum contacts to report. Bodies can keep a log of the contacts with other bodies. This is enabled by setting the maximum number of contacts reported to a number greater than 0.
  func body_set_max_contacts_reported(body: RID, amount: int) -> void: pass

  ## Sets the body mode.
  func body_set_mode(body: RID, mode: int) -> void: pass

  ## Sets whether the body omits the standard force integration. If `enable` is `true`, the body will not automatically use applied forces, torques, and damping to update the body's linear and angular velocity. In this case, `body_set_force_integration_callback` can be used to manually update the linear and angular velocity instead.
  func body_set_omit_force_integration(body: RID, enable: bool) -> void: pass

  ## Sets a body parameter. A list of available parameters is on the `BodyParameter` constants.
  func body_set_param(body: RID, param: int, value: Variant) -> void: pass

  ## Sets the body pickable with rays if `enable` is set.
  func body_set_ray_pickable(body: RID, enable: bool) -> void: pass

  ## Substitutes a given body shape by another. The old shape is selected by its index, the new one by its `RID`.
  func body_set_shape(body: RID, shape_idx: int, shape: RID) -> void: pass
  ## Enable or disable the collision shape at the specified index without removing it from the shape list.
  func body_set_shape_disabled(body: RID, shape_idx: int, disabled: bool) -> void: pass

  ## Sets the transform matrix for a body shape.
  func body_set_shape_transform(body: RID, shape_idx: int, transform: Transform3D) -> void: pass

  ## Assigns a space to the body (see `space_create`).
  func body_set_space(body: RID, space: RID) -> void: pass

  ## Sets a body state.
  func body_set_state(body: RID, state: int, value: Variant) -> void: pass

  ## Sets the body's state synchronization callback function to `callable`. Use an empty `Callable` ([code skip-lint]Callable()[/code]) to clear the callback.
  func body_set_state_sync_callback(body: RID, callable: Callable) -> void: pass

  ## Returns `true` if a collision would result from moving along a motion vector from a given point in space. `PhysicsTestMotionParameters3D` is passed to set motion parameters. `PhysicsTestMotionResult3D` can be passed to return additional information.
  func body_test_motion(body: RID, parameters: PhysicsTestMotionParameters3D, result: PhysicsTestMotionResult3D = null) -> bool: pass

  ## Creates a 3D box shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the box's half-extents.
  func box_shape_create() -> RID: pass

  ## Creates a 3D capsule shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the capsule's height and radius.
  func capsule_shape_create() -> RID: pass

  ## Creates a 3D concave polygon shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the concave polygon's triangles.
  func concave_polygon_shape_create() -> RID: pass

  ## Returns the magnitude of the force applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies.
  func cone_twist_joint_get_applied_force(joint: RID) -> float: pass

  ## Returns the magnitude of the torque applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies.
  func cone_twist_joint_get_applied_torque(joint: RID) -> float: pass

  ## Gets a cone twist joint parameter.
  func cone_twist_joint_get_param(joint: RID, param: int) -> float: pass

  ## Sets a cone twist joint parameter.
  func cone_twist_joint_set_param(joint: RID, param: int, value: float) -> void: pass

  ## Creates a 3D convex polygon shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the convex polygon's points.
  func convex_polygon_shape_create() -> RID: pass

  ## Creates a custom shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the shape's data.
  func custom_shape_create() -> RID: pass

  ## Creates a 3D cylinder shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the cylinder's height and radius.
  func cylinder_shape_create() -> RID: pass

  ## Destroys any of the objects created by PhysicsServer3D. If the `RID` passed is not one of the objects that can be created by PhysicsServer3D, an error will be sent to the console.
  func free_rid(rid: RID) -> void: pass

  ## Returns the target angular orientation of a generic 6DOF joint as a body-space quaternion describing the desired orientation of body B relative to body A.
  func generic_6dof_joint_get_angular_target_rotation(joint: RID) -> Quaternion: pass

  ## Returns the magnitude of the force applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies.
  func generic_6dof_joint_get_applied_force(joint: RID) -> float: pass

  ## Returns the magnitude of the torque applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies.
  func generic_6dof_joint_get_applied_torque(joint: RID) -> float: pass

  ## Returns the value of a generic 6DOF joint flag.
  func generic_6dof_joint_get_flag(joint: RID, axis: int, flag: int) -> bool: pass

  ## Returns the value of a generic 6DOF joint parameter.
  func generic_6dof_joint_get_param(joint: RID, axis: int, param: int) -> float: pass

  ## Sets the target angular orientation of a generic 6DOF joint as a body-space quaternion describing the desired orientation of body B relative to body A.
  func generic_6dof_joint_set_angular_target_rotation(joint: RID, target_rotation: Quaternion) -> void: pass

  ## Sets the value of a given generic 6DOF joint flag.
  func generic_6dof_joint_set_flag(joint: RID, axis: int, flag: int, enable: bool) -> void: pass

  ## Sets the value of a given generic 6DOF joint parameter.
  func generic_6dof_joint_set_param(joint: RID, axis: int, param: int, value: float) -> void: pass

  ## Returns the value of a physics engine state specified by `process_info`.
  func get_process_info(process_info: int) -> int: pass

  ## Creates a 3D heightmap shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the heightmap's data.
  func heightmap_shape_create() -> RID: pass

  ## Returns the magnitude of the force applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies.
  func hinge_joint_get_applied_force(joint: RID) -> float: pass

  ## Returns the magnitude of the torque applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies.
  func hinge_joint_get_applied_torque(joint: RID) -> float: pass

  ## Gets a hinge joint flag.
  func hinge_joint_get_flag(joint: RID, flag: int) -> bool: pass

  ## Gets a hinge joint parameter.
  func hinge_joint_get_param(joint: RID, param: int) -> float: pass

  ## Sets a hinge joint flag.
  func hinge_joint_set_flag(joint: RID, flag: int, enabled: bool) -> void: pass

  ## Sets a hinge joint parameter.
  func hinge_joint_set_param(joint: RID, param: int, value: float) -> void: pass
  ## Remove the joint configuration while retaining its RID for reuse.
  func joint_clear(joint: RID) -> void: pass
  ## Allocate a physics joint and return its RID. Configure the joint type and bodies before use and release the RID with `free_rid()`.
  func joint_create() -> RID: pass

  ## Sets whether the bodies attached to the `Joint3D` will collide with each other.
  func joint_disable_collisions_between_bodies(joint: RID, disable: bool) -> void: pass

  ## Gets the priority value of the Joint3D.
  func joint_get_solver_priority(joint: RID) -> int: pass

  ## Returns the type of the Joint3D.
  func joint_get_type(joint: RID) -> int: pass

  ## Returns whether the bodies attached to the `Joint3D` will collide with each other.
  func joint_is_disabled_collisions_between_bodies(joint: RID) -> bool: pass
  ## Engine callback for joint make cone twist in `PhysicsServer3D`. Implement this hook in the backend to respond to the engine request.
  func joint_make_cone_twist(joint: RID, body_A: RID, local_ref_A: Transform3D, body_B: RID, local_ref_B: Transform3D) -> void: pass

  ## Make the joint a generic six degrees of freedom (6DOF) joint. Use `generic_6dof_joint_set_flag` and `generic_6dof_joint_set_param` to set the joint's flags and parameters respectively.
  func joint_make_generic_6dof(joint: RID, body_A: RID, local_ref_A: Transform3D, body_B: RID, local_ref_B: Transform3D) -> void: pass
  ## Engine callback for joint make hinge in `PhysicsServer3D`. Implement this hook in the backend to respond to the engine request.
  func joint_make_hinge(joint: RID, body_A: RID, hinge_A: Transform3D, body_B: RID, hinge_B: Transform3D) -> void: pass
  ## Engine callback for joint make pin in `PhysicsServer3D`. Implement this hook in the backend to respond to the engine request.
  func joint_make_pin(joint: RID, body_A: RID, local_A: Vector3, body_B: RID, local_B: Vector3) -> void: pass
  ## Engine callback for joint make slider in `PhysicsServer3D`. Implement this hook in the backend to respond to the engine request.
  func joint_make_slider(joint: RID, body_A: RID, local_ref_A: Transform3D, body_B: RID, local_ref_B: Transform3D) -> void: pass

  ## Sets the priority value of the Joint3D.
  func joint_set_solver_priority(joint: RID, priority: int) -> void: pass

  ## Returns the magnitude of the force applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies. `PinJoint3D` has no rotational constraint, so there is no equivalent `pin_joint_get_applied_torque` method.
  func pin_joint_get_applied_force(joint: RID) -> float: pass

  ## Returns position of the joint in the local space of body a of the joint.
  func pin_joint_get_local_a(joint: RID) -> Vector3: pass

  ## Returns position of the joint in the local space of body b of the joint.
  func pin_joint_get_local_b(joint: RID) -> Vector3: pass

  ## Gets a pin joint parameter.
  func pin_joint_get_param(joint: RID, param: int) -> float: pass

  ## Sets position of the joint in the local space of body a of the joint.
  func pin_joint_set_local_a(joint: RID, local_A: Vector3) -> void: pass

  ## Sets position of the joint in the local space of body b of the joint.
  func pin_joint_set_local_b(joint: RID, local_B: Vector3) -> void: pass

  ## Sets a pin joint parameter.
  func pin_joint_set_param(joint: RID, param: int, value: float) -> void: pass

  ## Creates a 3D separation ray shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the shape's `length` and `slide_on_slope` properties.
  func separation_ray_shape_create() -> RID: pass

  ## Activates or deactivates the 3D physics engine.
  func set_active(active: bool) -> void: pass

  ## Returns the shape data that configures the shape, such as the half-extents of a box or the triangles of a concave (trimesh) shape. See `shape_set_data` for the precise format of this data in each case.
  func shape_get_data(shape: RID) -> Variant: pass

  ## Returns the collision margin for the shape.
  func shape_get_margin(shape: RID) -> float: pass

  ## Returns the shape's type.
  func shape_get_type(shape: RID) -> int: pass

  ## Sets the shape data that configures the shape. The `data` to be passed depends on the shape's type (see `shape_get_type`):
  func shape_set_data(shape: RID, data: Variant) -> void: pass

  ## Sets the collision margin for the shape.
  func shape_set_margin(shape: RID, margin: float) -> void: pass

  ## Returns the magnitude of the force applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies.
  func slider_joint_get_applied_force(joint: RID) -> float: pass

  ## Returns the magnitude of the torque applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies.
  func slider_joint_get_applied_torque(joint: RID) -> float: pass

  ## Gets a slider joint parameter.
  func slider_joint_get_param(joint: RID, param: int) -> float: pass

  ## Gets a slider joint parameter.
  func slider_joint_set_param(joint: RID, param: int, value: float) -> void: pass

  ## Adds the given body to the list of bodies exempt from collisions.
  func soft_body_add_collision_exception(body: RID, body_b: RID) -> void: pass

  ## Distributes and applies a force to all points. A force is time dependent and meant to be applied every physics update.
  func soft_body_apply_central_force(body: RID, force: Vector3) -> void: pass

  ## Distributes and applies an impulse to all points.
  func soft_body_apply_central_impulse(body: RID, impulse: Vector3) -> void: pass

  ## Applies a force to a point. A force is time dependent and meant to be applied every physics update.
  func soft_body_apply_point_force(body: RID, point_index: int, force: Vector3) -> void: pass

  ## Applies an impulse to a point.
  func soft_body_apply_point_impulse(body: RID, point_index: int, impulse: Vector3) -> void: pass

  ## Creates a new soft body and returns its internal `RID`.
  func soft_body_create() -> RID: pass

  ## Returns the bounds of the given soft body in global coordinates.
  func soft_body_get_bounds(body: RID) -> AABB: pass

  ## Returns the physics layer or layers that the given soft body belongs to.
  func soft_body_get_collision_layer(body: RID) -> int: pass

  ## Returns the physics layer or layers that the given soft body can collide with.
  func soft_body_get_collision_mask(body: RID) -> int: pass

  ## Returns the damping coefficient of the given soft body.
  func soft_body_get_damping_coefficient(body: RID) -> float: pass

  ## Returns the drag coefficient of the given soft body.
  func soft_body_get_drag_coefficient(body: RID) -> float: pass

  ## Returns the linear stiffness of the given soft body.
  func soft_body_get_linear_stiffness(body: RID) -> float: pass

  ## Returns the current position of the given soft body point in global coordinates.
  func soft_body_get_point_global_position(body: RID, point_index: int) -> Vector3: pass

  ## Returns the pressure coefficient of the given soft body.
  func soft_body_get_pressure_coefficient(body: RID) -> float: pass

  ## Returns the shrinking factor of the given soft body.
  func soft_body_get_shrinking_factor(body: RID) -> float: pass

  ## Returns the simulation precision of the given soft body.
  func soft_body_get_simulation_precision(body: RID) -> int: pass

  ## Returns the `RID` of the space assigned to the given soft body.
  func soft_body_get_space(body: RID) -> RID: pass

  ## Returns the given soft body state.
  func soft_body_get_state(body: RID, state: int) -> Variant: pass

  ## Returns the total mass assigned to the given soft body.
  func soft_body_get_total_mass(body: RID) -> float: pass

  ## Returns whether the given soft body point is pinned.
  func soft_body_is_point_pinned(body: RID, point_index: int) -> bool: pass

  ## Moves the given soft body point to a position in global coordinates.
  func soft_body_move_point(body: RID, point_index: int, global_position: Vector3) -> void: pass

  ## Pins or unpins the given soft body point based on the value of `pin`.
  func soft_body_pin_point(body: RID, point_index: int, pin: bool) -> void: pass

  ## Unpins all points of the given soft body.
  func soft_body_remove_all_pinned_points(body: RID) -> void: pass

  ## Removes the given body from the list of bodies exempt from collisions.
  func soft_body_remove_collision_exception(body: RID, body_b: RID) -> void: pass

  ## Sets the physics layer or layers the given soft body belongs to.
  func soft_body_set_collision_layer(body: RID, layer: int) -> void: pass

  ## Sets the physics layer or layers the given soft body can collide with.
  func soft_body_set_collision_mask(body: RID, mask: int) -> void: pass

  ## Sets the damping coefficient of the given soft body. Higher values will slow down the body more noticeably when forces are applied.
  func soft_body_set_damping_coefficient(body: RID, damping_coefficient: float) -> void: pass

  ## Sets the drag coefficient of the given soft body. Higher values increase this body's air resistance.
  func soft_body_set_drag_coefficient(body: RID, drag_coefficient: float) -> void: pass

  ## Sets the linear stiffness of the given soft body. Higher values will result in a stiffer body, while lower values will increase the body's ability to bend. The value can be between `0.0` and `1.0` (inclusive).
  func soft_body_set_linear_stiffness(body: RID, stiffness: float) -> void: pass

  ## Sets the mesh of the given soft body.
  func soft_body_set_mesh(body: RID, mesh: RID) -> void: pass

  ## Sets the pressure coefficient of the given soft body. Simulates pressure build-up from inside this body. Higher values increase the strength of this effect.
  func soft_body_set_pressure_coefficient(body: RID, pressure_coefficient: float) -> void: pass

  ## Sets whether the given soft body will be pickable when using object picking.
  func soft_body_set_ray_pickable(body: RID, enable: bool) -> void: pass

  ## Sets the shrinking factor of the given soft body.
  func soft_body_set_shrinking_factor(body: RID, shrinking_factor: float) -> void: pass

  ## Sets the simulation precision of the given soft body. Increasing this value will improve the resulting simulation, but can affect performance. Use with care.
  func soft_body_set_simulation_precision(body: RID, simulation_precision: int) -> void: pass

  ## Assigns a space to the given soft body (see `space_create`).
  func soft_body_set_space(body: RID, space: RID) -> void: pass

  ## Sets the given body state for the given body.
  func soft_body_set_state(body: RID, state: int, variant: Variant) -> void: pass

  ## Sets the total mass for the given soft body.
  func soft_body_set_total_mass(body: RID, total_mass: float) -> void: pass

  ## Sets the global transform of the given soft body.
  func soft_body_set_transform(body: RID, transform: Transform3D) -> void: pass

  ## Requests that the physics server updates the rendering server with the latest positions of the given soft body's points through the `rendering_server_handler` interface.
  func soft_body_update_rendering_server(body: RID, rendering_server_handler: PhysicsServer3DRenderingServerHandler) -> void: pass

  ## Creates a space. A space is a collection of parameters for the physics engine that can be assigned to an area or a body. It can be assigned to an area with `area_set_space`, or to a body with `body_set_space`.
  func space_create() -> RID: pass

  ## Returns the state of a space, a `PhysicsDirectSpaceState3D`. This object can be used to make collision/intersection queries.
  func space_get_direct_state(space: RID) -> PhysicsDirectSpaceState3D: pass

  ## Returns the value of a space parameter.
  func space_get_param(space: RID, param: int) -> float: pass

  ## Returns whether the space is active.
  func space_is_active(space: RID) -> bool: pass

  ## Marks a space as active. It will not have an effect, unless it is assigned to an area or body.
  func space_set_active(space: RID, active: bool) -> void: pass

  ## Sets the value for a space parameter. A list of available parameters is on the `SpaceParameter` constants.
  func space_set_param(space: RID, param: int, value: float) -> void: pass

  ## Creates a 3D sphere shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the sphere's radius.
  func sphere_shape_create() -> RID: pass

  ## Creates a 3D world boundary shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the shape's normal direction and distance properties.
  func world_boundary_shape_create() -> RID: pass

  ## The `Joint3D` is a `PinJoint3D`.
  const JOINT_TYPE_PIN = 0

  ## The `Joint3D` is a `HingeJoint3D`.
  const JOINT_TYPE_HINGE = 1

  ## The `Joint3D` is a `SliderJoint3D`.
  const JOINT_TYPE_SLIDER = 2

  ## The `Joint3D` is a `ConeTwistJoint3D`.
  const JOINT_TYPE_CONE_TWIST = 3

  ## The `Joint3D` is a `Generic6DOFJoint3D`.
  const JOINT_TYPE_6DOF = 4

  ## Represents the size of the `JointType` enum.
  const JOINT_TYPE_MAX = 5

  ## The strength with which the pinned objects try to stay in positional relation to each other. The higher, the stronger.
  const PIN_JOINT_BIAS = 0

  ## The strength with which the pinned objects try to stay in velocity relation to each other. The higher, the stronger.
  const PIN_JOINT_DAMPING = 1

  ## If above 0, this value is the maximum value for an impulse that this Joint3D puts on its ends.
  const PIN_JOINT_IMPULSE_CLAMP = 2

  ## The speed with which the two bodies get pulled together when they move in different directions.
  const HINGE_JOINT_BIAS = 0

  ## The maximum rotation across the Hinge.
  const HINGE_JOINT_LIMIT_UPPER = 1

  ## The minimum rotation across the Hinge.
  const HINGE_JOINT_LIMIT_LOWER = 2

  ## The speed with which the rotation across the axis perpendicular to the hinge gets corrected.
  const HINGE_JOINT_LIMIT_BIAS = 3

  ## Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
  const HINGE_JOINT_LIMIT_SOFTNESS = 4

  ## The lower this value, the more the rotation gets slowed down.
  const HINGE_JOINT_LIMIT_RELAXATION = 5

  ## Target speed for the motor.
  const HINGE_JOINT_MOTOR_TARGET_VELOCITY = 6

  ## Maximum acceleration for the motor.
  const HINGE_JOINT_MOTOR_MAX_IMPULSE = 7

  ## If `true`, the Hinge has a maximum and a minimum rotation.
  const HINGE_JOINT_FLAG_USE_LIMIT = 0

  ## If `true`, a motor turns the Hinge.
  const HINGE_JOINT_FLAG_ENABLE_MOTOR = 1

  ## The maximum difference between the pivot points on their X axis before damping happens.
  const SLIDER_JOINT_LINEAR_LIMIT_UPPER = 0

  ## The minimum difference between the pivot points on their X axis before damping happens.
  const SLIDER_JOINT_LINEAR_LIMIT_LOWER = 1

  ## A factor applied to the movement across the slider axis once the limits get surpassed. The lower, the slower the movement.
  const SLIDER_JOINT_LINEAR_LIMIT_SOFTNESS = 2

  ## The amount of restitution once the limits are surpassed. The lower, the more velocity-energy gets lost.
  const SLIDER_JOINT_LINEAR_LIMIT_RESTITUTION = 3

  ## The amount of damping once the slider limits are surpassed.
  const SLIDER_JOINT_LINEAR_LIMIT_DAMPING = 4

  ## A factor applied to the movement across the slider axis as long as the slider is in the limits. The lower, the slower the movement.
  const SLIDER_JOINT_LINEAR_MOTION_SOFTNESS = 5

  ## The amount of restitution inside the slider limits.
  const SLIDER_JOINT_LINEAR_MOTION_RESTITUTION = 6

  ## The amount of damping inside the slider limits.
  const SLIDER_JOINT_LINEAR_MOTION_DAMPING = 7

  ## A factor applied to the movement across axes orthogonal to the slider.
  const SLIDER_JOINT_LINEAR_ORTHOGONAL_SOFTNESS = 8

  ## The amount of restitution when movement is across axes orthogonal to the slider.
  const SLIDER_JOINT_LINEAR_ORTHOGONAL_RESTITUTION = 9

  ## The amount of damping when movement is across axes orthogonal to the slider.
  const SLIDER_JOINT_LINEAR_ORTHOGONAL_DAMPING = 10

  ## The upper limit of rotation in the slider.
  const SLIDER_JOINT_ANGULAR_LIMIT_UPPER = 11

  ## The lower limit of rotation in the slider.
  const SLIDER_JOINT_ANGULAR_LIMIT_LOWER = 12

  ## A factor applied to the all rotation once the limit is surpassed.
  const SLIDER_JOINT_ANGULAR_LIMIT_SOFTNESS = 13

  ## The amount of restitution of the rotation when the limit is surpassed.
  const SLIDER_JOINT_ANGULAR_LIMIT_RESTITUTION = 14

  ## The amount of damping of the rotation when the limit is surpassed.
  const SLIDER_JOINT_ANGULAR_LIMIT_DAMPING = 15

  ## A factor that gets applied to the all rotation in the limits.
  const SLIDER_JOINT_ANGULAR_MOTION_SOFTNESS = 16

  ## The amount of restitution of the rotation in the limits.
  const SLIDER_JOINT_ANGULAR_MOTION_RESTITUTION = 17

  ## The amount of damping of the rotation in the limits.
  const SLIDER_JOINT_ANGULAR_MOTION_DAMPING = 18

  ## A factor that gets applied to the all rotation across axes orthogonal to the slider.
  const SLIDER_JOINT_ANGULAR_ORTHOGONAL_SOFTNESS = 19

  ## The amount of restitution of the rotation across axes orthogonal to the slider.
  const SLIDER_JOINT_ANGULAR_ORTHOGONAL_RESTITUTION = 20

  ## The amount of damping of the rotation across axes orthogonal to the slider.
  const SLIDER_JOINT_ANGULAR_ORTHOGONAL_DAMPING = 21

  ## Represents the size of the `SliderJointParam` enum.
  const SLIDER_JOINT_MAX = 22

  ## Swing is rotation from side to side, around the axis perpendicular to the twist axis.
  const CONE_TWIST_JOINT_SWING_SPAN = 0

  ## Twist is the rotation around the twist axis, this value defined how far the joint can twist. Twist is locked if below 0.05.
  const CONE_TWIST_JOINT_TWIST_SPAN = 1

  ## The speed with which the swing or twist will take place. The higher, the faster.
  const CONE_TWIST_JOINT_BIAS = 2

  ## The ease with which the Joint3D twists, if it's too low, it takes more force to twist the joint.
  const CONE_TWIST_JOINT_SOFTNESS = 3

  ## Defines, how fast the swing- and twist-speed-difference on both sides gets synced.
  const CONE_TWIST_JOINT_RELAXATION = 4

  ## The minimum difference between the pivot points' axes.
  const G6DOF_JOINT_LINEAR_LOWER_LIMIT = 0

  ## The maximum difference between the pivot points' axes.
  const G6DOF_JOINT_LINEAR_UPPER_LIMIT = 1

  ## A factor that gets applied to the movement across the axes. The lower, the slower the movement.
  const G6DOF_JOINT_LINEAR_LIMIT_SOFTNESS = 2

  ## The amount of restitution on the axes movement. The lower, the more velocity-energy gets lost.
  const G6DOF_JOINT_LINEAR_RESTITUTION = 3

  ## The amount of damping that happens at the linear motion across the axes.
  const G6DOF_JOINT_LINEAR_DAMPING = 4

  ## The velocity that the joint's linear motor will attempt to reach.
  const G6DOF_JOINT_LINEAR_MOTOR_TARGET_VELOCITY = 5

  ## The maximum force that the linear motor can apply while trying to reach the target velocity.
  const G6DOF_JOINT_LINEAR_MOTOR_FORCE_LIMIT = 6
  ## Select g6 dof joint linear spring stiffness in `G6DOFJointAxisParam`. Compare against the named constant when interpreting the returned setting.
  const G6DOF_JOINT_LINEAR_SPRING_STIFFNESS = 7
  ## Select g6 dof joint linear spring damping in `G6DOFJointAxisParam`. Compare against the named constant when interpreting the returned setting.
  const G6DOF_JOINT_LINEAR_SPRING_DAMPING = 8
  ## Select g6 dof joint linear spring equilibrium point in `G6DOFJointAxisParam`. Compare against the named constant when interpreting the returned setting.
  const G6DOF_JOINT_LINEAR_SPRING_EQUILIBRIUM_POINT = 9

  ## The minimum rotation in negative direction to break loose and rotate around the axes.
  const G6DOF_JOINT_ANGULAR_LOWER_LIMIT = 10

  ## The minimum rotation in positive direction to break loose and rotate around the axes.
  const G6DOF_JOINT_ANGULAR_UPPER_LIMIT = 11

  ## A factor that gets multiplied onto all rotations across the axes.
  const G6DOF_JOINT_ANGULAR_LIMIT_SOFTNESS = 12

  ## The amount of rotational damping across the axes. The lower, the more damping occurs.
  const G6DOF_JOINT_ANGULAR_DAMPING = 13

  ## The amount of rotational restitution across the axes. The lower, the more restitution occurs.
  const G6DOF_JOINT_ANGULAR_RESTITUTION = 14

  ## The maximum amount of force that can occur, when rotating around the axes.
  const G6DOF_JOINT_ANGULAR_FORCE_LIMIT = 15

  ## When correcting the crossing of limits in rotation across the axes, this error tolerance factor defines how much the correction gets slowed down. The lower, the slower.
  const G6DOF_JOINT_ANGULAR_ERP = 16

  ## Target speed for the motor at the axes.
  const G6DOF_JOINT_ANGULAR_MOTOR_TARGET_VELOCITY = 17

  ## Maximum acceleration for the motor at the axes.
  const G6DOF_JOINT_ANGULAR_MOTOR_FORCE_LIMIT = 18
  ## Select g6 dof joint angular spring stiffness in `G6DOFJointAxisParam`. Compare against the named constant when interpreting the returned setting.
  const G6DOF_JOINT_ANGULAR_SPRING_STIFFNESS = 19
  ## Select g6 dof joint angular spring damping in `G6DOFJointAxisParam`. Compare against the named constant when interpreting the returned setting.
  const G6DOF_JOINT_ANGULAR_SPRING_DAMPING = 20
  ## Select g6 dof joint angular spring equilibrium point in `G6DOFJointAxisParam`. Compare against the named constant when interpreting the returned setting.
  const G6DOF_JOINT_ANGULAR_SPRING_EQUILIBRIUM_POINT = 21

  ## The maximum force the joint can apply along this linear axis.
  const G6DOF_JOINT_LINEAR_DRIVE_FORCE_LIMIT = 22

  ## The maximum torque the joint can apply around this angular axis.
  const G6DOF_JOINT_ANGULAR_DRIVE_TORQUE_LIMIT = 23

  ## Represents the size of the `G6DOFJointAxisParam` enum.
  const G6DOF_JOINT_MAX = 24

  ## If set, linear motion is possible within the given limits.
  const G6DOF_JOINT_FLAG_ENABLE_LINEAR_LIMIT = 0

  ## If set, rotational motion is possible.
  const G6DOF_JOINT_FLAG_ENABLE_ANGULAR_LIMIT = 1
  ## Select g6 dof joint flag enable angular spring in `G6DOFJointAxisFlag`. Compare against the named constant when interpreting the returned setting.
  const G6DOF_JOINT_FLAG_ENABLE_ANGULAR_SPRING = 2
  ## Select g6 dof joint flag enable linear spring in `G6DOFJointAxisFlag`. Compare against the named constant when interpreting the returned setting.
  const G6DOF_JOINT_FLAG_ENABLE_LINEAR_SPRING = 3

  ## If set, there is a rotational or angular motor across these axes.
  const G6DOF_JOINT_FLAG_ENABLE_ANGULAR_MOTOR = 4

  ## If set, there is a rotational or angular motor across these axes.
  const G6DOF_JOINT_FLAG_ENABLE_MOTOR = 4

  ## If set, there is a linear motor on this axis that targets a specific velocity.
  const G6DOF_JOINT_FLAG_ENABLE_LINEAR_MOTOR = 5

  ## Represents the size of the `G6DOFJointAxisFlag` enum.
  const G6DOF_JOINT_FLAG_MAX = 6

  ## Constant for creating a world boundary shape (used by the `WorldBoundaryShape3D` resource).
  const SHAPE_WORLD_BOUNDARY = 0

  ## Constant for creating a separation ray shape (used by the `SeparationRayShape3D` resource).
  const SHAPE_SEPARATION_RAY = 1

  ## Constant for creating a sphere shape (used by the `SphereShape3D` resource).
  const SHAPE_SPHERE = 2

  ## Constant for creating a box shape (used by the `BoxShape3D` resource).
  const SHAPE_BOX = 3

  ## Constant for creating a capsule shape (used by the `CapsuleShape3D` resource).
  const SHAPE_CAPSULE = 4

  ## Constant for creating a cylinder shape (used by the `CylinderShape3D` resource).
  const SHAPE_CYLINDER = 5

  ## Constant for creating a convex polygon shape (used by the `ConvexPolygonShape3D` resource).
  const SHAPE_CONVEX_POLYGON = 6

  ## Constant for creating a concave polygon (trimesh) shape (used by the `ConcavePolygonShape3D` resource).
  const SHAPE_CONCAVE_POLYGON = 7

  ## Constant for creating a heightmap shape (used by the `HeightMapShape3D` resource).
  const SHAPE_HEIGHTMAP = 8

  ## Constant used internally for a soft body shape. Any attempt to create this kind of shape results in an error.
  const SHAPE_SOFT_BODY = 9

  ## Constant used internally for a custom shape. Any attempt to create this kind of shape results in an error when using Godot Physics or Jolt Physics.
  const SHAPE_CUSTOM = 10

  ## Constant to set/get gravity override mode in an area. See `AreaSpaceOverrideMode` for possible values.
  const AREA_PARAM_GRAVITY_OVERRIDE_MODE = 0

  ## Constant to set/get gravity strength in an area.
  const AREA_PARAM_GRAVITY = 1

  ## Constant to set/get gravity vector/center in an area.
  const AREA_PARAM_GRAVITY_VECTOR = 2

  ## Constant to set/get whether the gravity vector of an area is a direction, or a center point.
  const AREA_PARAM_GRAVITY_IS_POINT = 3

  ## Constant to set/get the distance at which the gravity strength is equal to the gravity controlled by `AREA_PARAM_GRAVITY`. For example, on a planet 100 meters in radius with a surface gravity of 4.0 m/s², set the gravity to 4.0 and the unit distance to 100.0. The gravity will have falloff according to the inverse square law, so in the example, at 200 meters from the center the gravity will be 1.0 m/s² (twice the distance, 1/4th the gravity), at 50 meters it will be 16.0 m/s² (half the distance, 4× the gravity), and so on.
  const AREA_PARAM_GRAVITY_POINT_UNIT_DISTANCE = 4

  ## Constant to set/get linear damping override mode in an area. See `AreaSpaceOverrideMode` for possible values.
  const AREA_PARAM_LINEAR_DAMP_OVERRIDE_MODE = 5

  ## Constant to set/get the linear damping factor of an area.
  const AREA_PARAM_LINEAR_DAMP = 6

  ## Constant to set/get angular damping override mode in an area. See `AreaSpaceOverrideMode` for possible values.
  const AREA_PARAM_ANGULAR_DAMP_OVERRIDE_MODE = 7

  ## Constant to set/get the angular damping factor of an area.
  const AREA_PARAM_ANGULAR_DAMP = 8

  ## Constant to set/get the priority (order of processing) of an area.
  const AREA_PARAM_PRIORITY = 9

  ## Constant to set/get the magnitude of area-specific wind force. This wind force only applies to `SoftBody3D` nodes. Other physics bodies are currently not affected by wind.
  const AREA_PARAM_WIND_FORCE_MAGNITUDE = 10

  ## Constant to set/get the 3D vector that specifies the origin from which an area-specific wind blows.
  const AREA_PARAM_WIND_SOURCE = 11

  ## Constant to set/get the 3D vector that specifies the direction in which an area-specific wind blows.
  const AREA_PARAM_WIND_DIRECTION = 12

  ## Constant to set/get the exponential rate at which wind force decreases with distance from its origin.
  const AREA_PARAM_WIND_ATTENUATION_FACTOR = 13

  ## This area does not affect gravity/damp. These are generally areas that exist only to detect collisions, and objects entering or exiting them.
  const AREA_SPACE_OVERRIDE_DISABLED = 0

  ## This area adds its gravity/damp values to whatever has been calculated so far. This way, many overlapping areas can combine their physics to make interesting effects.
  const AREA_SPACE_OVERRIDE_COMBINE = 1

  ## This area adds its gravity/damp values to whatever has been calculated so far. Then stops taking into account the rest of the areas, even the default one.
  const AREA_SPACE_OVERRIDE_COMBINE_REPLACE = 2

  ## This area replaces any gravity/damp, even the default one, and stops taking into account the rest of the areas.
  const AREA_SPACE_OVERRIDE_REPLACE = 3

  ## This area replaces any gravity/damp calculated so far, but keeps calculating the rest of the areas, down to the default one.
  const AREA_SPACE_OVERRIDE_REPLACE_COMBINE = 4

  ## Constant for static bodies. In this mode, a body can be only moved by user code and doesn't collide with other bodies along its path when moved.
  const BODY_MODE_STATIC = 0

  ## Constant for kinematic bodies. In this mode, a body can be only moved by user code and collides with other bodies along its path.
  const BODY_MODE_KINEMATIC = 1

  ## Constant for rigid bodies. In this mode, a body can be pushed by other bodies and has forces applied.
  const BODY_MODE_RIGID = 2

  ## Constant for linear rigid bodies. In this mode, a body can not rotate, and only its linear velocity is affected by external forces.
  const BODY_MODE_RIGID_LINEAR = 3

  ## Constant to set/get a body's bounce factor.
  const BODY_PARAM_BOUNCE = 0

  ## Constant to set/get a body's friction.
  const BODY_PARAM_FRICTION = 1

  ## Constant to set/get a body's mass.
  const BODY_PARAM_MASS = 2

  ## Constant to set/get a body's inertia.
  const BODY_PARAM_INERTIA = 3

  ## Constant to set/get a body's center of mass position in the body's local coordinate system.
  const BODY_PARAM_CENTER_OF_MASS = 4

  ## Constant to set/get a body's gravity multiplier.
  const BODY_PARAM_GRAVITY_SCALE = 5

  ## Constant to set/get a body's linear damping mode. See `BodyDampMode` for possible values.
  const BODY_PARAM_LINEAR_DAMP_MODE = 6

  ## Constant to set/get a body's angular damping mode. See `BodyDampMode` for possible values.
  const BODY_PARAM_ANGULAR_DAMP_MODE = 7

  ## Constant to set/get a body's linear damping factor.
  const BODY_PARAM_LINEAR_DAMP = 8

  ## Constant to set/get a body's angular damping factor.
  const BODY_PARAM_ANGULAR_DAMP = 9

  ## Represents the size of the `BodyParameter` enum.
  const BODY_PARAM_MAX = 10

  ## The body's damping value is added to any value set in areas or the default value.
  const BODY_DAMP_MODE_COMBINE = 0

  ## The body's damping value replaces any value set in areas or the default value.
  const BODY_DAMP_MODE_REPLACE = 1

  ## Constant to set/get the current transform matrix of the body.
  const BODY_STATE_TRANSFORM = 0

  ## Constant to set/get the current linear velocity of the body.
  const BODY_STATE_LINEAR_VELOCITY = 1

  ## Constant to set/get the current angular velocity of the body.
  const BODY_STATE_ANGULAR_VELOCITY = 2

  ## Constant to sleep/wake up a body, or to get whether it is sleeping.
  const BODY_STATE_SLEEPING = 3

  ## Constant to set/get whether the body can sleep.
  const BODY_STATE_CAN_SLEEP = 4

  ## The value of the first parameter and area callback function receives, when an object enters one of its shapes.
  const AREA_BODY_ADDED = 0

  ## The value of the first parameter and area callback function receives, when an object exits one of its shapes.
  const AREA_BODY_REMOVED = 1

  ## Constant to get the number of objects that are not sleeping.
  const INFO_ACTIVE_OBJECTS = 0

  ## Constant to get the number of possible collisions.
  const INFO_COLLISION_PAIRS = 1

  ## Constant to get the number of space regions where a collision could occur.
  const INFO_ISLAND_COUNT = 2

  ## Constant to set/get the maximum distance a pair of bodies has to move before their collision status has to be recalculated.
  const SPACE_PARAM_CONTACT_RECYCLE_RADIUS = 0

  ## Constant to set/get the maximum distance a shape can be from another before they are considered separated and the contact is discarded.
  const SPACE_PARAM_CONTACT_MAX_SEPARATION = 1

  ## Constant to set/get the maximum distance a shape can penetrate another shape before it is considered a collision.
  const SPACE_PARAM_CONTACT_MAX_ALLOWED_PENETRATION = 2

  ## Constant to set/get the default solver bias for all physics contacts. A solver bias is a factor controlling how much two objects "rebound", after overlapping, to avoid leaving them in that state because of numerical imprecision.
  const SPACE_PARAM_CONTACT_DEFAULT_BIAS = 3

  ## Constant to set/get the threshold linear velocity of activity. A body marked as potentially inactive for both linear and angular velocity will be put to sleep after the time given.
  const SPACE_PARAM_BODY_LINEAR_VELOCITY_SLEEP_THRESHOLD = 4

  ## Constant to set/get the threshold angular velocity of activity. A body marked as potentially inactive for both linear and angular velocity will be put to sleep after the time given.
  const SPACE_PARAM_BODY_ANGULAR_VELOCITY_SLEEP_THRESHOLD = 5

  ## Constant to set/get the maximum time of activity. A body marked as potentially inactive for both linear and angular velocity will be put to sleep after this time.
  const SPACE_PARAM_BODY_TIME_TO_SLEEP = 6

  ## Constant to set/get the number of solver iterations for contacts and constraints. The greater the number of iterations, the more accurate the collisions and constraints will be. However, a greater number of iterations requires more CPU power, which can decrease performance.
  const SPACE_PARAM_SOLVER_ITERATIONS = 7
  ## Select linear x motion when querying or setting a body axis lock.
  const BODY_AXIS_LINEAR_X = 1
  ## Select linear y motion when querying or setting a body axis lock.
  const BODY_AXIS_LINEAR_Y = 2
  ## Select linear z motion when querying or setting a body axis lock.
  const BODY_AXIS_LINEAR_Z = 4
  ## Select angular x motion when querying or setting a body axis lock.
  const BODY_AXIS_ANGULAR_X = 8
  ## Select angular y motion when querying or setting a body axis lock.
  const BODY_AXIS_ANGULAR_Y = 16
  ## Select angular z motion when querying or setting a body axis lock.
  const BODY_AXIS_ANGULAR_Z = 32
