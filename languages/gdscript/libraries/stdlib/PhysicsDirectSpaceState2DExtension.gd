## Provides virtual methods that can be overridden to create custom `PhysicsDirectSpaceState2D` implementations.
class PhysicsDirectSpaceState2DExtension extends PhysicsDirectSpaceState2D:

  ## Required implementation of `PhysicsDirectSpaceState2D.cast_motion()`. Checks how far a `Shape2D` can move without colliding. All the parameters for the query, including the shape and the motion, are supplied through a `PhysicsShapeQueryParameters2D` object.
  func _cast_motion(shape_rid: RID, transform: Transform2D, motion: Vector2, margin: float, collision_mask: int, collide_with_bodies: bool, collide_with_areas: bool, r_closest_safe: float*, r_closest_unsafe: float*) -> bool: pass

  ## Required implementation of `PhysicsDirectSpaceState2D.collide_shape()`. Checks the intersections of a shape, given through a `PhysicsShapeQueryParameters2D` object, against the space. The resulting array contains a list of points where the shape intersects another. Like with `intersect_shape`, the number of returned results can be limited to save processing time.
  func _collide_shape(shape_rid: RID, transform: Transform2D, motion: Vector2, margin: float, collision_mask: int, collide_with_bodies: bool, collide_with_areas: bool, r_results: void*, max_results: int, r_result_count: int32_t*) -> bool: pass

  ## Required implementation of `PhysicsDirectSpaceState2D.intersect_point()`. Checks whether a point is inside any solid shape. Position and other parameters are defined through `PhysicsPointQueryParameters2D`. The shapes the point is inside of are returned in an array containing dictionaries with the following fields:
  func _intersect_point(position: Vector2, canvas_instance_id: int, collision_mask: int, collide_with_bodies: bool, collide_with_areas: bool, r_results: PhysicsServer2DExtensionShapeResult*, max_results: int) -> int: pass

  ## Required implementation of `PhysicsDirectSpaceState2D.intersect_ray()`. Intersects a ray in a given space. Ray position and other parameters are defined through `PhysicsRayQueryParameters2D`. The returned object is a dictionary with the following fields:
  func _intersect_ray(from: Vector2, to: Vector2, collision_mask: int, collide_with_bodies: bool, collide_with_areas: bool, hit_from_inside: bool, r_result: PhysicsServer2DExtensionRayResult*) -> bool: pass

  ## Required implementation of `PhysicsDirectSpaceState2D.intersect_shape()`. Checks the intersections of a shape, given through a `PhysicsShapeQueryParameters2D` object, against the space. The intersected shapes are returned in an array containing dictionaries with the following fields:
  func _intersect_shape(shape_rid: RID, transform: Transform2D, motion: Vector2, margin: float, collision_mask: int, collide_with_bodies: bool, collide_with_areas: bool, r_result: PhysicsServer2DExtensionShapeResult*, max_results: int) -> int: pass
  ## Report whether this backend rest info when Godot queries `PhysicsDirectSpaceState2DExtension`.
  func _rest_info(shape_rid: RID, transform: Transform2D, motion: Vector2, margin: float, collision_mask: int, collide_with_bodies: bool, collide_with_areas: bool, r_rest_info: PhysicsServer2DExtensionShapeRestInfo*) -> bool: pass
  ## Report whether this backend is body excluded from query when Godot queries `PhysicsDirectSpaceState2DExtension`.
  func is_body_excluded_from_query(body: RID) -> bool: pass
