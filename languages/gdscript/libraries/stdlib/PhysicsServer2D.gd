## A server interface for low-level 2D physics access.
class PhysicsServer2D extends Object:

  ## Adds a shape to the area, with the given local transform. The shape (together with its `transform` and `disabled` properties) is added to an array of shapes, and the shapes of an area are usually referenced by their index in this array.
  func area_add_shape(area: RID, shape: RID, transform: Transform2D = Transform2D(1, 0, 0, 1, 0, 0), disabled: bool = false) -> void: pass

  ## Attaches the `ObjectID` of a canvas to the area. Use `Object.get_instance_id` to get the `ObjectID` of a `CanvasLayer`.
  func area_attach_canvas_instance_id(area: RID, id: int) -> void: pass

  ## Attaches the `ObjectID` of an `Object` to the area. Use `Object.get_instance_id` to get the `ObjectID` of a `CollisionObject2D`.
  func area_attach_object_instance_id(area: RID, id: int) -> void: pass

  ## Removes all shapes from the area. This does not delete the shapes themselves, so they can continue to be used elsewhere or added back later.
  func area_clear_shapes(area: RID) -> void: pass

  ## Creates a 2D area object in the physics server, and returns the `RID` that identifies it. The default settings for the created area include a collision layer and mask set to `1`, and `monitorable` set to `false`.
  func area_create() -> RID: pass

  ## Returns the `ObjectID` of the canvas attached to the area. Use [method @GlobalScope.instance_from_id] to retrieve a `CanvasLayer` from a nonzero `ObjectID`.
  func area_get_canvas_instance_id(area: RID) -> int: pass

  ## Returns the physics layer or layers the area belongs to, as a bitmask.
  func area_get_collision_layer(area: RID) -> int: pass

  ## Returns the physics layer or layers the area can contact with, as a bitmask.
  func area_get_collision_mask(area: RID) -> int: pass

  ## Returns the `ObjectID` attached to the area. Use [method @GlobalScope.instance_from_id] to retrieve an `Object` from a nonzero `ObjectID`.
  func area_get_object_instance_id(area: RID) -> int: pass

  ## Returns the value of the given area parameter.
  func area_get_param(area: RID, param: int) -> Variant: pass

  ## Returns the `RID` of the shape with the given index in the area's array of shapes.
  func area_get_shape(area: RID, shape_idx: int) -> RID: pass

  ## Returns the number of shapes added to the area.
  func area_get_shape_count(area: RID) -> int: pass

  ## Returns the local transform matrix of the shape with the given index in the area's array of shapes.
  func area_get_shape_transform(area: RID, shape_idx: int) -> Transform2D: pass

  ## Returns the `RID` of the space assigned to the area. Returns an empty `RID` if no space is assigned.
  func area_get_space(area: RID) -> RID: pass

  ## Returns the transform matrix of the area.
  func area_get_transform(area: RID) -> Transform2D: pass

  ## Removes the shape with the given index from the area's array of shapes. The shape itself is not deleted, so it can continue to be used elsewhere or added back later. As a result of this operation, the area's shapes which used to have indices higher than `shape_idx` will have their index decreased by one.
  func area_remove_shape(area: RID, shape_idx: int) -> void: pass

  ## Sets the area's area monitor callback. This callback will be called when any other (shape of an) area enters or exits (a shape of) the given area, and must take the following five parameters:
  func area_set_area_monitor_callback(area: RID, callback: Callable) -> void: pass

  ## Assigns the area to one or many physics layers, via a bitmask.
  func area_set_collision_layer(area: RID, layer: int) -> void: pass

  ## Sets which physics layers the area will monitor, via a bitmask.
  func area_set_collision_mask(area: RID, mask: int) -> void: pass

  ## Sets the area's body monitor callback. This callback will be called when any other (shape of a) body enters or exits (a shape of) the given area, and must take the following five parameters:
  func area_set_monitor_callback(area: RID, callback: Callable) -> void: pass

  ## Sets whether the area is monitorable or not. If `monitorable` is `true`, the area monitoring callback of other areas will be called when this area enters or exits them.
  func area_set_monitorable(area: RID, monitorable: bool) -> void: pass

  ## Sets the value of the given area parameter.
  func area_set_param(area: RID, param: int, value: Variant) -> void: pass

  ## Replaces the area's shape at the given index by another shape, while not affecting the `transform` and `disabled` properties at the same index.
  func area_set_shape(area: RID, shape_idx: int, shape: RID) -> void: pass

  ## Sets the disabled property of the area's shape with the given index. If `disabled` is `true`, then the shape will not detect any other shapes entering or exiting it.
  func area_set_shape_disabled(area: RID, shape_idx: int, disabled: bool) -> void: pass

  ## Sets the local transform matrix of the area's shape with the given index.
  func area_set_shape_transform(area: RID, shape_idx: int, transform: Transform2D) -> void: pass

  ## Adds the area to the given space, after removing the area from the previously assigned space (if any).
  func area_set_space(area: RID, space: RID) -> void: pass

  ## Sets the transform matrix of the area.
  func area_set_transform(area: RID, transform: Transform2D) -> void: pass

  ## Adds `excepted_body` to the body's list of collision exceptions, so that collisions with it are ignored.
  func body_add_collision_exception(body: RID, excepted_body: RID) -> void: pass

  ## Adds a constant directional force to the body. The force does not affect rotation. The force remains applied over time until cleared with `PhysicsServer2D.body_set_constant_force(body, Vector2(0, 0))`.
  func body_add_constant_central_force(body: RID, force: Vector2) -> void: pass

  ## Adds a constant positioned force to the body. The force can affect rotation if `position` is different from the body's center of mass. The force remains applied over time until cleared with `PhysicsServer2D.body_set_constant_force(body, Vector2(0, 0))`.
  func body_add_constant_force(body: RID, force: Vector2, position: Vector2 = Vector2(0, 0)) -> void: pass

  ## Adds a constant rotational force to the body. The force does not affect position. The force remains applied over time until cleared with `PhysicsServer2D.body_set_constant_torque(body, 0)`.
  func body_add_constant_torque(body: RID, torque: float) -> void: pass

  ## Adds a shape to the area, with the given local transform. The shape (together with its `transform` and `disabled` properties) is added to an array of shapes, and the shapes of a body are usually referenced by their index in this array.
  func body_add_shape(body: RID, shape: RID, transform: Transform2D = Transform2D(1, 0, 0, 1, 0, 0), disabled: bool = false) -> void: pass

  ## Applies a directional force to the body, at the body's center of mass. The force does not affect rotation. A force is time dependent and meant to be applied every physics update.
  func body_apply_central_force(body: RID, force: Vector2) -> void: pass

  ## Applies a directional impulse to the body, at the body's center of mass. The impulse does not affect rotation.
  func body_apply_central_impulse(body: RID, impulse: Vector2) -> void: pass

  ## Applies a positioned force to the body. The force can affect rotation if `position` is different from the body's center of mass. A force is time dependent and meant to be applied every physics update.
  func body_apply_force(body: RID, force: Vector2, position: Vector2 = Vector2(0, 0)) -> void: pass

  ## Applies a positioned impulse to the body. The impulse can affect rotation if `position` is different from the body's center of mass.
  func body_apply_impulse(body: RID, impulse: Vector2, position: Vector2 = Vector2(0, 0)) -> void: pass

  ## Applies a rotational force to the body. The force does not affect position. A force is time dependent and meant to be applied every physics update.
  func body_apply_torque(body: RID, torque: float) -> void: pass

  ## Applies a rotational impulse to the body. The impulse does not affect position.
  func body_apply_torque_impulse(body: RID, impulse: float) -> void: pass

  ## Attaches the `ObjectID` of a canvas to the body. Use `Object.get_instance_id` to get the `ObjectID` of a `CanvasLayer`.
  func body_attach_canvas_instance_id(body: RID, id: int) -> void: pass

  ## Attaches the `ObjectID` of an `Object` to the body. Use `Object.get_instance_id` to get the `ObjectID` of a `CollisionObject2D`.
  func body_attach_object_instance_id(body: RID, id: int) -> void: pass

  ## Removes all shapes from the body. This does not delete the shapes themselves, so they can continue to be used elsewhere or added back later.
  func body_clear_shapes(body: RID) -> void: pass

  ## Creates a 2D body object in the physics server, and returns the `RID` that identifies it. The default settings for the created area include a collision layer and mask set to `1`, and body mode set to `BODY_MODE_RIGID`.
  func body_create() -> RID: pass

  ## Returns the `ObjectID` of the canvas attached to the body. Use [method @GlobalScope.instance_from_id] to retrieve a `CanvasLayer` from a nonzero `ObjectID`.
  func body_get_canvas_instance_id(body: RID) -> int: pass

  ## Returns the physics layer or layers the body belongs to, as a bitmask.
  func body_get_collision_layer(body: RID) -> int: pass

  ## Returns the physics layer or layers the body can collide with, as a bitmask.
  func body_get_collision_mask(body: RID) -> int: pass

  ## Returns the body's collision priority. This is used in the depenetration phase of `body_test_motion`. The higher the priority is, the lower the penetration into the body will be.
  func body_get_collision_priority(body: RID) -> float: pass

  ## Returns the body's total constant positional force applied during each physics update.
  func body_get_constant_force(body: RID) -> Vector2: pass

  ## Returns the body's total constant rotational force applied during each physics update.
  func body_get_constant_torque(body: RID) -> float: pass

  ## Returns the body's continuous collision detection mode.
  func body_get_continuous_collision_detection_mode(body: RID) -> int: pass

  ## Returns the `PhysicsDirectBodyState2D` of the body. Returns `null` if the body is destroyed or not assigned to a space.
  func body_get_direct_state(body: RID) -> PhysicsDirectBodyState2D: pass

  ## Returns the maximum number of contacts that the body can report. See `body_set_max_contacts_reported`.
  func body_get_max_contacts_reported(body: RID) -> int: pass

  ## Returns the body's mode.
  func body_get_mode(body: RID) -> int: pass

  ## Returns the `ObjectID` attached to the body. Use [method @GlobalScope.instance_from_id] to retrieve an `Object` from a nonzero `ObjectID`.
  func body_get_object_instance_id(body: RID) -> int: pass

  ## Returns the value of the given body parameter.
  func body_get_param(body: RID, param: int) -> Variant: pass

  ## Returns the `RID` of the shape with the given index in the body's array of shapes.
  func body_get_shape(body: RID, shape_idx: int) -> RID: pass

  ## Returns the number of shapes added to the body.
  func body_get_shape_count(body: RID) -> int: pass

  ## Returns the local transform matrix of the shape with the given index in the area's array of shapes.
  func body_get_shape_transform(body: RID, shape_idx: int) -> Transform2D: pass

  ## Returns the `RID` of the space assigned to the body. Returns an empty `RID` if no space is assigned.
  func body_get_space(body: RID) -> RID: pass

  ## Returns the value of the given state of the body.
  func body_get_state(body: RID, state: int) -> Variant: pass

  ## Returns `true` if the body is omitting the standard force integration. See `body_set_omit_force_integration`.
  func body_is_omitting_force_integration(body: RID) -> bool: pass

  ## Removes `excepted_body` from the body's list of collision exceptions, so that collisions with it are no longer ignored.
  func body_remove_collision_exception(body: RID, excepted_body: RID) -> void: pass

  ## Removes the shape with the given index from the body's array of shapes. The shape itself is not deleted, so it can continue to be used elsewhere or added back later. As a result of this operation, the body's shapes which used to have indices higher than `shape_idx` will have their index decreased by one.
  func body_remove_shape(body: RID, shape_idx: int) -> void: pass

  ## Restores the default inertia and center of mass of the body based on its shapes. This undoes any custom values previously set using `body_set_param`.
  func body_reset_mass_properties(body: RID) -> void: pass

  ## Modifies the body's linear velocity so that its projection to the axis `axis_velocity.normalized()` is exactly `axis_velocity.length()`. This is useful for jumping behavior.
  func body_set_axis_velocity(body: RID, axis_velocity: Vector2) -> void: pass

  ## Sets the physics layer or layers the body belongs to, via a bitmask.
  func body_set_collision_layer(body: RID, layer: int) -> void: pass

  ## Sets the physics layer or layers the body can collide with, via a bitmask.
  func body_set_collision_mask(body: RID, mask: int) -> void: pass

  ## Sets the body's collision priority. This is used in the depenetration phase of `body_test_motion`. The higher the priority is, the lower the penetration into the body will be.
  func body_set_collision_priority(body: RID, priority: float) -> void: pass

  ## Sets the body's total constant positional force applied during each physics update.
  func body_set_constant_force(body: RID, force: Vector2) -> void: pass

  ## Sets the body's total constant rotational force applied during each physics update.
  func body_set_constant_torque(body: RID, torque: float) -> void: pass

  ## Sets the continuous collision detection mode.
  func body_set_continuous_collision_detection_mode(body: RID, mode: int) -> void: pass

  ## Sets the body's custom force integration callback function to `callable`. Use an empty `Callable` ([code skip-lint]Callable()[/code]) to clear the custom callback.
  func body_set_force_integration_callback(body: RID, callable: Callable, userdata: Variant = null) -> void: pass

  ## Sets the maximum number of contacts that the body can report. If `amount` is greater than zero, then the body will keep track of at most this many contacts with other bodies.
  func body_set_max_contacts_reported(body: RID, amount: int) -> void: pass

  ## Sets the body's mode.
  func body_set_mode(body: RID, mode: int) -> void: pass

  ## Sets whether the body omits the standard force integration. If `enable` is `true`, the body will not automatically use applied forces, torques, and damping to update the body's linear and angular velocity. In this case, `body_set_force_integration_callback` can be used to manually update the linear and angular velocity instead.
  func body_set_omit_force_integration(body: RID, enable: bool) -> void: pass

  ## Sets the value of the given body parameter.
  func body_set_param(body: RID, param: int, value: Variant) -> void: pass

  ## Replaces the body's shape at the given index by another shape, while not affecting the `transform`, `disabled`, and one-way collision properties at the same index.
  func body_set_shape(body: RID, shape_idx: int, shape: RID) -> void: pass

  ## Sets the one-way collision properties of the body's shape with the given index. If `enable` is `true`, the one-way collision direction given by `direction` in the shape's local space (that is `body_get_shape_transform(body, shape_idx).basis_xform(direction).normalized()` in the body's local space) will be used to ignore collisions with the shape in the opposite direction, and to ensure depenetration of kinematic bodies happens in this direction.
  func body_set_shape_as_one_way_collision(body: RID, shape_idx: int, enable: bool, margin: float, direction: Vector2 = Vector2(0, 1)) -> void: pass

  ## Sets the disabled property of the body's shape with the given index. If `disabled` is `true`, then the shape will be ignored in all collision detection.
  func body_set_shape_disabled(body: RID, shape_idx: int, disabled: bool) -> void: pass

  ## Sets the local transform matrix of the body's shape with the given index.
  func body_set_shape_transform(body: RID, shape_idx: int, transform: Transform2D) -> void: pass

  ## Adds the body to the given space, after removing the body from the previously assigned space (if any). If the body's mode is set to `BODY_MODE_RIGID`, then adding the body to a space will have the following additional effects:
  func body_set_space(body: RID, space: RID) -> void: pass

  ## Sets the value of a body's state.
  func body_set_state(body: RID, state: int, value: Variant) -> void: pass

  ## Sets the body's state synchronization callback function to `callable`. Use an empty `Callable` ([code skip-lint]Callable()[/code]) to clear the callback.
  func body_set_state_sync_callback(body: RID, callable: Callable) -> void: pass

  ## Returns `true` if a collision would result from moving the body along a motion vector from a given point in space. See `PhysicsTestMotionParameters2D` for the available motion parameters. Optionally a `PhysicsTestMotionResult2D` object can be passed, which will be used to store the information about the resulting collision.
  func body_test_motion(body: RID, parameters: PhysicsTestMotionParameters2D, result: PhysicsTestMotionResult2D = null) -> bool: pass

  ## Creates a 2D capsule shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the capsule's height and radius.
  func capsule_shape_create() -> RID: pass

  ## Creates a 2D circle shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the circle's radius.
  func circle_shape_create() -> RID: pass

  ## Creates a 2D concave polygon shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the concave polygon's segments.
  func concave_polygon_shape_create() -> RID: pass

  ## Creates a 2D convex polygon shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the convex polygon's points.
  func convex_polygon_shape_create() -> RID: pass

  ## Returns the value of the given damped spring joint parameter.
  func damped_spring_joint_get_param(joint: RID, param: int) -> float: pass

  ## Sets the value of the given damped spring joint parameter.
  func damped_spring_joint_set_param(joint: RID, param: int, value: float) -> void: pass

  ## Destroys any of the objects created by PhysicsServer2D. If the `RID` passed is not one of the objects that can be created by PhysicsServer2D, an error will be printed to the console.
  func free_rid(rid: RID) -> void: pass

  ## Returns the value of a physics engine state specified by `process_info`.
  func get_process_info(process_info: int) -> int: pass

  ## Destroys the joint with the given `RID`, creates a new uninitialized joint, and makes the `RID` refer to this new joint.
  func joint_clear(joint: RID) -> void: pass

  ## Creates a 2D joint in the physics server, and returns the `RID` that identifies it. To set the joint type, use `joint_make_damped_spring`, `joint_make_groove` or `joint_make_pin`. Use `joint_set_param` to set generic joint parameters.
  func joint_create() -> RID: pass

  ## Sets whether the bodies attached to the `Joint2D` will collide with each other.
  func joint_disable_collisions_between_bodies(joint: RID, disable: bool) -> void: pass

  ## Returns the value of the given joint parameter.
  func joint_get_param(joint: RID, param: int) -> float: pass

  ## Returns the joint's type.
  func joint_get_type(joint: RID) -> int: pass

  ## Returns whether the bodies attached to the `Joint2D` will collide with each other.
  func joint_is_disabled_collisions_between_bodies(joint: RID) -> bool: pass

  ## Makes the joint a damped spring joint, attached at the point `anchor_a` (given in global coordinates) on the body `body_a` and at the point `anchor_b` (given in global coordinates) on the body `body_b`. To set the parameters which are specific to the damped spring, see `damped_spring_joint_set_param`.
  func joint_make_damped_spring(joint: RID, anchor_a: Vector2, anchor_b: Vector2, body_a: RID, body_b: RID = RID()) -> void: pass

  ## Makes the joint a groove joint.
  func joint_make_groove(joint: RID, groove1_a: Vector2, groove2_a: Vector2, anchor_b: Vector2, body_a: RID = RID(), body_b: RID = RID()) -> void: pass

  ## Makes the joint a pin joint. If `body_b` is an empty `RID`, then `body_a` is pinned to the point `anchor` (given in global coordinates); otherwise, `body_a` is pinned to `body_b` at the point `anchor` (given in global coordinates). To set the parameters which are specific to the pin joint, see `pin_joint_set_param`.
  func joint_make_pin(joint: RID, anchor: Vector2, body_a: RID, body_b: RID = RID()) -> void: pass

  ## Sets the value of the given joint parameter.
  func joint_set_param(joint: RID, param: int, value: float) -> void: pass

  ## Gets a pin joint flag.
  func pin_joint_get_flag(joint: RID, flag: int) -> bool: pass

  ## Returns the value of a pin joint parameter.
  func pin_joint_get_param(joint: RID, param: int) -> float: pass

  ## Sets a pin joint flag.
  func pin_joint_set_flag(joint: RID, flag: int, enabled: bool) -> void: pass

  ## Sets a pin joint parameter.
  func pin_joint_set_param(joint: RID, param: int, value: float) -> void: pass

  ## Creates a 2D rectangle shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the rectangle's half-extents.
  func rectangle_shape_create() -> RID: pass

  ## Creates a 2D segment shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the segment's start and end points.
  func segment_shape_create() -> RID: pass

  ## Creates a 2D separation ray shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the shape's `length` and `slide_on_slope` properties.
  func separation_ray_shape_create() -> RID: pass

  ## Activates or deactivates the 2D physics server. If `active` is `false`, then the physics server will not do anything in its physics step.
  func set_active(active: bool) -> void: pass

  ## Returns the shape data that defines the configuration of the shape, such as the half-extents of a rectangle or the segments of a concave shape. See `shape_set_data` for the precise format of this data in each case.
  func shape_get_data(shape: RID) -> Variant: pass

  ## Returns the shape's type.
  func shape_get_type(shape: RID) -> int: pass

  ## Sets the shape data that defines the configuration of the shape. The `data` to be passed depends on the shape's type (see `shape_get_type`):
  func shape_set_data(shape: RID, data: Variant) -> void: pass

  ## Creates a 2D space in the physics server, and returns the `RID` that identifies it. A space contains bodies and areas, and controls the stepping of the physics simulation of the objects in it.
  func space_create() -> RID: pass

  ## Returns the state of a space, a `PhysicsDirectSpaceState2D`. This object can be used for collision/intersection queries.
  func space_get_direct_state(space: RID) -> PhysicsDirectSpaceState2D: pass

  ## Returns the value of the given space parameter.
  func space_get_param(space: RID, param: int) -> float: pass

  ## Returns `true` if the space is active.
  func space_is_active(space: RID) -> bool: pass

  ## Activates or deactivates the space. If `active` is `false`, then the physics server will not do anything with this space in its physics step.
  func space_set_active(space: RID, active: bool) -> void: pass

  ## Sets the value of the given space parameter.
  func space_set_param(space: RID, param: int, value: float) -> void: pass

  ## Creates a 2D world boundary shape in the physics server, and returns the `RID` that identifies it. Use `shape_set_data` to set the shape's normal direction and distance properties.
  func world_boundary_shape_create() -> RID: pass

  ## Constant to set/get the maximum distance a pair of bodies has to move before their collision status has to be recalculated. The default value of this parameter is [member ProjectSettings.physics/2d/solver/contact_recycle_radius].
  const SPACE_PARAM_CONTACT_RECYCLE_RADIUS = 0

  ## Constant to set/get the maximum distance a shape can be from another before they are considered separated and the contact is discarded. The default value of this parameter is [member ProjectSettings.physics/2d/solver/contact_max_separation].
  const SPACE_PARAM_CONTACT_MAX_SEPARATION = 1

  ## Constant to set/get the maximum distance a shape can penetrate another shape before it is considered a collision. The default value of this parameter is [member ProjectSettings.physics/2d/solver/contact_max_allowed_penetration].
  const SPACE_PARAM_CONTACT_MAX_ALLOWED_PENETRATION = 2

  ## Constant to set/get the default solver bias for all physics contacts. A solver bias is a factor controlling how much two objects "rebound", after overlapping, to avoid leaving them in that state because of numerical imprecision. The default value of this parameter is [member ProjectSettings.physics/2d/solver/default_contact_bias].
  const SPACE_PARAM_CONTACT_DEFAULT_BIAS = 3

  ## Constant to set/get the threshold linear velocity of activity. A body marked as potentially inactive for both linear and angular velocity will be put to sleep after the time given. The default value of this parameter is [member ProjectSettings.physics/2d/sleep_threshold_linear].
  const SPACE_PARAM_BODY_LINEAR_VELOCITY_SLEEP_THRESHOLD = 4

  ## Constant to set/get the threshold angular velocity of activity. A body marked as potentially inactive for both linear and angular velocity will be put to sleep after the time given. The default value of this parameter is [member ProjectSettings.physics/2d/sleep_threshold_angular].
  const SPACE_PARAM_BODY_ANGULAR_VELOCITY_SLEEP_THRESHOLD = 5

  ## Constant to set/get the maximum time of activity. A body marked as potentially inactive for both linear and angular velocity will be put to sleep after this time. The default value of this parameter is [member ProjectSettings.physics/2d/time_before_sleep].
  const SPACE_PARAM_BODY_TIME_TO_SLEEP = 6

  ## Constant to set/get the default solver bias for all physics constraints. A solver bias is a factor controlling how much two objects "rebound", after violating a constraint, to avoid leaving them in that state because of numerical imprecision. The default value of this parameter is [member ProjectSettings.physics/2d/solver/default_constraint_bias].
  const SPACE_PARAM_CONSTRAINT_DEFAULT_BIAS = 7

  ## Constant to set/get the number of solver iterations for all contacts and constraints. The greater the number of iterations, the more accurate the collisions will be. However, a greater number of iterations requires more CPU power, which can decrease performance. The default value of this parameter is [member ProjectSettings.physics/2d/solver/solver_iterations].
  const SPACE_PARAM_SOLVER_ITERATIONS = 8

  ## This is the constant for creating world boundary shapes. A world boundary shape is an infinite line with an origin point, and a normal. Thus, it can be used for front/behind checks.
  const SHAPE_WORLD_BOUNDARY = 0

  ## This is the constant for creating separation ray shapes. A separation ray is defined by a length and separates itself from what is touching its far endpoint. Useful for character controllers.
  const SHAPE_SEPARATION_RAY = 1

  ## This is the constant for creating segment shapes. A segment shape is a finite line from a point A to a point B. It can be checked for intersections.
  const SHAPE_SEGMENT = 2

  ## This is the constant for creating circle shapes. A circle shape only has a radius. It can be used for intersections and inside/outside checks.
  const SHAPE_CIRCLE = 3

  ## This is the constant for creating rectangle shapes. A rectangle shape is defined by a width and a height. It can be used for intersections and inside/outside checks.
  const SHAPE_RECTANGLE = 4

  ## This is the constant for creating capsule shapes. A capsule shape is defined by a radius and a length. It can be used for intersections and inside/outside checks.
  const SHAPE_CAPSULE = 5

  ## This is the constant for creating convex polygon shapes. A polygon is defined by a list of points. It can be used for intersections and inside/outside checks.
  const SHAPE_CONVEX_POLYGON = 6

  ## This is the constant for creating concave polygon shapes. A polygon is defined by a list of points. It can be used for intersections checks, but not for inside/outside checks.
  const SHAPE_CONCAVE_POLYGON = 7

  ## This constant is used internally by the engine. Any attempt to create this kind of shape results in an error.
  const SHAPE_CUSTOM = 8

  ## Constant to set/get gravity override mode in an area. See `AreaSpaceOverrideMode` for possible values. The default value of this parameter is `AREA_SPACE_OVERRIDE_DISABLED`.
  const AREA_PARAM_GRAVITY_OVERRIDE_MODE = 0

  ## Constant to set/get gravity strength in an area. The default value of this parameter is `9.80665`.
  const AREA_PARAM_GRAVITY = 1

  ## Constant to set/get gravity vector/center in an area. The default value of this parameter is `Vector2(0, -1)`.
  const AREA_PARAM_GRAVITY_VECTOR = 2

  ## Constant to set/get whether the gravity vector of an area is a direction, or a center point. The default value of this parameter is `false`.
  const AREA_PARAM_GRAVITY_IS_POINT = 3

  ## Constant to set/get the distance at which the gravity strength is equal to the gravity controlled by `AREA_PARAM_GRAVITY`. For example, on a planet 100 pixels in radius with a surface gravity of 4.0 px/s², set the gravity to 4.0 and the unit distance to 100.0. The gravity will have falloff according to the inverse square law, so in the example, at 200 pixels from the center the gravity will be 1.0 px/s² (twice the distance, 1/4th the gravity), at 50 pixels it will be 16.0 px/s² (half the distance, 4× the gravity), and so on.
  const AREA_PARAM_GRAVITY_POINT_UNIT_DISTANCE = 4

  ## Constant to set/get linear damping override mode in an area. See `AreaSpaceOverrideMode` for possible values. The default value of this parameter is `AREA_SPACE_OVERRIDE_DISABLED`.
  const AREA_PARAM_LINEAR_DAMP_OVERRIDE_MODE = 5

  ## Constant to set/get the linear damping factor of an area. The default value of this parameter is `0.1`.
  const AREA_PARAM_LINEAR_DAMP = 6

  ## Constant to set/get angular damping override mode in an area. See `AreaSpaceOverrideMode` for possible values. The default value of this parameter is `AREA_SPACE_OVERRIDE_DISABLED`.
  const AREA_PARAM_ANGULAR_DAMP_OVERRIDE_MODE = 7

  ## Constant to set/get the angular damping factor of an area. The default value of this parameter is `1.0`.
  const AREA_PARAM_ANGULAR_DAMP = 8

  ## Constant to set/get the priority (order of processing) of an area. The default value of this parameter is `0`.
  const AREA_PARAM_PRIORITY = 9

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

  ## Constant to set/get a body's bounce factor. The default value of this parameter is `0.0`.
  const BODY_PARAM_BOUNCE = 0

  ## Constant to set/get a body's friction. The default value of this parameter is `1.0`.
  const BODY_PARAM_FRICTION = 1

  ## Constant to set/get a body's mass. The default value of this parameter is `1.0`. If the body's mode is set to `BODY_MODE_RIGID`, then setting this parameter will have the following additional effects:
  const BODY_PARAM_MASS = 2

  ## Constant to set/get a body's inertia. The default value of this parameter is `0.0`. If the body's inertia is set to a value `<= 0.0`, then the inertia will be recalculated based on the body's shapes, mass, and center of mass.
  const BODY_PARAM_INERTIA = 3

  ## Constant to set/get a body's center of mass position in the body's local coordinate system. The default value of this parameter is `Vector2(0, 0)`. If this parameter is never set explicitly, then it is recalculated based on the body's shapes when setting the parameter `BODY_PARAM_MASS` or when calling `body_set_space`.
  const BODY_PARAM_CENTER_OF_MASS = 4

  ## Constant to set/get a body's gravity multiplier. The default value of this parameter is `1.0`.
  const BODY_PARAM_GRAVITY_SCALE = 5

  ## Constant to set/get a body's linear damping mode. See `BodyDampMode` for possible values. The default value of this parameter is `BODY_DAMP_MODE_COMBINE`.
  const BODY_PARAM_LINEAR_DAMP_MODE = 6

  ## Constant to set/get a body's angular damping mode. See `BodyDampMode` for possible values. The default value of this parameter is `BODY_DAMP_MODE_COMBINE`.
  const BODY_PARAM_ANGULAR_DAMP_MODE = 7

  ## Constant to set/get a body's linear damping factor. The default value of this parameter is `0.0`.
  const BODY_PARAM_LINEAR_DAMP = 8

  ## Constant to set/get a body's angular damping factor. The default value of this parameter is `0.0`.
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

  ## Constant to create pin joints.
  const JOINT_TYPE_PIN = 0

  ## Constant to create groove joints.
  const JOINT_TYPE_GROOVE = 1

  ## Constant to create damped spring joints.
  const JOINT_TYPE_DAMPED_SPRING = 2

  ## Represents the size of the `JointType` enum.
  const JOINT_TYPE_MAX = 3

  ## Constant to set/get how fast the joint pulls the bodies back to satisfy the joint constraint. The lower the value, the more the two bodies can pull on the joint. The default value of this parameter is `0.0`.
  const JOINT_PARAM_BIAS = 0

  ## Constant to set/get the maximum speed with which the joint can apply corrections. The default value of this parameter is `3.40282e+38`.
  const JOINT_PARAM_MAX_BIAS = 1

  ## Constant to set/get the maximum force that the joint can use to act on the two bodies. The default value of this parameter is `3.40282e+38`.
  const JOINT_PARAM_MAX_FORCE = 2

  ## Constant to set/get a how much the bond of the pin joint can flex. The default value of this parameter is `0.0`.
  const PIN_JOINT_SOFTNESS = 0

  ## The maximum rotation around the pin.
  const PIN_JOINT_LIMIT_UPPER = 1

  ## The minimum rotation around the pin.
  const PIN_JOINT_LIMIT_LOWER = 2

  ## Target speed for the motor. In radians per second.
  const PIN_JOINT_MOTOR_TARGET_VELOCITY = 3

  ## If `true`, the pin has a maximum and a minimum rotation.
  const PIN_JOINT_FLAG_ANGULAR_LIMIT_ENABLED = 0

  ## If `true`, a motor turns the pin.
  const PIN_JOINT_FLAG_MOTOR_ENABLED = 1

  ## Sets the resting length of the spring joint. The joint will always try to go to back this length when pulled apart. The default value of this parameter is the distance between the joint's anchor points.
  const DAMPED_SPRING_REST_LENGTH = 0

  ## Sets the stiffness of the spring joint. The joint applies a force equal to the stiffness times the distance from its resting length. The default value of this parameter is `20.0`.
  const DAMPED_SPRING_STIFFNESS = 1

  ## Sets the damping ratio of the spring joint. A value of 0 indicates an undamped spring, while 1 causes the system to reach equilibrium as fast as possible (critical damping). The default value of this parameter is `1.5`.
  const DAMPED_SPRING_DAMPING = 2

  ## Disables continuous collision detection. This is the fastest way to detect body collisions, but it can miss small and/or fast-moving objects.
  const CCD_MODE_DISABLED = 0

  ## Enables continuous collision detection by raycasting. It is faster than shapecasting, but less precise.
  const CCD_MODE_CAST_RAY = 1

  ## Enables continuous collision detection by shapecasting. It is the slowest CCD method, and the most precise.
  const CCD_MODE_CAST_SHAPE = 2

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
