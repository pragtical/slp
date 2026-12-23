## Stores the collision points of a shape collision query.
class PhysicsCollideShapeResult2D extends RefCounted:

  ## Returns the number of point pairs detected by the query.
  func get_collision_count() -> int: pass

  ## Returns the collision point on the colliding shape for the collision at the given index.
  func get_point_on_colliding_shape(collision_index: int) -> Vector2: pass

  ## Returns the collision point on the query shape for the collision at the given index.
  func get_point_on_queried_shape(collision_index: int) -> Vector2: pass

  ## The maximum number of collisions this object can store.
  var max_collisions: int
