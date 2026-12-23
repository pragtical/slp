## Polygon path finder implementation. Its engine interface includes `find_path`, `get_bounds`, `get_closest_point` and `get_intersections`.
class PolygonPathFinder extends Resource:
  ## Engine callback for find path in `PolygonPathFinder`. Provide the result as `PackedVector2Array`.
  func find_path(from: Vector2, to: Vector2) -> PackedVector2Array: pass
  ## Engine callback for get bounds in `PolygonPathFinder`. Provide the result as `Rect2`.
  func get_bounds() -> Rect2: pass
  ## Engine callback for get closest point in `PolygonPathFinder`. Provide the result as `Vector2`.
  func get_closest_point(point: Vector2) -> Vector2: pass
  ## Engine callback for get intersections in `PolygonPathFinder`. Provide the result as `PackedVector2Array`.
  func get_intersections(from: Vector2, to: Vector2) -> PackedVector2Array: pass
  ## Engine callback for get point penalty in `PolygonPathFinder`. Provide the result as `float`.
  func get_point_penalty(idx: int) -> float: pass

  ## Returns `true` if `point` falls inside the polygon area.
  func is_point_inside(point: Vector2) -> bool: pass
  ## Engine callback for set point penalty in `PolygonPathFinder`. Implement this hook in the backend to respond to the engine request.
  func set_point_penalty(idx: int, penalty: float) -> void: pass

  ## Sets up `PolygonPathFinder` with an array of points that define the vertices of the polygon, and an array of indices that determine the edges of the polygon.
  func setup(points: PackedVector2Array, connections: PackedInt32Array) -> void: pass
