## Abstract base class for 3D physics objects.
class CollisionObject3D extends Node3D:

  ## Detects unhandled mouse and touch `InputEvent`s through `event` when they happen while hovering over the object. Gesture events are not detected. `camera` is the `Camera3D` that the event originated in (for cameras inside viewports other than the main one to be detected, the parent `Viewport.physics_object_picking` needs to be set to `true`). `event_position` is the position hit by a raycast from the camera to the mouse, in global space. `normal` is the normal vector of the surface at that point in world space. `shape_idx` is the index of the detected shape from `PhysicsServer3D`.
  func _input_event(camera: Camera3D, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void: pass

  ## Called when the mouse pointer enters any of this object's shapes. Requires `input_ray_pickable` to be `true` and at least one `collision_layer` bit to be set. Note that moving between different shapes within a single `CollisionObject3D` won't cause this function to be called.
  func _mouse_enter() -> void: pass

  ## Called when the mouse pointer exits all this object's shapes. Requires `input_ray_pickable` to be `true` and at least one `collision_layer` bit to be set. Note that moving between different shapes within a single `CollisionObject3D` won't cause this function to be called.
  func _mouse_exit() -> void: pass

  ## Creates a new shape owner for the given object. Returns `owner_id` of the new owner for future reference.
  func create_shape_owner(owner: Object) -> int: pass

  ## Returns whether or not the specified layer of the `collision_layer` is enabled, given a `layer_number` between 1 and 32.
  func get_collision_layer_value(layer_number: int) -> bool: pass

  ## Returns whether or not the specified layer of the `collision_mask` is enabled, given a `layer_number` between 1 and 32.
  func get_collision_mask_value(layer_number: int) -> bool: pass

  ## Returns the object's `RID`.
  func get_rid() -> RID: pass

  ## Returns an `Array` of `owner_id` identifiers. You can use these ids in other methods that take `owner_id` as an argument.
  func get_shape_owners() -> PackedInt32Array: pass

  ## If `true`, the shape owner and its shapes are disabled.
  func is_shape_owner_disabled(owner_id: int) -> bool: pass

  ## Removes the given shape owner.
  func remove_shape_owner(owner_id: int) -> void: pass

  ## Based on `value`, enables or disables the specified layer in the `collision_layer`, given a `layer_number` between 1 and 32. This simplifies editing this `CollisionObject3D`'s collision layer compared to assigning the `collision_layer` property directly.
  func set_collision_layer_value(layer_number: int, value: bool) -> void: pass

  ## Based on `value`, enables or disables the specified layer in the `collision_mask`, given a `layer_number` between 1 and 32. This simplifies editing this `CollisionObject3D`'s collision mask compared to assigning the `collision_mask` property directly.
  func set_collision_mask_value(layer_number: int, value: bool) -> void: pass

  ## Returns the `owner_id` of the given shape.
  func shape_find_owner(shape_index: int) -> int: pass

  ## Adds a `Shape3D` to the shape owner.
  func shape_owner_add_shape(owner_id: int, shape: Shape3D) -> void: pass

  ## Removes all shapes from the shape owner.
  func shape_owner_clear_shapes(owner_id: int) -> void: pass

  ## Returns the parent object of the given shape owner.
  func shape_owner_get_owner(owner_id: int) -> Object: pass

  ## Returns the `Shape3D` with the given ID from the given shape owner.
  func shape_owner_get_shape(owner_id: int, shape_id: int) -> Shape3D: pass

  ## Returns the number of shapes the given shape owner contains.
  func shape_owner_get_shape_count(owner_id: int) -> int: pass

  ## Returns the child index of the `Shape3D` with the given ID from the given shape owner.
  func shape_owner_get_shape_index(owner_id: int, shape_id: int) -> int: pass

  ## Returns the shape owner's `Transform3D`.
  func shape_owner_get_transform(owner_id: int) -> Transform3D: pass

  ## Removes a shape from the given shape owner.
  func shape_owner_remove_shape(owner_id: int, shape_id: int) -> void: pass

  ## If `true`, disables the given shape owner.
  func shape_owner_set_disabled(owner_id: int, disabled: bool) -> void: pass

  ## Sets the `Transform3D` of the given shape owner.
  func shape_owner_set_transform(owner_id: int, transform: Transform3D) -> void: pass

  ## Emitted when an unhandled input event occurs. Requires `input_ray_pickable` to be `true` and at least one `collision_layer` bit to be set. See `_input_event` for details.
  signal input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int)

  ## Emitted when the mouse pointer enters any of this object's shapes. Requires `input_ray_pickable` to be `true` and at least one `collision_layer` bit to be set.
  signal mouse_entered()

  ## Emitted when the mouse pointer exits all this object's shapes. Requires `input_ray_pickable` to be `true` and at least one `collision_layer` bit to be set.
  signal mouse_exited()

  ## The physics layers this CollisionObject3D is in. Collision objects can exist in one or more of 32 different layers. See also `collision_mask`. For an easier way to change this value from a script, see `set_collision_layer_value`.
  var collision_layer: int

  ## The physics layers this CollisionObject3D scans. Collision objects can scan one or more of 32 different layers. See also `collision_layer`. For an easier way to change this value from a script, see `set_collision_mask_value`.
  var collision_mask: int

  ## The priority used to solve colliding when occurring penetration. The higher the priority is, the lower the penetration into the object will be. This can for example be used to prevent the player from breaking through the boundaries of a level.
  var collision_priority: float

  ## Defines the behavior in physics when `Node.process_mode` is set to `Node.PROCESS_MODE_DISABLED`.
  var disable_mode: int

  ## If `true`, the `CollisionObject3D` will continue to receive input events as the mouse is dragged across its shapes.
  var input_capture_on_drag: bool

  ## If `true`, this object is pickable. A pickable object can detect the mouse pointer entering/leaving, and if the mouse is inside it, report input events. Requires at least one `collision_layer` bit to be set.
  var input_ray_pickable: bool

  ## When `Node.process_mode` is set to `Node.PROCESS_MODE_DISABLED`, remove from the physics simulation to stop all physics interactions with this `CollisionObject3D`.
  const DISABLE_MODE_REMOVE = 0

  ## When `Node.process_mode` is set to `Node.PROCESS_MODE_DISABLED`, make the body static. Doesn't affect `Area3D`. `PhysicsBody3D` can't be affected by forces or other bodies while static.
  const DISABLE_MODE_MAKE_STATIC = 1

  ## When `Node.process_mode` is set to `Node.PROCESS_MODE_DISABLED`, do not affect the physics simulation.
  const DISABLE_MODE_KEEP_ACTIVE = 2
