## Abstract base class for 2D physics objects.
class CollisionObject2D extends Node2D:

  ## Detects unhandled mouse and touch `InputEvent`s through `event` when they happen while hovering over the object. Gesture events are not detected. `viewport` is the `Viewport` that the event originated in (for viewports other than the main one to be detected, `Viewport.physics_object_picking` needs to be set to `true`). `shape_idx` is the index of the detected shape from `PhysicsServer2D`.
  func _input_event(viewport: Viewport, event: InputEvent, shape_idx: int) -> void: pass

  ## Called when the mouse pointer enters any of this object's shapes. Requires `input_pickable` to be `true` and at least one `collision_layer` bit to be set. Note that moving between different shapes within a single `CollisionObject2D` won't cause this function to be called.
  func _mouse_enter() -> void: pass

  ## Called when the mouse pointer exits all this object's shapes. Requires `input_pickable` to be `true` and at least one `collision_layer` bit to be set. Note that moving between different shapes within a single `CollisionObject2D` won't cause this function to be called.
  func _mouse_exit() -> void: pass

  ## Called when the mouse pointer enters any of this object's shapes or moves from one shape to another. `shape_idx` is the child index of the newly entered `Shape2D`. Requires `input_pickable` to be `true` and at least one `collision_layer` bit to be called.
  func _mouse_shape_enter(shape_idx: int) -> void: pass

  ## Called when the mouse pointer exits any of this object's shapes. `shape_idx` is the child index of the exited `Shape2D`. Requires `input_pickable` to be `true` and at least one `collision_layer` bit to be called.
  func _mouse_shape_exit(shape_idx: int) -> void: pass

  ## Creates a new shape owner for the given object. Returns `owner_id` of the new owner for future reference.
  func create_shape_owner(owner: Object) -> int: pass

  ## Returns whether or not the specified layer of the `collision_layer` is enabled, given a `layer_number` between 1 and 32. This simplifies editing this `CollisionObject2D`'s collision layer compared to assigning the `collision_layer` property directly.
  func get_collision_layer_value(layer_number: int) -> bool: pass

  ## Returns whether or not the specified layer of the `collision_mask` is enabled, given a `layer_number` between 1 and 32. This simplifies editing this `CollisionObject2D`'s collision mask compared to assigning the `collision_mask` property directly.
  func get_collision_mask_value(layer_number: int) -> bool: pass

  ## Returns the object's `RID`.
  func get_rid() -> RID: pass

  ## Returns the `one_way_collision_direction` of the shape owner identified by the given `owner_id`.
  func get_shape_owner_one_way_collision_direction(owner_id: int) -> Vector2: pass

  ## Returns the `one_way_collision_margin` of the shape owner identified by given `owner_id`.
  func get_shape_owner_one_way_collision_margin(owner_id: int) -> float: pass

  ## Returns an `Array` of `owner_id` identifiers. You can use these ids in other methods that take `owner_id` as an argument.
  func get_shape_owners() -> PackedInt32Array: pass

  ## If `true`, the shape owner and its shapes are disabled.
  func is_shape_owner_disabled(owner_id: int) -> bool: pass

  ## Returns `true` if collisions for the shape owner originating from this `CollisionObject2D` will not be reported to collided with `CollisionObject2D`s.
  func is_shape_owner_one_way_collision_enabled(owner_id: int) -> bool: pass

  ## Removes the given shape owner.
  func remove_shape_owner(owner_id: int) -> void: pass

  ## Based on `value`, enables or disables the specified layer in the `collision_layer`, given a `layer_number` between 1 and 32.
  func set_collision_layer_value(layer_number: int, value: bool) -> void: pass

  ## Based on `value`, enables or disables the specified layer in the `collision_mask`, given a `layer_number` between 1 and 32.
  func set_collision_mask_value(layer_number: int, value: bool) -> void: pass

  ## Returns the `owner_id` of the given shape.
  func shape_find_owner(shape_index: int) -> int: pass

  ## Adds a `Shape2D` to the shape owner.
  func shape_owner_add_shape(owner_id: int, shape: Shape2D) -> void: pass

  ## Removes all shapes from the shape owner.
  func shape_owner_clear_shapes(owner_id: int) -> void: pass

  ## Returns the parent object of the given shape owner.
  func shape_owner_get_owner(owner_id: int) -> Object: pass

  ## Returns the `Shape2D` with the given ID from the given shape owner.
  func shape_owner_get_shape(owner_id: int, shape_id: int) -> Shape2D: pass

  ## Returns the number of shapes the given shape owner contains.
  func shape_owner_get_shape_count(owner_id: int) -> int: pass

  ## Returns the child index of the `Shape2D` with the given ID from the given shape owner.
  func shape_owner_get_shape_index(owner_id: int, shape_id: int) -> int: pass

  ## Returns the shape owner's `Transform2D`.
  func shape_owner_get_transform(owner_id: int) -> Transform2D: pass

  ## Removes a shape from the given shape owner.
  func shape_owner_remove_shape(owner_id: int, shape_id: int) -> void: pass

  ## If `true`, disables the given shape owner.
  func shape_owner_set_disabled(owner_id: int, disabled: bool) -> void: pass

  ## If `enable` is `true`, collisions for the shape owner originating from this `CollisionObject2D` will not be reported to collided with `CollisionObject2D`s.
  func shape_owner_set_one_way_collision(owner_id: int, enable: bool) -> void: pass

  ## Sets the `one_way_collision_direction` of the shape owner identified by the given `owner_id` to `direction`.
  func shape_owner_set_one_way_collision_direction(owner_id: int, direction: Vector2) -> void: pass

  ## Sets the `one_way_collision_margin` of the shape owner identified by given `owner_id` to `margin` pixels.
  func shape_owner_set_one_way_collision_margin(owner_id: int, margin: float) -> void: pass

  ## Sets the `Transform2D` of the given shape owner.
  func shape_owner_set_transform(owner_id: int, transform: Transform2D) -> void: pass

  ## Emitted when an unhandled input event occurs. Requires `input_pickable` to be `true` and at least one `collision_layer` bit to be set. See `_input_event` for details.
  signal input_event(viewport: Node, event: InputEvent, shape_idx: int)

  ## Emitted when the mouse pointer enters any of this object's shapes. Requires `input_pickable` to be `true` and at least one `collision_layer` bit to be set. Note that moving between different shapes within a single `CollisionObject2D` won't cause this signal to be emitted.
  signal mouse_entered()

  ## Emitted when the mouse pointer exits all this object's shapes. Requires `input_pickable` to be `true` and at least one `collision_layer` bit to be set. Note that moving between different shapes within a single `CollisionObject2D` won't cause this signal to be emitted.
  signal mouse_exited()

  ## Emitted when the mouse pointer enters any of this object's shapes or moves from one shape to another. `shape_idx` is the child index of the newly entered `Shape2D`. Requires `input_pickable` to be `true` and at least one `collision_layer` bit to be set.
  signal mouse_shape_entered(shape_idx: int)

  ## Emitted when the mouse pointer exits any of this object's shapes. `shape_idx` is the child index of the exited `Shape2D`. Requires `input_pickable` to be `true` and at least one `collision_layer` bit to be set.
  signal mouse_shape_exited(shape_idx: int)

  ## The physics layers this CollisionObject2D is in. Collision objects can exist in one or more of 32 different layers. See also `collision_mask`. For an easier way to change this value from a script, see `set_collision_layer_value`.
  var collision_layer: int

  ## The physics layers this CollisionObject2D scans. Collision objects can scan one or more of 32 different layers. See also `collision_layer`. For an easier way to change this value from a script, see `set_collision_mask_value`.
  var collision_mask: int

  ## The priority used to solve colliding when occurring penetration. The higher the priority is, the lower the penetration into the object will be. This can for example be used to prevent the player from breaking through the boundaries of a level.
  var collision_priority: float

  ## Defines the behavior in physics when `Node.process_mode` is set to `Node.PROCESS_MODE_DISABLED`.
  var disable_mode: int

  ## If `true`, this object is pickable. A pickable object can detect the mouse pointer entering/leaving, and if the mouse is inside it, report input events. Requires at least one `collision_layer` bit to be set.
  var input_pickable: bool

  ## When `Node.process_mode` is set to `Node.PROCESS_MODE_DISABLED`, remove from the physics simulation to stop all physics interactions with this `CollisionObject2D`.
  const DISABLE_MODE_REMOVE = 0

  ## When `Node.process_mode` is set to `Node.PROCESS_MODE_DISABLED`, make the body static. Doesn't affect `Area2D`. `PhysicsBody2D` can't be affected by forces or other bodies while static.
  const DISABLE_MODE_MAKE_STATIC = 1

  ## When `Node.process_mode` is set to `Node.PROCESS_MODE_DISABLED`, do not affect the physics simulation.
  const DISABLE_MODE_KEEP_ACTIVE = 2
