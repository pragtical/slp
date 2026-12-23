## A 3D shape that sweeps a region of space to detect `CollisionObject3D`s.
class ShapeCast3D extends Node3D:

  ## Adds a collision exception so the shape does not report collisions with the specified node.
  func add_exception(node: CollisionObject3D) -> void: pass

  ## Adds a collision exception so the shape does not report collisions with the specified `RID`.
  func add_exception_rid(rid: RID) -> void: pass

  ## Removes all collision exceptions for this shape.
  func clear_exceptions() -> void: pass

  ## Updates the collision information for the shape immediately, without waiting for the next `_physics_process` call. Use this method, for example, when the shape or its parent has changed state.
  func force_shapecast_update() -> void: pass

  ## Returns the fraction from this cast's origin to its `target_position` of how far the shape can move without triggering a collision, as a value between `0.0` and `1.0`.
  func get_closest_collision_safe_fraction() -> float: pass

  ## Returns the fraction from this cast's origin to its `target_position` of how far the shape must move to trigger a collision, as a value between `0.0` and `1.0`.
  func get_closest_collision_unsafe_fraction() -> float: pass

  ## Returns the collided `Object` of one of the multiple collisions at `index`, or `null` if no object is intersecting the shape (i.e. `is_colliding` returns `false`).
  func get_collider(index: int) -> Object: pass

  ## Returns the `RID` of the collided object of one of the multiple collisions at `index`.
  func get_collider_rid(index: int) -> RID: pass

  ## Returns the shape ID of the colliding shape of one of the multiple collisions at `index`, or `0` if no object is intersecting the shape (i.e. `is_colliding` returns `false`).
  func get_collider_shape(index: int) -> int: pass

  ## The number of collisions detected at the point of impact. Use this to iterate over multiple collisions as provided by `get_collider`, `get_collider_shape`, `get_collision_point`, and `get_collision_normal` methods.
  func get_collision_count() -> int: pass

  ## Returns whether or not the specified layer of the `collision_mask` is enabled, given a `layer_number` between 1 and 32.
  func get_collision_mask_value(layer_number: int) -> bool: pass

  ## Returns the normal of one of the multiple collisions at `index` of the intersecting object.
  func get_collision_normal(index: int) -> Vector3: pass

  ## Returns the collision point of one of the multiple collisions at `index` where the shape intersects the colliding object.
  func get_collision_point(index: int) -> Vector3: pass

  ## Returns whether any object is intersecting with the shape's vector (considering the vector length).
  func is_colliding() -> bool: pass

  ## Removes a collision exception so the shape does report collisions with the specified node.
  func remove_exception(node: CollisionObject3D) -> void: pass

  ## Removes a collision exception so the shape does report collisions with the specified `RID`.
  func remove_exception_rid(rid: RID) -> void: pass

  ## This method does nothing.
  func resource_changed(resource: Resource) -> void: pass

  ## Based on `value`, enables or disables the specified layer in the `collision_mask`, given a `layer_number` between 1 and 32.
  func set_collision_mask_value(layer_number: int, value: bool) -> void: pass

  ## If `true`, collisions with `Area3D`s will be reported.
  var collide_with_areas: bool

  ## If `true`, collisions with `PhysicsBody3D`s will be reported.
  var collide_with_bodies: bool

  ## The shape's collision mask. Only objects in at least one collision layer enabled in the mask will be detected. See [url=$DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks]Collision layers and masks[/url] in the documentation for more information.
  var collision_mask: int

  ## Returns the complete collision information from the collision sweep. The data returned is the same as in the `PhysicsDirectSpaceState3D.get_rest_info` method.
  var collision_result: Array

  ## The custom color to use to draw the shape in the editor and at run-time if Visible Collision Shapes is enabled in the Debug menu. This color will be highlighted at run-time if the `ShapeCast3D` is colliding with something.
  var debug_shape_custom_color: Color

  ## If `true`, collisions will be reported.
  var enabled: bool

  ## If `true`, the parent node will be excluded from collision detection.
  var exclude_parent: bool

  ## The collision margin for the shape. A larger margin helps detecting collisions more consistently, at the cost of precision.
  var margin: float

  ## The number of intersections can be limited with this parameter, to reduce the processing time.
  var max_results: int

  ## The shape to be used for collision queries.
  var shape: Shape3D

  ## The shape's destination point, relative to this node's `Node3D.position`.
  var target_position: Vector3
