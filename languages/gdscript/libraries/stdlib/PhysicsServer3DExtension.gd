## Provides virtual methods that can be overridden to create custom `PhysicsServer3D` implementations.
class PhysicsServer3DExtension extends PhysicsServer3D:

  ## Required implementation of `PhysicsServer3D.area_add_shape()`. Adds a shape to the area, along with a transform matrix. Shapes are usually referenced by their index, so you should track which shape has a given index.
  func _area_add_shape(area: RID, shape: RID, transform: Transform3D, disabled: bool) -> void: pass

  ## Required implementation of `PhysicsServer3D.area_attach_object_instance_id()`. Assigns the area to a descendant of `Object`, so it can exist in the node tree.
  func _area_attach_object_instance_id(area: RID, id: int) -> void: pass

  ## Required implementation of `PhysicsServer3D.area_clear_shapes()`. Removes all shapes from an area. It does not delete the shapes, so they can be reassigned later.
  func _area_clear_shapes(area: RID) -> void: pass

  ## Required implementation of `PhysicsServer3D.area_create()`. Creates a 3D area object in the physics server, and returns the `RID` that identifies it. The default settings for the created area include a collision layer and mask set to `1`, and `monitorable` set to `false`.
  func _area_create() -> RID: pass

  ## Required implementation of `PhysicsServer3D.area_get_collision_layer()`. Returns the physics layer or layers an area belongs to.
  func _area_get_collision_layer(area: RID) -> int: pass

  ## Required implementation of `PhysicsServer3D.area_get_collision_mask()`. Returns the physics layer or layers an area can contact with.
  func _area_get_collision_mask(area: RID) -> int: pass

  ## Required implementation of `PhysicsServer3D.area_get_object_instance_id()`. Gets the instance ID of the object the area is assigned to.
  func _area_get_object_instance_id(area: RID) -> int: pass

  ## Required implementation of `PhysicsServer3D.area_get_param()`. Returns an area parameter value. A list of available parameters is on the `AreaParameter` constants.
  func _area_get_param(area: RID, param: int) -> Variant: pass

  ## Required implementation of `PhysicsServer3D.area_get_shape()`. Returns the `RID` of the nth shape of an area.
  func _area_get_shape(area: RID, shape_idx: int) -> RID: pass

  ## Required implementation of `PhysicsServer3D.area_get_shape_count()`. Returns the number of shapes assigned to an area.
  func _area_get_shape_count(area: RID) -> int: pass

  ## Required implementation of `PhysicsServer3D.area_get_shape_transform()`. Returns the transform matrix of a shape within an area.
  func _area_get_shape_transform(area: RID, shape_idx: int) -> Transform3D: pass

  ## Required implementation of `PhysicsServer3D.area_get_space()`. Returns the space assigned to the area.
  func _area_get_space(area: RID) -> RID: pass

  ## Required implementation of `PhysicsServer3D.area_get_transform()`. Returns the transform matrix for an area.
  func _area_get_transform(area: RID) -> Transform3D: pass

  ## Required implementation of `PhysicsServer3D.area_remove_shape()`. Removes a shape from an area. It does not delete the shape, so it can be reassigned later.
  func _area_remove_shape(area: RID, shape_idx: int) -> void: pass

  ## Required implementation of `PhysicsServer3D.area_set_area_monitor_callback()`. Sets the area's area monitor callback. This callback will be called when any other (shape of an) area enters or exits (a shape of) the given area, and must take the following five parameters:
  func _area_set_area_monitor_callback(area: RID, callback: Callable) -> void: pass

  ## Required implementation of `PhysicsServer3D.area_set_collision_layer()`. Assigns the area to one or many physics layers.
  func _area_set_collision_layer(area: RID, layer: int) -> void: pass

  ## Required implementation of `PhysicsServer3D.area_set_collision_mask()`. Sets which physics layers the area will monitor.
  func _area_set_collision_mask(area: RID, mask: int) -> void: pass

  ## Required implementation of `PhysicsServer3D.area_set_monitor_callback()`. Sets the area's body monitor callback. This callback will be called when any other (shape of a) body enters or exits (a shape of) the given area, and must take the following five parameters:
  func _area_set_monitor_callback(area: RID, callback: Callable) -> void: pass
  ## Implement the backend hook for `area_set_monitorable`. Choose whether monitoring areas can detect this area. This is independent of whether this area monitors others.
  func _area_set_monitorable(area: RID, monitorable: bool) -> void: pass

  ## Required implementation of `PhysicsServer3D.area_set_param()`. Sets the value for an area parameter. A list of available parameters is on the `AreaParameter` constants.
  func _area_set_param(area: RID, param: int, value: Variant) -> void: pass

  ## Required implementation of `PhysicsServer3D.area_set_ray_pickable()`. Sets object pickable with rays.
  func _area_set_ray_pickable(area: RID, enable: bool) -> void: pass

  ## Required implementation of `PhysicsServer3D.area_set_shape()`. Substitutes a given area shape by another. The old shape is selected by its index, the new one by its `RID`.
  func _area_set_shape(area: RID, shape_idx: int, shape: RID) -> void: pass
  ## Implement the backend hook for `area_set_shape_disabled`. Enable or disable the collision shape at the specified index without removing it from the shape list.
  func _area_set_shape_disabled(area: RID, shape_idx: int, disabled: bool) -> void: pass

  ## Required implementation of `PhysicsServer3D.area_set_shape_transform()`. Sets the transform matrix for an area shape.
  func _area_set_shape_transform(area: RID, shape_idx: int, transform: Transform3D) -> void: pass

  ## Required implementation of `PhysicsServer3D.area_set_space()`. Assigns a space to the area.
  func _area_set_space(area: RID, space: RID) -> void: pass

  ## Required implementation of `PhysicsServer3D.area_set_transform()`. Sets the transform matrix for an area.
  func _area_set_transform(area: RID, transform: Transform3D) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_add_collision_exception()`. Adds a body to the list of bodies exempt from collisions.
  func _body_add_collision_exception(body: RID, excepted_body: RID) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_add_constant_central_force()`. Adds a constant directional force without affecting rotation that keeps being applied over time until cleared with `body_set_constant_force(body, Vector3(0, 0, 0))`.
  func _body_add_constant_central_force(body: RID, force: Vector3) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_add_constant_force()`. Adds a constant positioned force to the body that keeps being applied over time until cleared with `body_set_constant_force(body, Vector3(0, 0, 0))`.
  func _body_add_constant_force(body: RID, force: Vector3, position: Vector3) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_add_constant_torque()`. Adds a constant rotational force without affecting position that keeps being applied over time until cleared with `body_set_constant_torque(body, Vector3(0, 0, 0))`.
  func _body_add_constant_torque(body: RID, torque: Vector3) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_add_shape()`. Adds a shape to the body, along with a transform matrix. Shapes are usually referenced by their index, so you should track which shape has a given index.
  func _body_add_shape(body: RID, shape: RID, transform: Transform3D, disabled: bool) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_apply_central_force()`. Applies a directional force without affecting rotation. A force is time dependent and meant to be applied every physics update.
  func _body_apply_central_force(body: RID, force: Vector3) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_apply_central_impulse()`. Applies a directional impulse without affecting rotation.
  func _body_apply_central_impulse(body: RID, impulse: Vector3) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_apply_force()`. Applies a positioned force to the body. A force is time dependent and meant to be applied every physics update.
  func _body_apply_force(body: RID, force: Vector3, position: Vector3) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_apply_impulse()`. Applies a positioned impulse to the body.
  func _body_apply_impulse(body: RID, impulse: Vector3, position: Vector3) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_apply_torque()`. Applies a rotational force without affecting position. A force is time dependent and meant to be applied every physics update.
  func _body_apply_torque(body: RID, torque: Vector3) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_apply_torque_impulse()`. Applies a rotational impulse to the body without affecting the position.
  func _body_apply_torque_impulse(body: RID, impulse: Vector3) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_attach_object_instance_id()`. Assigns the body to a descendant of `Object`, so it can exist in the node tree.
  func _body_attach_object_instance_id(body: RID, id: int) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_clear_shapes()`. Removes all shapes from a body.
  func _body_clear_shapes(body: RID) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_create()`. Creates a 3D body object in the physics server, and returns the `RID` that identifies it. The default settings for the created area include a collision layer and mask set to `1`, and body mode set to `BODY_MODE_RIGID`.
  func _body_create() -> RID: pass
  ## Engine callback for body get collision exceptions in `PhysicsServer3DExtension`. Provide the result as `RID[]`.
  func _body_get_collision_exceptions(body: RID) -> RID[]: pass

  ## Required implementation of `PhysicsServer3D.body_get_collision_layer()`. Returns the physics layer or layers a body belongs to.
  func _body_get_collision_layer(body: RID) -> int: pass

  ## Required implementation of `PhysicsServer3D.body_get_collision_mask()`. Returns the physics layer or layers a body can collide with.
  func _body_get_collision_mask(body: RID) -> int: pass

  ## Required implementation of `PhysicsServer3D.body_get_collision_priority()`. Returns the body's collision priority.
  func _body_get_collision_priority(body: RID) -> float: pass

  ## Required implementation of `PhysicsServer3D.body_get_constant_force()`. Returns the body's total constant positional forces applied during each physics update.
  func _body_get_constant_force(body: RID) -> Vector3: pass

  ## Required implementation of `PhysicsServer3D.body_get_constant_torque()`. Returns the body's total constant rotational forces applied during each physics update.
  func _body_get_constant_torque(body: RID) -> Vector3: pass
  ## Engine callback for body get contacts reported depth threshold in `PhysicsServer3DExtension`. Provide the result as `float`.
  func _body_get_contacts_reported_depth_threshold(body: RID) -> float: pass

  ## Required implementation of `PhysicsServer3D.body_get_direct_state()`. Returns the `PhysicsDirectBodyState3D` of the body. Returns `null` if the body is destroyed or removed from the physics space.
  func _body_get_direct_state(body: RID) -> PhysicsDirectBodyState3D: pass

  ## Required implementation of `PhysicsServer3D.body_get_max_contacts_reported()`. Returns the maximum contacts that can be reported. See `body_set_max_contacts_reported`.
  func _body_get_max_contacts_reported(body: RID) -> int: pass

  ## Required implementation of `PhysicsServer3D.body_get_mode()`. Returns the body mode.
  func _body_get_mode(body: RID) -> int: pass

  ## Required implementation of `PhysicsServer3D.body_get_object_instance_id()`. Gets the instance ID of the object the area is assigned to.
  func _body_get_object_instance_id(body: RID) -> int: pass

  ## Required implementation of `PhysicsServer3D.body_get_param()`. Returns the value of a body parameter. A list of available parameters is on the `BodyParameter` constants.
  func _body_get_param(body: RID, param: int) -> Variant: pass

  ## Required implementation of `PhysicsServer3D.body_get_shape()`. Returns the `RID` of the nth shape of a body.
  func _body_get_shape(body: RID, shape_idx: int) -> RID: pass

  ## Required implementation of `PhysicsServer3D.body_get_shape_count()`. Returns the number of shapes assigned to a body.
  func _body_get_shape_count(body: RID) -> int: pass

  ## Required implementation of `PhysicsServer3D.body_get_shape_transform()`. Returns the transform matrix of a body shape.
  func _body_get_shape_transform(body: RID, shape_idx: int) -> Transform3D: pass

  ## Required implementation of `PhysicsServer3D.body_get_space()`. Returns the `RID` of the space assigned to a body.
  func _body_get_space(body: RID) -> RID: pass

  ## Required implementation of `PhysicsServer3D.body_get_state()`. Returns a body state.
  func _body_get_state(body: RID, state: int) -> Variant: pass
  ## Engine callback for body get user flags in `PhysicsServer3DExtension`. Provide the result as `int`.
  func _body_get_user_flags(body: RID) -> int: pass
  ## Implement the backend hook for `body_is_axis_locked`. Return whether motion along or about the requested body axis is locked.
  func _body_is_axis_locked(body: RID, axis: int) -> bool: pass

  ## Required implementation of `PhysicsServer3D.body_is_continuous_collision_detection_enabled()`. If `true`, the continuous collision detection mode is enabled.
  func _body_is_continuous_collision_detection_enabled(body: RID) -> bool: pass

  ## Required implementation of `PhysicsServer3D.body_is_omitting_force_integration()`. Returns `true` if the body is omitting the standard force integration. See `body_set_omit_force_integration`.
  func _body_is_omitting_force_integration(body: RID) -> bool: pass

  ## Required implementation of `PhysicsServer3D.body_remove_collision_exception()`. Removes a body from the list of bodies exempt from collisions.
  func _body_remove_collision_exception(body: RID, excepted_body: RID) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_remove_shape()`. Removes a shape from a body. The shape is not deleted, so it can be reused afterwards.
  func _body_remove_shape(body: RID, shape_idx: int) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_reset_mass_properties()`. Restores the default inertia and center of mass based on shapes to cancel any custom values previously set using `body_set_param`.
  func _body_reset_mass_properties(body: RID) -> void: pass
  ## Implement the backend hook for `body_set_axis_lock`. Lock or unlock a linear or angular degree of freedom on the body. Choose the axis with `BODY_AXIS_*`.
  func _body_set_axis_lock(body: RID, axis: int, lock: bool) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_set_axis_velocity()`. Sets an axis velocity. The velocity in the given vector axis will be set as the given vector length. This is useful for jumping behavior.
  func _body_set_axis_velocity(body: RID, axis_velocity: Vector3) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_set_collision_layer()`. Sets the physics layer or layers a body belongs to.
  func _body_set_collision_layer(body: RID, layer: int) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_set_collision_mask()`. Sets the physics layer or layers a body can collide with.
  func _body_set_collision_mask(body: RID, mask: int) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_set_collision_priority()`. Sets the body's collision priority.
  func _body_set_collision_priority(body: RID, priority: float) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_set_constant_force()`. Sets the body's total constant positional forces applied during each physics update.
  func _body_set_constant_force(body: RID, force: Vector3) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_set_constant_torque()`. Sets the body's total constant rotational forces applied during each physics update.
  func _body_set_constant_torque(body: RID, torque: Vector3) -> void: pass
  ## Engine callback for body set contacts reported depth threshold in `PhysicsServer3DExtension`. Implement this hook in the backend to respond to the engine request.
  func _body_set_contacts_reported_depth_threshold(body: RID, threshold: float) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_set_enable_continuous_collision_detection()`. If `true`, the continuous collision detection mode is enabled.
  func _body_set_enable_continuous_collision_detection(body: RID, enable: bool) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_set_force_integration_callback()`. Sets the body's custom force integration callback function to `callable`. Use an empty `Callable` ([code skip-lint]Callable()[/code]) to clear the custom callback.
  func _body_set_force_integration_callback(body: RID, callable: Callable, userdata: Variant) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_set_max_contacts_reported()`. Sets the maximum contacts to report. Bodies can keep a log of the contacts with other bodies. This is enabled by setting the maximum number of contacts reported to a number greater than 0.
  func _body_set_max_contacts_reported(body: RID, amount: int) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_set_mode()`. Sets the body mode.
  func _body_set_mode(body: RID, mode: int) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_set_omit_force_integration()`. Sets whether the body omits the standard force integration. If `enable` is `true`, the body will not automatically use applied forces, torques, and damping to update the body's linear and angular velocity. In this case, `body_set_force_integration_callback` can be used to manually update the linear and angular velocity instead.
  func _body_set_omit_force_integration(body: RID, enable: bool) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_set_param()`. Sets a body parameter. A list of available parameters is on the `BodyParameter` constants.
  func _body_set_param(body: RID, param: int, value: Variant) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_set_ray_pickable()`. Sets the body pickable with rays if `enable` is set.
  func _body_set_ray_pickable(body: RID, enable: bool) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_set_shape()`. Substitutes a given body shape by another. The old shape is selected by its index, the new one by its `RID`.
  func _body_set_shape(body: RID, shape_idx: int, shape: RID) -> void: pass
  ## Implement the backend hook for `body_set_shape_disabled`. Enable or disable the collision shape at the specified index without removing it from the shape list.
  func _body_set_shape_disabled(body: RID, shape_idx: int, disabled: bool) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_set_shape_transform()`. Sets the transform matrix for a body shape.
  func _body_set_shape_transform(body: RID, shape_idx: int, transform: Transform3D) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_set_space()`. Assigns a space to the body (see `space_create`).
  func _body_set_space(body: RID, space: RID) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_set_state()`. Sets a body state.
  func _body_set_state(body: RID, state: int, value: Variant) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_set_state_sync_callback()`. Sets the body's state synchronization callback function to `callable`. Use an empty `Callable` ([code skip-lint]Callable()[/code]) to clear the callback.
  func _body_set_state_sync_callback(body: RID, callable: Callable) -> void: pass
  ## Engine callback for body set user flags in `PhysicsServer3DExtension`. Implement this hook in the backend to respond to the engine request.
  func _body_set_user_flags(body: RID, flags: int) -> void: pass

  ## Required implementation of `PhysicsServer3D.body_test_motion()`. Returns `true` if a collision would result from moving along a motion vector from a given point in space. `PhysicsTestMotionParameters3D` is passed to set motion parameters. `PhysicsTestMotionResult3D` can be passed to return additional information.
  func _body_test_motion(body: RID, from: Transform3D, motion: Vector3, margin: float, max_collisions: int, collide_separation_ray: bool, recovery_as_collision: bool, r_result: PhysicsServer3DExtensionMotionResult*) -> bool: pass

  ## Required implementation of `PhysicsServer3D.box_shape_create()`. Creates a 3D box shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the box's half-extents.
  func _box_shape_create() -> RID: pass

  ## Required implementation of `PhysicsServer3D.capsule_shape_create()`. Creates a 3D capsule shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the capsule's height and radius.
  func _capsule_shape_create() -> RID: pass

  ## Required implementation of `PhysicsServer3D.concave_polygon_shape_create()`. Creates a 3D concave polygon shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the concave polygon's triangles.
  func _concave_polygon_shape_create() -> RID: pass

  ## Required implementation of `PhysicsServer3D.cone_twist_joint_get_applied_force()`. Returns the magnitude of the force applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies.
  func _cone_twist_joint_get_applied_force(joint: RID) -> float: pass

  ## Required implementation of `PhysicsServer3D.cone_twist_joint_get_applied_torque()`. Returns the magnitude of the torque applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies.
  func _cone_twist_joint_get_applied_torque(joint: RID) -> float: pass

  ## Required implementation of `PhysicsServer3D.cone_twist_joint_get_param()`. Gets a cone twist joint parameter.
  func _cone_twist_joint_get_param(joint: RID, param: int) -> float: pass

  ## Required implementation of `PhysicsServer3D.cone_twist_joint_set_param()`. Sets a cone twist joint parameter.
  func _cone_twist_joint_set_param(joint: RID, param: int, value: float) -> void: pass

  ## Required implementation of `PhysicsServer3D.convex_polygon_shape_create()`. Creates a 3D convex polygon shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the convex polygon's points.
  func _convex_polygon_shape_create() -> RID: pass

  ## Required implementation of `PhysicsServer3D.custom_shape_create()`. Creates a custom shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the shape's data.
  func _custom_shape_create() -> RID: pass

  ## Required implementation of `PhysicsServer3D.cylinder_shape_create()`. Creates a 3D cylinder shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the cylinder's height and radius.
  func _cylinder_shape_create() -> RID: pass
  ## Engine callback for end sync in `PhysicsServer3DExtension`. Implement this hook in the backend to respond to the engine request.
  func _end_sync() -> void: pass
  ## Release language resources when Godot shuts down the scripting backend.
  func _finish() -> void: pass
  ## Engine callback for flush queries in `PhysicsServer3DExtension`. Implement this hook in the backend to respond to the engine request.
  func _flush_queries() -> void: pass

  ## Required implementation of `PhysicsServer3D.free_rid()`. Destroys any of the objects created by PhysicsServer3D. If the `RID` passed is not one of the objects that can be created by PhysicsServer3D, an error will be sent to the console.
  func _free_rid(rid: RID) -> void: pass

  ## Required implementation of `PhysicsServer3D.generic_6dof_joint_get_angular_target_rotation()`. Returns the target angular orientation of a generic 6DOF joint as a body-space quaternion describing the desired orientation of body B relative to body A.
  func _generic_6dof_joint_get_angular_target_rotation(joint: RID) -> Quaternion: pass

  ## Required implementation of `PhysicsServer3D.generic_6dof_joint_get_applied_force()`. Returns the magnitude of the force applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies.
  func _generic_6dof_joint_get_applied_force(joint: RID) -> float: pass

  ## Required implementation of `PhysicsServer3D.generic_6dof_joint_get_applied_torque()`. Returns the magnitude of the torque applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies.
  func _generic_6dof_joint_get_applied_torque(joint: RID) -> float: pass

  ## Required implementation of `PhysicsServer3D.generic_6dof_joint_get_flag()`. Returns the value of a generic 6DOF joint flag.
  func _generic_6dof_joint_get_flag(joint: RID, axis: int, flag: int) -> bool: pass

  ## Required implementation of `PhysicsServer3D.generic_6dof_joint_get_param()`. Returns the value of a generic 6DOF joint parameter.
  func _generic_6dof_joint_get_param(joint: RID, axis: int, param: int) -> float: pass

  ## Required implementation of `PhysicsServer3D.generic_6dof_joint_set_angular_target_rotation()`. Sets the target angular orientation of a generic 6DOF joint as a body-space quaternion describing the desired orientation of body B relative to body A.
  func _generic_6dof_joint_set_angular_target_rotation(joint: RID, target_rotation: Quaternion) -> void: pass

  ## Required implementation of `PhysicsServer3D.generic_6dof_joint_set_flag()`. Sets the value of a given generic 6DOF joint flag.
  func _generic_6dof_joint_set_flag(joint: RID, axis: int, flag: int, enable: bool) -> void: pass

  ## Required implementation of `PhysicsServer3D.generic_6dof_joint_set_param()`. Sets the value of a given generic 6DOF joint parameter.
  func _generic_6dof_joint_set_param(joint: RID, axis: int, param: int, value: float) -> void: pass

  ## Required implementation of `PhysicsServer3D.get_process_info()`. Returns the value of a physics engine state specified by `process_info`.
  func _get_process_info(process_info: int) -> int: pass

  ## Required implementation of `PhysicsServer3D.heightmap_shape_create()`. Creates a 3D heightmap shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the heightmap's data.
  func _heightmap_shape_create() -> RID: pass

  ## Required implementation of `PhysicsServer3D.hinge_joint_get_applied_force()`. Returns the magnitude of the force applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies.
  func _hinge_joint_get_applied_force(joint: RID) -> float: pass

  ## Required implementation of `PhysicsServer3D.hinge_joint_get_applied_torque()`. Returns the magnitude of the torque applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies.
  func _hinge_joint_get_applied_torque(joint: RID) -> float: pass

  ## Required implementation of `PhysicsServer3D.hinge_joint_get_flag()`. Gets a hinge joint flag.
  func _hinge_joint_get_flag(joint: RID, flag: int) -> bool: pass

  ## Required implementation of `PhysicsServer3D.hinge_joint_get_param()`. Gets a hinge joint parameter.
  func _hinge_joint_get_param(joint: RID, param: int) -> float: pass

  ## Required implementation of `PhysicsServer3D.hinge_joint_set_flag()`. Sets a hinge joint flag.
  func _hinge_joint_set_flag(joint: RID, flag: int, enabled: bool) -> void: pass

  ## Required implementation of `PhysicsServer3D.hinge_joint_set_param()`. Sets a hinge joint parameter.
  func _hinge_joint_set_param(joint: RID, param: int, value: float) -> void: pass
  ## Initialize the scripting backend before Godot starts using the language.
  func _init() -> void: pass
  ## Report whether this backend is flushing queries when Godot queries `PhysicsServer3DExtension`.
  func _is_flushing_queries() -> bool: pass
  ## Implement the backend hook for `joint_clear`. Remove the joint configuration while retaining its RID for reuse.
  func _joint_clear(joint: RID) -> void: pass
  ## Implement the backend hook for `joint_create`. Allocate a physics joint and return its RID. Configure the joint type and bodies before use and release the RID with `free_rid()`.
  func _joint_create() -> RID: pass

  ## Required implementation of `PhysicsServer3D.joint_disable_collisions_between_bodies()`. Sets whether the bodies attached to the `Joint3D` will collide with each other.
  func _joint_disable_collisions_between_bodies(joint: RID, disable: bool) -> void: pass

  ## Required implementation of `PhysicsServer3D.joint_get_solver_priority()`. Gets the priority value of the Joint3D.
  func _joint_get_solver_priority(joint: RID) -> int: pass

  ## Required implementation of `PhysicsServer3D.joint_get_type()`. Returns the type of the Joint3D.
  func _joint_get_type(joint: RID) -> int: pass

  ## Required implementation of `PhysicsServer3D.joint_is_disabled_collisions_between_bodies()`. Returns whether the bodies attached to the `Joint3D` will collide with each other.
  func _joint_is_disabled_collisions_between_bodies(joint: RID) -> bool: pass
  ## Engine callback for joint make cone twist in `PhysicsServer3DExtension`. Implement this hook in the backend to respond to the engine request.
  func _joint_make_cone_twist(joint: RID, body_A: RID, local_ref_A: Transform3D, body_B: RID, local_ref_B: Transform3D) -> void: pass

  ## Required implementation of `PhysicsServer3D.joint_make_generic_6dof()`. Make the joint a generic six degrees of freedom (6DOF) joint. Use `generic_6dof_joint_set_flag` and `generic_6dof_joint_set_param` to set the joint's flags and parameters respectively.
  func _joint_make_generic_6dof(joint: RID, body_A: RID, local_ref_A: Transform3D, body_B: RID, local_ref_B: Transform3D) -> void: pass
  ## Engine callback for joint make hinge in `PhysicsServer3DExtension`. Implement this hook in the backend to respond to the engine request.
  func _joint_make_hinge(joint: RID, body_A: RID, hinge_A: Transform3D, body_B: RID, hinge_B: Transform3D) -> void: pass
  ## Engine callback for joint make hinge simple in `PhysicsServer3DExtension`. Implement this hook in the backend to respond to the engine request.
  func _joint_make_hinge_simple(joint: RID, body_A: RID, pivot_A: Vector3, axis_A: Vector3, body_B: RID, pivot_B: Vector3, axis_B: Vector3) -> void: pass
  ## Engine callback for joint make pin in `PhysicsServer3DExtension`. Implement this hook in the backend to respond to the engine request.
  func _joint_make_pin(joint: RID, body_A: RID, local_A: Vector3, body_B: RID, local_B: Vector3) -> void: pass
  ## Engine callback for joint make slider in `PhysicsServer3DExtension`. Implement this hook in the backend to respond to the engine request.
  func _joint_make_slider(joint: RID, body_A: RID, local_ref_A: Transform3D, body_B: RID, local_ref_B: Transform3D) -> void: pass

  ## Required implementation of `PhysicsServer3D.joint_set_solver_priority()`. Sets the priority value of the Joint3D.
  func _joint_set_solver_priority(joint: RID, priority: int) -> void: pass

  ## Required implementation of `PhysicsServer3D.pin_joint_get_applied_force()`. Returns the magnitude of the force applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies. `PinJoint3D` has no rotational constraint, so there is no equivalent `pin_joint_get_applied_torque` method.
  func _pin_joint_get_applied_force(joint: RID) -> float: pass

  ## Required implementation of `PhysicsServer3D.pin_joint_get_local_a()`. Returns position of the joint in the local space of body a of the joint.
  func _pin_joint_get_local_a(joint: RID) -> Vector3: pass

  ## Required implementation of `PhysicsServer3D.pin_joint_get_local_b()`. Returns position of the joint in the local space of body b of the joint.
  func _pin_joint_get_local_b(joint: RID) -> Vector3: pass

  ## Required implementation of `PhysicsServer3D.pin_joint_get_param()`. Gets a pin joint parameter.
  func _pin_joint_get_param(joint: RID, param: int) -> float: pass

  ## Required implementation of `PhysicsServer3D.pin_joint_set_local_a()`. Sets position of the joint in the local space of body a of the joint.
  func _pin_joint_set_local_a(joint: RID, local_A: Vector3) -> void: pass

  ## Required implementation of `PhysicsServer3D.pin_joint_set_local_b()`. Sets position of the joint in the local space of body b of the joint.
  func _pin_joint_set_local_b(joint: RID, local_B: Vector3) -> void: pass

  ## Required implementation of `PhysicsServer3D.pin_joint_set_param()`. Sets a pin joint parameter.
  func _pin_joint_set_param(joint: RID, param: int, value: float) -> void: pass

  ## Required implementation of `PhysicsServer3D.separation_ray_shape_create()`. Creates a 3D separation ray shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the shape's `length` and `slide_on_slope` properties.
  func _separation_ray_shape_create() -> RID: pass

  ## Required implementation of `PhysicsServer3D.set_active()`. Activates or deactivates the 3D physics engine.
  func _set_active(active: bool) -> void: pass
  ## Engine callback for shape get custom solver bias in `PhysicsServer3DExtension`. Provide the result as `float`.
  func _shape_get_custom_solver_bias(shape: RID) -> float: pass

  ## Required implementation of `PhysicsServer3D.shape_get_data()`. Returns the shape data that configures the shape, such as the half-extents of a box or the triangles of a concave (trimesh) shape. See `shape_set_data` for the precise format of this data in each case.
  func _shape_get_data(shape: RID) -> Variant: pass

  ## Required implementation of `PhysicsServer3D.shape_get_margin()`. Returns the collision margin for the shape.
  func _shape_get_margin(shape: RID) -> float: pass

  ## Required implementation of `PhysicsServer3D.shape_get_type()`. Returns the shape's type.
  func _shape_get_type(shape: RID) -> int: pass
  ## Engine callback for shape set custom solver bias in `PhysicsServer3DExtension`. Implement this hook in the backend to respond to the engine request.
  func _shape_set_custom_solver_bias(shape: RID, bias: float) -> void: pass

  ## Required implementation of `PhysicsServer3D.shape_set_data()`. Sets the shape data that configures the shape. The `data` to be passed depends on the shape's type (see `shape_get_type`):
  func _shape_set_data(shape: RID, data: Variant) -> void: pass

  ## Required implementation of `PhysicsServer3D.shape_set_margin()`. Sets the collision margin for the shape.
  func _shape_set_margin(shape: RID, margin: float) -> void: pass

  ## Required implementation of `PhysicsServer3D.slider_joint_get_applied_force()`. Returns the magnitude of the force applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies.
  func _slider_joint_get_applied_force(joint: RID) -> float: pass

  ## Required implementation of `PhysicsServer3D.slider_joint_get_applied_torque()`. Returns the magnitude of the torque applied to satisfy this joint. Returns `0.0` if the joint is not yet connected to two bodies.
  func _slider_joint_get_applied_torque(joint: RID) -> float: pass

  ## Required implementation of `PhysicsServer3D.slider_joint_get_param()`. Gets a slider joint parameter.
  func _slider_joint_get_param(joint: RID, param: int) -> float: pass

  ## Required implementation of `PhysicsServer3D.slider_joint_set_param()`. Gets a slider joint parameter.
  func _slider_joint_set_param(joint: RID, param: int, value: float) -> void: pass

  ## Required implementation of `PhysicsServer3D.soft_body_add_collision_exception()`. Adds the given body to the list of bodies exempt from collisions.
  func _soft_body_add_collision_exception(body: RID, body_b: RID) -> void: pass

  ## Required implementation of `PhysicsServer3D.soft_body_apply_central_force()`. Distributes and applies a force to all points. A force is time dependent and meant to be applied every physics update.
  func _soft_body_apply_central_force(body: RID, force: Vector3) -> void: pass

  ## Required implementation of `PhysicsServer3D.soft_body_apply_central_impulse()`. Distributes and applies an impulse to all points.
  func _soft_body_apply_central_impulse(body: RID, impulse: Vector3) -> void: pass

  ## Required implementation of `PhysicsServer3D.soft_body_apply_point_force()`. Applies a force to a point. A force is time dependent and meant to be applied every physics update.
  func _soft_body_apply_point_force(body: RID, point_index: int, force: Vector3) -> void: pass

  ## Required implementation of `PhysicsServer3D.soft_body_apply_point_impulse()`. Applies an impulse to a point.
  func _soft_body_apply_point_impulse(body: RID, point_index: int, impulse: Vector3) -> void: pass

  ## Required implementation of `PhysicsServer3D.soft_body_create()`. Creates a new soft body and returns its internal `RID`.
  func _soft_body_create() -> RID: pass

  ## Required implementation of `PhysicsServer3D.soft_body_get_bounds()`. Returns the bounds of the given soft body in global coordinates.
  func _soft_body_get_bounds(body: RID) -> AABB: pass
  ## Engine callback for soft body get collision exceptions in `PhysicsServer3DExtension`. Provide the result as `RID[]`.
  func _soft_body_get_collision_exceptions(body: RID) -> RID[]: pass

  ## Required implementation of `PhysicsServer3D.soft_body_get_collision_layer()`. Returns the physics layer or layers that the given soft body belongs to.
  func _soft_body_get_collision_layer(body: RID) -> int: pass

  ## Required implementation of `PhysicsServer3D.soft_body_get_collision_mask()`. Returns the physics layer or layers that the given soft body can collide with.
  func _soft_body_get_collision_mask(body: RID) -> int: pass

  ## Required implementation of `PhysicsServer3D.soft_body_get_damping_coefficient()`. Returns the damping coefficient of the given soft body.
  func _soft_body_get_damping_coefficient(body: RID) -> float: pass

  ## Required implementation of `PhysicsServer3D.soft_body_get_drag_coefficient()`. Returns the drag coefficient of the given soft body.
  func _soft_body_get_drag_coefficient(body: RID) -> float: pass

  ## Required implementation of `PhysicsServer3D.soft_body_get_linear_stiffness()`. Returns the linear stiffness of the given soft body.
  func _soft_body_get_linear_stiffness(body: RID) -> float: pass

  ## Required implementation of `PhysicsServer3D.soft_body_get_point_global_position()`. Returns the current position of the given soft body point in global coordinates.
  func _soft_body_get_point_global_position(body: RID, point_index: int) -> Vector3: pass

  ## Required implementation of `PhysicsServer3D.soft_body_get_pressure_coefficient()`. Returns the pressure coefficient of the given soft body.
  func _soft_body_get_pressure_coefficient(body: RID) -> float: pass

  ## Required implementation of `PhysicsServer3D.soft_body_get_shrinking_factor()`. Returns the shrinking factor of the given soft body.
  func _soft_body_get_shrinking_factor(body: RID) -> float: pass

  ## Required implementation of `PhysicsServer3D.soft_body_get_simulation_precision()`. Returns the simulation precision of the given soft body.
  func _soft_body_get_simulation_precision(body: RID) -> int: pass

  ## Required implementation of `PhysicsServer3D.soft_body_get_space()`. Returns the `RID` of the space assigned to the given soft body.
  func _soft_body_get_space(body: RID) -> RID: pass

  ## Required implementation of `PhysicsServer3D.soft_body_get_state()`. Returns the given soft body state.
  func _soft_body_get_state(body: RID, state: int) -> Variant: pass

  ## Required implementation of `PhysicsServer3D.soft_body_get_total_mass()`. Returns the total mass assigned to the given soft body.
  func _soft_body_get_total_mass(body: RID) -> float: pass

  ## Required implementation of `PhysicsServer3D.soft_body_is_point_pinned()`. Returns whether the given soft body point is pinned.
  func _soft_body_is_point_pinned(body: RID, point_index: int) -> bool: pass

  ## Required implementation of `PhysicsServer3D.soft_body_move_point()`. Moves the given soft body point to a position in global coordinates.
  func _soft_body_move_point(body: RID, point_index: int, global_position: Vector3) -> void: pass

  ## Required implementation of `PhysicsServer3D.soft_body_pin_point()`. Pins or unpins the given soft body point based on the value of `pin`.
  func _soft_body_pin_point(body: RID, point_index: int, pin: bool) -> void: pass

  ## Required implementation of `PhysicsServer3D.soft_body_remove_all_pinned_points()`. Unpins all points of the given soft body.
  func _soft_body_remove_all_pinned_points(body: RID) -> void: pass

  ## Required implementation of `PhysicsServer3D.soft_body_remove_collision_exception()`. Removes the given body from the list of bodies exempt from collisions.
  func _soft_body_remove_collision_exception(body: RID, body_b: RID) -> void: pass

  ## Required implementation of `PhysicsServer3D.soft_body_set_collision_layer()`. Sets the physics layer or layers the given soft body belongs to.
  func _soft_body_set_collision_layer(body: RID, layer: int) -> void: pass

  ## Required implementation of `PhysicsServer3D.soft_body_set_collision_mask()`. Sets the physics layer or layers the given soft body can collide with.
  func _soft_body_set_collision_mask(body: RID, mask: int) -> void: pass

  ## Required implementation of `PhysicsServer3D.soft_body_set_damping_coefficient()`. Sets the damping coefficient of the given soft body. Higher values will slow down the body more noticeably when forces are applied.
  func _soft_body_set_damping_coefficient(body: RID, damping_coefficient: float) -> void: pass

  ## Required implementation of `PhysicsServer3D.soft_body_set_drag_coefficient()`. Sets the drag coefficient of the given soft body. Higher values increase this body's air resistance.
  func _soft_body_set_drag_coefficient(body: RID, drag_coefficient: float) -> void: pass

  ## Required implementation of `PhysicsServer3D.soft_body_set_linear_stiffness()`. Sets the linear stiffness of the given soft body. Higher values will result in a stiffer body, while lower values will increase the body's ability to bend. The value can be between `0.0` and `1.0` (inclusive).
  func _soft_body_set_linear_stiffness(body: RID, linear_stiffness: float) -> void: pass

  ## Required implementation of `PhysicsServer3D.soft_body_set_mesh()`. Sets the mesh of the given soft body.
  func _soft_body_set_mesh(body: RID, mesh: RID) -> void: pass

  ## Required implementation of `PhysicsServer3D.soft_body_set_pressure_coefficient()`. Sets the pressure coefficient of the given soft body. Simulates pressure build-up from inside this body. Higher values increase the strength of this effect.
  func _soft_body_set_pressure_coefficient(body: RID, pressure_coefficient: float) -> void: pass

  ## Required implementation of `PhysicsServer3D.soft_body_set_ray_pickable()`. Sets whether the given soft body will be pickable when using object picking.
  func _soft_body_set_ray_pickable(body: RID, enable: bool) -> void: pass

  ## Required implementation of `PhysicsServer3D.soft_body_set_shrinking_factor()`. Sets the shrinking factor of the given soft body.
  func _soft_body_set_shrinking_factor(body: RID, shrinking_factor: float) -> void: pass

  ## Required implementation of `PhysicsServer3D.soft_body_set_simulation_precision()`. Sets the simulation precision of the given soft body. Increasing this value will improve the resulting simulation, but can affect performance. Use with care.
  func _soft_body_set_simulation_precision(body: RID, simulation_precision: int) -> void: pass

  ## Required implementation of `PhysicsServer3D.soft_body_set_space()`. Assigns a space to the given soft body (see `space_create`).
  func _soft_body_set_space(body: RID, space: RID) -> void: pass

  ## Required implementation of `PhysicsServer3D.soft_body_set_state()`. Sets the given body state for the given body.
  func _soft_body_set_state(body: RID, state: int, variant: Variant) -> void: pass

  ## Required implementation of `PhysicsServer3D.soft_body_set_total_mass()`. Sets the total mass for the given soft body.
  func _soft_body_set_total_mass(body: RID, total_mass: float) -> void: pass

  ## Required implementation of `PhysicsServer3D.soft_body_set_transform()`. Sets the global transform of the given soft body.
  func _soft_body_set_transform(body: RID, transform: Transform3D) -> void: pass

  ## Required implementation of `PhysicsServer3D.soft_body_update_rendering_server()`. Requests that the physics server updates the rendering server with the latest positions of the given soft body's points through the `rendering_server_handler` interface.
  func _soft_body_update_rendering_server(body: RID, rendering_server_handler: PhysicsServer3DRenderingServerHandler) -> void: pass

  ## Required implementation of `PhysicsServer3D.space_create()`. Creates a space. A space is a collection of parameters for the physics engine that can be assigned to an area or a body. It can be assigned to an area with `area_set_space`, or to a body with `body_set_space`.
  func _space_create() -> RID: pass
  ## Engine callback for space get contact count in `PhysicsServer3DExtension`. Provide the result as `int`.
  func _space_get_contact_count(space: RID) -> int: pass
  ## Engine callback for space get contacts in `PhysicsServer3DExtension`. Provide the result as `PackedVector3Array`.
  func _space_get_contacts(space: RID) -> PackedVector3Array: pass

  ## Required implementation of `PhysicsServer3D.space_get_direct_state()`. Returns the state of a space, a `PhysicsDirectSpaceState3D`. This object can be used to make collision/intersection queries.
  func _space_get_direct_state(space: RID) -> PhysicsDirectSpaceState3D: pass

  ## Required implementation of `PhysicsServer3D.space_get_param()`. Returns the value of a space parameter.
  func _space_get_param(space: RID, param: int) -> float: pass

  ## Required implementation of `PhysicsServer3D.space_is_active()`. Returns whether the space is active.
  func _space_is_active(space: RID) -> bool: pass

  ## Required implementation of `PhysicsServer3D.space_set_active()`. Marks a space as active. It will not have an effect, unless it is assigned to an area or body.
  func _space_set_active(space: RID, active: bool) -> void: pass
  ## Engine callback for space set debug contacts in `PhysicsServer3DExtension`. Implement this hook in the backend to respond to the engine request.
  func _space_set_debug_contacts(space: RID, max_contacts: int) -> void: pass

  ## Required implementation of `PhysicsServer3D.space_set_param()`. Sets the value for a space parameter. A list of available parameters is on the `SpaceParameter` constants.
  func _space_set_param(space: RID, param: int, value: float) -> void: pass

  ## Required implementation of `PhysicsServer3D.sphere_shape_create()`. Creates a 3D sphere shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the sphere's radius.
  func _sphere_shape_create() -> RID: pass
  ## Engine callback for step in `PhysicsServer3DExtension`. Implement this hook in the backend to respond to the engine request.
  func _step(step: float) -> void: pass
  ## Engine callback for sync in `PhysicsServer3DExtension`. Implement this hook in the backend to respond to the engine request.
  func _sync() -> void: pass

  ## Required implementation of `PhysicsServer3D.world_boundary_shape_create()`. Creates a 3D world boundary shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the shape's normal direction and distance properties.
  func _world_boundary_shape_create() -> RID: pass
  ## Report whether this backend body test motion is excluding body when Godot queries `PhysicsServer3DExtension`.
  func body_test_motion_is_excluding_body(body: RID) -> bool: pass
  ## Report whether this backend body test motion is excluding object when Godot queries `PhysicsServer3DExtension`.
  func body_test_motion_is_excluding_object(object: int) -> bool: pass
