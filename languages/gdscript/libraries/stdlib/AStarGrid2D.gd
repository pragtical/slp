## An implementation of A* for finding the shortest path between two points on a partial 2D grid.
class AStarGrid2D extends RefCounted:

  ## Called when computing the cost between two connected points.
  func _compute_cost(from_id: Vector2i, to_id: Vector2i) -> float: pass

  ## Called when estimating the cost between a point and the path's ending point.
  func _estimate_cost(from_id: Vector2i, end_id: Vector2i) -> float: pass

  ## Clears the grid and sets the `region` to `Rect2i(0, 0, 0, 0)`.
  func clear() -> void: pass

  ## Fills the given `region` on the grid with the specified value for the solid flag.
  func fill_solid_region(region: Rect2i, solid: bool = true) -> void: pass

  ## Fills the given `region` on the grid with the specified value for the weight scale.
  func fill_weight_scale_region(region: Rect2i, weight_scale: float) -> void: pass

  ## Returns an array with the IDs of the points that form the path found by AStar2D between the given points. The array is ordered from the starting point to the ending point of the path.
  func get_id_path(from_id: Vector2i, to_id: Vector2i, allow_partial_path: bool = false) -> Vector2i[]: pass

  ## Returns an array of dictionaries with point data (`id`: `Vector2i`, `position`: `Vector2`, `solid`: `bool`, `weight_scale`: `float`) within a `region`.
  func get_point_data_in_region(region: Rect2i) -> Dictionary[]: pass

  ## Returns an array with the points that are in the path found by `AStarGrid2D` between the given points. The array is ordered from the starting point to the ending point of the path.
  func get_point_path(from_id: Vector2i, to_id: Vector2i, allow_partial_path: bool = false) -> PackedVector2Array: pass

  ## Returns the position of the point associated with the given `id`.
  func get_point_position(id: Vector2i) -> Vector2: pass

  ## Returns the weight scale of the point associated with the given `id`.
  func get_point_weight_scale(id: Vector2i) -> float: pass

  ## Indicates that the grid parameters were changed and `update` needs to be called.
  func is_dirty() -> bool: pass

  ## Returns `true` if the `x` and `y` is a valid grid coordinate (id), i.e. if it is inside `region`. Equivalent to `region.has_point(Vector2i(x, y))`.
  func is_in_bounds(x: int, y: int) -> bool: pass

  ## Returns `true` if the `id` vector is a valid grid coordinate, i.e. if it is inside `region`. Equivalent to `region.has_point(id)`.
  func is_in_boundsv(id: Vector2i) -> bool: pass

  ## Returns `true` if a point is disabled for pathfinding. By default, all points are enabled.
  func is_point_solid(id: Vector2i) -> bool: pass

  ## Disables or enables the specified point for pathfinding. Useful for making an obstacle. By default, all points are enabled.
  func set_point_solid(id: Vector2i, solid: bool = true) -> void: pass

  ## Sets the `weight_scale` for the point with the given `id`. The `weight_scale` is multiplied by the result of `_compute_cost` when determining the overall cost of traveling across a segment from a neighboring point to this point.
  func set_point_weight_scale(id: Vector2i, weight_scale: float) -> void: pass

  ## Updates the internal state of the grid according to the parameters to prepare it to search the path. Needs to be called if parameters like `region`, `cell_size` or `offset` are changed. `is_dirty` will return `true` if this is the case and this needs to be called.
  func update() -> void: pass

  ## The cell shape. Affects how the positions are placed in the grid. If changed, `update` needs to be called before finding the next path.
  var cell_shape: int

  ## The size of the point cell which will be applied to calculate the resulting point position returned by `get_point_path`. If changed, `update` needs to be called before finding the next path.
  var cell_size: Vector2

  ## The default `Heuristic` which will be used to calculate the cost between two points if `_compute_cost` was not overridden.
  var default_compute_heuristic: int

  ## The default `Heuristic` which will be used to calculate the cost between the point and the end point if `_estimate_cost` was not overridden.
  var default_estimate_heuristic: int

  ## A specific `DiagonalMode` mode which will force the path to avoid or accept the specified diagonals.
  var diagonal_mode: int

  ## Enables or disables jumping to skip up the intermediate points and speeds up the searching algorithm.
  var jumping_enabled: bool

  ## The offset of the grid which will be applied to calculate the resulting point position returned by `get_point_path`. If changed, `update` needs to be called before finding the next path.
  var offset: Vector2

  ## The region of grid cells available for pathfinding. If changed, `update` needs to be called before finding the next path.
  var region: Rect2i

  ## The size of the grid (number of cells of size `cell_size` on each axis). If changed, `update` needs to be called before finding the next path.
  var size: Vector2i

  ## The [url=https://en.wikipedia.org/wiki/Euclidean_distance]Euclidean heuristic[/url] to be used for the pathfinding using the following formula:
  const HEURISTIC_EUCLIDEAN = 0

  ## The [url=https://en.wikipedia.org/wiki/Taxicab_geometry]Manhattan heuristic[/url] to be used for the pathfinding using the following formula:
  const HEURISTIC_MANHATTAN = 1

  ## The Octile heuristic to be used for the pathfinding using the following formula:
  const HEURISTIC_OCTILE = 2

  ## The [url=https://en.wikipedia.org/wiki/Chebyshev_distance]Chebyshev heuristic[/url] to be used for the pathfinding using the following formula:
  const HEURISTIC_CHEBYSHEV = 3

  ## Represents the size of the `Heuristic` enum.
  const HEURISTIC_MAX = 4

  ## The pathfinding algorithm will ignore solid neighbors around the target cell and allow passing using diagonals.
  const DIAGONAL_MODE_ALWAYS = 0

  ## The pathfinding algorithm will ignore all diagonals and the way will be always orthogonal.
  const DIAGONAL_MODE_NEVER = 1

  ## The pathfinding algorithm will avoid using diagonals if at least two obstacles have been placed around the neighboring cells of the specific path segment.
  const DIAGONAL_MODE_AT_LEAST_ONE_WALKABLE = 2

  ## The pathfinding algorithm will avoid using diagonals if any obstacle has been placed around the neighboring cells of the specific path segment.
  const DIAGONAL_MODE_ONLY_IF_NO_OBSTACLES = 3

  ## Represents the size of the `DiagonalMode` enum.
  const DIAGONAL_MODE_MAX = 4

  ## Rectangular cell shape.
  const CELL_SHAPE_SQUARE = 0

  ## Diamond cell shape (for isometric look). Cell coordinates layout where the horizontal axis goes up-right, and the vertical one goes down-right.
  const CELL_SHAPE_ISOMETRIC_RIGHT = 1

  ## Diamond cell shape (for isometric look). Cell coordinates layout where the horizontal axis goes down-right, and the vertical one goes down-left.
  const CELL_SHAPE_ISOMETRIC_DOWN = 2

  ## Represents the size of the `CellShape` enum.
  const CELL_SHAPE_MAX = 3
