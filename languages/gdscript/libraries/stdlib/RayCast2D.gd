## A ray in 2D space, used to find the first collision object it intersects.
class RayCast2D extends Node2D:

  ## Adds a collision exception so the ray does not report collisions with the specified `node`.
  func add_exception(node: CollisionObject2D) -> void: pass

  ## Adds a collision exception so the ray does not report collisions with the specified `RID`.
  func add_exception_rid(rid: RID) -> void: pass

  ## Removes all collision exceptions for this ray.
  func clear_exceptions() -> void: pass

  ## Updates the collision information for the ray immediately, without waiting for the next `_physics_process` call. Use this method, for example, when the ray or its parent has changed state.
  func force_raycast_update() -> void: pass

  ## Returns the first object that the ray intersects, or `null` if no object is intersecting the ray (i.e. `is_colliding` returns `false`).
  func get_collider() -> Object: pass

  ## Returns the `RID` of the first object that the ray intersects, or an empty `RID` if no object is intersecting the ray (i.e. `is_colliding` returns `false`).
  func get_collider_rid() -> RID: pass

  ## Returns the shape ID of the first object that the ray intersects, or `0` if no object is intersecting the ray (i.e. `is_colliding` returns `false`).
  func get_collider_shape() -> int: pass

  ## Returns whether or not the specified layer of the `collision_mask` is enabled, given a `layer_number` between 1 and 32.
  func get_collision_mask_value(layer_number: int) -> bool: pass

  ## Returns the normal of the intersecting object's shape at the collision point, or `Vector2(0, 0)` if the ray starts inside the shape and `hit_from_inside` is `true`.
  func get_collision_normal() -> Vector2: pass

  ## Returns the collision point at which the ray intersects the closest object, in the global coordinate system. If `hit_from_inside` is `true` and the ray starts inside of a collision shape, this function will return the origin point of the ray.
  func get_collision_point() -> Vector2: pass

  ## Returns whether any object is intersecting with the ray's vector (considering the vector length).
  func is_colliding() -> bool: pass

  ## Removes a collision exception so the ray can report collisions with the specified `node`.
  func remove_exception(node: CollisionObject2D) -> void: pass

  ## Removes a collision exception so the ray can report collisions with the specified `RID`.
  func remove_exception_rid(rid: RID) -> void: pass

  ## Based on `value`, enables or disables the specified layer in the `collision_mask`, given a `layer_number` between 1 and 32.
  func set_collision_mask_value(layer_number: int, value: bool) -> void: pass

  ## If `true`, collisions with `Area2D`s will be reported.
  var collide_with_areas: bool

  ## If `true`, collisions with `PhysicsBody2D`s will be reported.
  var collide_with_bodies: bool

  ## The ray's collision mask. Only objects in at least one collision layer enabled in the mask will be detected. See [url=$DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks]Collision layers and masks[/url] in the documentation for more information.
  var collision_mask: int

  ## If `true`, collisions will be reported.
  var enabled: bool

  ## If `true`, this raycast will not report collisions with its parent node. This property only has an effect if the parent node is a `CollisionObject2D`. See also `Node.get_parent` and `add_exception`.
  var exclude_parent: bool

  ## If `true`, the ray will detect a hit when starting inside shapes. In this case the collision normal will be `Vector2(0, 0)`. Does not affect concave polygon shapes.
  var hit_from_inside: bool

  ## The ray's destination point, relative to this raycast's `Node2D.position`.
  var target_position: Vector2
