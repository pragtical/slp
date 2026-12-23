## Stores the results of a point intersection query.
class PhysicsIntersectPointResult2D extends RefCounted:

  ## The colliding object.
  func get_collider(intersection_index: int) -> Object: pass

  ## The colliding object's ID.
  func get_collider_id(intersection_index: int) -> int: pass

  ## The intersecting object's `RID`.
  func get_collider_rid(intersection_index: int) -> RID: pass

  ## The shape index of the colliding shape.
  func get_collider_shape(intersection_index: int) -> int: pass

  ## Returns the number of shapes that intersect the queried point.
  func get_intersection_count() -> int: pass

  ## The maximum number of intersections this result object can store.
  var max_intersections: int
