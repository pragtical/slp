## Provides direct access to a physics space in the `PhysicsServer2D`.
class PhysicsDirectSpaceState2D extends Object:

  ## Checks how far a `Shape2D` can move without colliding. All the parameters for the query, including the shape and the motion, are supplied through a `PhysicsShapeQueryParameters2D` object.
  func cast_motion(parameters: PhysicsShapeQueryParameters2D) -> PackedFloat32Array: pass

  ## Checks how far a `Shape2D` can move without colliding. All the parameters for the query, including the shape and the motion, are supplied through a `PhysicsShapeQueryParameters2D` object.
  func cast_motion_into(parameters: PhysicsShapeQueryParameters2D, result: PhysicsCastMotionResult2D) -> bool: pass

  ## Checks the intersections of a shape, given through a `PhysicsShapeQueryParameters2D` object, against the space. The resulting array contains a list of points where the shape intersects another. Like with `intersect_shape`, the number of returned results can be limited to save processing time.
  func collide_shape(parameters: PhysicsShapeQueryParameters2D, max_results: int = 32) -> Vector2[]: pass

  ## Checks the intersections of a shape, given through a `PhysicsShapeQueryParameters2D` object, against the space.
  func collide_shape_into(parameters: PhysicsShapeQueryParameters2D, result: PhysicsCollideShapeResult2D) -> bool: pass

  ## Checks the intersections of a shape, given through a `PhysicsShapeQueryParameters2D` object, against the space. If it collides with more than one shape, the nearest one is selected. The returned object is a dictionary containing the following fields:
  func get_rest_info(parameters: PhysicsShapeQueryParameters2D) -> Dictionary: pass

  ## Checks the intersections of a shape, given through a `PhysicsShapeQueryParameters2D` object, against the space.
  func get_rest_info_into(parameters: PhysicsShapeQueryParameters2D, result: PhysicsGetRestInfoResult2D) -> bool: pass

  ## Checks whether a point is inside any solid shape. Position and other parameters are defined through `PhysicsPointQueryParameters2D`. The shapes the point is inside of are returned in an array containing dictionaries with the following fields:
  func intersect_point(parameters: PhysicsPointQueryParameters2D, max_results: int = 32) -> Dictionary[]: pass

  ## Checks whether a point is inside any solid shape. Position and other parameters are defined through `PhysicsPointQueryParameters2D`.
  func intersect_point_into(parameters: PhysicsPointQueryParameters2D, result: PhysicsIntersectPointResult2D) -> bool: pass

  ## Intersects a ray in a given space. Ray position and other parameters are defined through `PhysicsRayQueryParameters2D`. The returned object is a dictionary with the following fields:
  func intersect_ray(parameters: PhysicsRayQueryParameters2D) -> Dictionary: pass

  ## Intersects a ray in a given space. Ray position and other parameters are defined through `PhysicsRayQueryParameters2D`.
  func intersect_ray_into(parameters: PhysicsRayQueryParameters2D, result: PhysicsIntersectRayResult2D) -> bool: pass

  ## Checks the intersections of a shape, given through a `PhysicsShapeQueryParameters2D` object, against the space. The intersected shapes are returned in an array containing dictionaries with the following fields:
  func intersect_shape(parameters: PhysicsShapeQueryParameters2D, max_results: int = 32) -> Dictionary[]: pass

  ## Checks the intersections of a shape, given through a `PhysicsShapeQueryParameters2D` object, against the space.
  func intersect_shape_into(parameters: PhysicsShapeQueryParameters2D, result: PhysicsIntersectShapeResult2D) -> bool: pass
