## Provides virtual methods that can be overridden to create custom `PhysicsDirectSpaceState3D` implementations.
class PhysicsDirectSpaceState3DExtension extends PhysicsDirectSpaceState3D:

  ## Required implementation of `PhysicsDirectSpaceState3D.cast_motion()`. Checks how far a `Shape3D` can move without colliding. All the parameters for the query, including the shape and the motion, are supplied through a `PhysicsShapeQueryParameters3D` object.
  func _cast_motion(shape_rid: RID, transform: Transform3D, motion: Vector3, margin: float, collision_mask: int, collide_with_bodies: bool, collide_with_areas: bool, r_closest_safe: float*, r_closest_unsafe: float*, r_info: PhysicsServer3DExtensionShapeRestInfo*) -> bool: pass

  ## Required implementation of `PhysicsDirectSpaceState3D.collide_shape()`. Checks the intersections of a shape, given through a `PhysicsShapeQueryParameters3D` object, against the space. The resulting array contains a list of points where the shape intersects another. Like with `intersect_shape`, the number of returned results can be limited to save processing time.
  func _collide_shape(shape_rid: RID, transform: Transform3D, motion: Vector3, margin: float, collision_mask: int, collide_with_bodies: bool, collide_with_areas: bool, r_results: void*, max_results: int, r_result_count: int32_t*) -> bool: pass
  ## Return the closest point to object volume requested by Godot from this `PhysicsDirectSpaceState3DExtension` implementation.
  func _get_closest_point_to_object_volume(object: RID, point: Vector3) -> Vector3: pass

  ## Required implementation of `PhysicsDirectSpaceState3D.intersect_point()`. Checks whether a point is inside any solid shape. Position and other parameters are defined through `PhysicsPointQueryParameters3D`. The shapes the point is inside of are returned in an array containing dictionaries with the following fields:
  func _intersect_point(position: Vector3, collision_mask: int, collide_with_bodies: bool, collide_with_areas: bool, r_results: PhysicsServer3DExtensionShapeResult*, max_results: int) -> int: pass

  ## Required implementation of `PhysicsDirectSpaceState3D.intersect_ray()`. Intersects a ray in a given space. Ray position and other parameters are defined through `PhysicsRayQueryParameters3D`. The returned object is a dictionary with the following fields:
  func _intersect_ray(from: Vector3, to: Vector3, collision_mask: int, collide_with_bodies: bool, collide_with_areas: bool, hit_from_inside: bool, hit_back_faces: bool, pick_ray: bool, r_result: PhysicsServer3DExtensionRayResult*) -> bool: pass

  ## Required implementation of `PhysicsDirectSpaceState3D.intersect_shape()`. Checks the intersections of a shape, given through a `PhysicsShapeQueryParameters3D` object, against the space. The intersected shapes are returned in an array containing dictionaries with the following fields:
  func _intersect_shape(shape_rid: RID, transform: Transform3D, motion: Vector3, margin: float, collision_mask: int, collide_with_bodies: bool, collide_with_areas: bool, r_result_count: PhysicsServer3DExtensionShapeResult*, max_results: int) -> int: pass
  ## Report whether this backend rest info when Godot queries `PhysicsDirectSpaceState3DExtension`.
  func _rest_info(shape_rid: RID, transform: Transform3D, motion: Vector3, margin: float, collision_mask: int, collide_with_bodies: bool, collide_with_areas: bool, r_rest_info: PhysicsServer3DExtensionShapeRestInfo*) -> bool: pass
  ## Report whether this backend is body excluded from query when Godot queries `PhysicsDirectSpaceState3DExtension`.
  func is_body_excluded_from_query(body: RID) -> bool: pass
