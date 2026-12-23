## Provides direct access to a physics space in the `PhysicsServer3D`.
class PhysicsDirectSpaceState3D extends Object:

  ## Checks how far a `Shape3D` can move without colliding. All the parameters for the query, including the shape and the motion, are supplied through a `PhysicsShapeQueryParameters3D` object.
  func cast_motion(parameters: PhysicsShapeQueryParameters3D) -> PackedFloat32Array: pass

  ## Checks how far a `Shape3D` can move without colliding. All the parameters for the query, including the shape and the motion, are supplied through a `PhysicsShapeQueryParameters3D` object.
  func cast_motion_into(parameters: PhysicsShapeQueryParameters3D, result: PhysicsCastMotionResult3D) -> bool: pass

  ## Checks the intersections of a shape, given through a `PhysicsShapeQueryParameters3D` object, against the space. The resulting array contains a list of points where the shape intersects another. Like with `intersect_shape`, the number of returned results can be limited to save processing time.
  func collide_shape(parameters: PhysicsShapeQueryParameters3D, max_results: int = 32) -> Vector3[]: pass

  ## Checks the intersections of a shape, given through a `PhysicsShapeQueryParameters3D` object, against the space.
  func collide_shape_into(parameters: PhysicsShapeQueryParameters3D, result: PhysicsCollideShapeResult3D) -> bool: pass

  ## Checks the intersections of a shape, given through a `PhysicsShapeQueryParameters3D` object, against the space. If it collides with more than one shape, the nearest one is selected. The returned object is a dictionary containing the following fields:
  func get_rest_info(parameters: PhysicsShapeQueryParameters3D) -> Dictionary: pass

  ## Checks the intersections of a shape, given through a `PhysicsShapeQueryParameters3D` object, against the space.
  func get_rest_info_into(parameters: PhysicsShapeQueryParameters3D, result: PhysicsGetRestInfoResult3D) -> bool: pass

  ## Checks whether a point is inside any solid shape. Position and other parameters are defined through `PhysicsPointQueryParameters3D`. The shapes the point is inside of are returned in an array containing dictionaries with the following fields:
  func intersect_point(parameters: PhysicsPointQueryParameters3D, max_results: int = 32) -> Dictionary[]: pass

  ## Checks whether a point is inside any solid shape. Position and other parameters are defined through `PhysicsPointQueryParameters3D`.
  func intersect_point_into(parameters: PhysicsPointQueryParameters3D, result: PhysicsIntersectPointResult3D) -> bool: pass

  ## Intersects a ray in a given space. Ray position and other parameters are defined through `PhysicsRayQueryParameters3D`. The returned object is a dictionary with the following fields:
  func intersect_ray(parameters: PhysicsRayQueryParameters3D) -> Dictionary: pass

  ## Intersects a ray in a given space. Ray position and other parameters are defined through `PhysicsRayQueryParameters3D`.
  func intersect_ray_into(parameters: PhysicsRayQueryParameters3D, result: PhysicsIntersectRayResult3D) -> bool: pass

  ## Checks the intersections of a shape, given through a `PhysicsShapeQueryParameters3D` object, against the space. The intersected shapes are returned in an array containing dictionaries with the following fields:
  func intersect_shape(parameters: PhysicsShapeQueryParameters3D, max_results: int = 32) -> Dictionary[]: pass

  ## Checks the intersections of a shape, given through a `PhysicsShapeQueryParameters3D` object, against the space.
  func intersect_shape_into(parameters: PhysicsShapeQueryParameters3D, result: PhysicsIntersectShapeResult3D) -> bool: pass
