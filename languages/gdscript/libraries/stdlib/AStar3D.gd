## An implementation of A* for finding the shortest path between two vertices on a connected graph in 3D space.
class AStar3D extends RefCounted:

  ## Called when computing the cost between two connected points.
  func _compute_cost(from_id: int, to_id: int) -> float: pass

  ## Called when estimating the cost between a point and the path's ending point.
  func _estimate_cost(from_id: int, end_id: int) -> float: pass

  ## Called when neighboring point enters processing and if `neighbor_filter_enabled` is `true`. If `true` is returned the point will not be processed.
  func _filter_neighbor(from_id: int, neighbor_id: int) -> bool: pass

  ## Adds a new point at the given position with the given identifier. The `id` must be 0 or larger, and the `weight_scale` must be 0.0 or greater.
  func add_point(id: int, position: Vector3, weight_scale: float = 1.0) -> void: pass

  ## Returns whether the two given points are directly connected by a segment. If `bidirectional` is `false`, returns whether movement from `id` to `to_id` is possible through this segment.
  func are_points_connected(id: int, to_id: int, bidirectional: bool = true) -> bool: pass

  ## Clears all the points and segments.
  func clear() -> void: pass

  ## Creates a segment between the given points. If `bidirectional` is `false`, only movement from `id` to `to_id` is allowed, not the reverse direction.
  func connect_points(id: int, to_id: int, bidirectional: bool = true) -> void: pass

  ## Deletes the segment between the given points. If `bidirectional` is `false`, only movement from `id` to `to_id` is prevented, and a unidirectional segment possibly remains.
  func disconnect_points(id: int, to_id: int, bidirectional: bool = true) -> void: pass

  ## Returns the next available point ID with no point associated to it.
  func get_available_point_id() -> int: pass

  ## Returns the ID of the closest point to `to_position`, optionally taking disabled points into account. Returns `-1` if there are no points in the points pool.
  func get_closest_point(to_position: Vector3, include_disabled: bool = false) -> int: pass

  ## Returns the closest position to `to_position` that resides inside a segment between two connected points.
  func get_closest_position_in_segment(to_position: Vector3) -> Vector3: pass

  ## Returns an array with the IDs of the points that form the path found by AStar3D between the given points. The array is ordered from the starting point to the ending point of the path.
  func get_id_path(from_id: int, to_id: int, allow_partial_path: bool = false) -> PackedInt64Array: pass

  ## Returns the capacity of the structure backing the points, useful in conjunction with `reserve_space`.
  func get_point_capacity() -> int: pass

  ## Returns an array with the IDs of the points that form the connection with the given point.
  func get_point_connections(id: int) -> PackedInt64Array: pass

  ## Returns the number of points currently in the points pool.
  func get_point_count() -> int: pass

  ## Returns an array of all point IDs.
  func get_point_ids() -> PackedInt64Array: pass

  ## Returns an array with the points that are in the path found by AStar3D between the given points. The array is ordered from the starting point to the ending point of the path.
  func get_point_path(from_id: int, to_id: int, allow_partial_path: bool = false) -> PackedVector3Array: pass

  ## Returns the position of the point associated with the given `id`.
  func get_point_position(id: int) -> Vector3: pass

  ## Returns the weight scale of the point associated with the given `id`.
  func get_point_weight_scale(id: int) -> float: pass

  ## Returns whether a point associated with the given `id` exists.
  func has_point(id: int) -> bool: pass

  ## Returns whether a point is disabled or not for pathfinding. By default, all points are enabled.
  func is_point_disabled(id: int) -> bool: pass

  ## Removes the point associated with the given `id` from the points pool.
  func remove_point(id: int) -> void: pass

  ## Reserves space internally for `num_nodes` points. Useful if you're adding a known large number of points at once, such as points on a grid.
  func reserve_space(num_nodes: int) -> void: pass

  ## Disables or enables the specified point for pathfinding. Useful for making a temporary obstacle.
  func set_point_disabled(id: int, disabled: bool = true) -> void: pass

  ## Sets the `position` for the point with the given `id`.
  func set_point_position(id: int, position: Vector3) -> void: pass

  ## Sets the `weight_scale` for the point with the given `id`. The `weight_scale` is multiplied by the result of `_compute_cost` when determining the overall cost of traveling across a segment from a neighboring point to this point.
  func set_point_weight_scale(id: int, weight_scale: float) -> void: pass

  ## If `true` enables the filtering of neighbors via `_filter_neighbor`.
  var neighbor_filter_enabled: bool
