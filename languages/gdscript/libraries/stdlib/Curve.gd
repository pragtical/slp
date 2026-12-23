## A mathematical curve.
class Curve extends Resource:

  ## Adds a point to the curve. For each side, if the `*_mode` is `TANGENT_LINEAR`, the `*_tangent` angle (in degrees) uses the slope of the curve halfway to the adjacent point. Allows custom assignments to the `*_tangent` angle if `*_mode` is set to `TANGENT_FREE`.
  func add_point(position: Vector2, left_tangent: float = 0, right_tangent: float = 0, left_mode: int = 0, right_mode: int = 0) -> int: pass

  ## Recomputes the baked cache of points for the curve.
  func bake() -> void: pass

  ## Removes duplicate points, i.e. points that are less than 0.00001 units (engine epsilon value) away from their neighbor on the curve.
  func clean_dupes() -> void: pass

  ## Removes all points from the curve.
  func clear_points() -> void: pass

  ## Returns the difference between `min_domain` and `max_domain`.
  func get_domain_range() -> float: pass

  ## Returns the left `TangentMode` for the point at `index`.
  func get_point_left_mode(index: int) -> int: pass

  ## Returns the left tangent angle (in degrees) for the point at `index`.
  func get_point_left_tangent(index: int) -> float: pass

  ## Returns the curve coordinates for the point at `index`.
  func get_point_position(index: int) -> Vector2: pass

  ## Returns the right `TangentMode` for the point at `index`.
  func get_point_right_mode(index: int) -> int: pass

  ## Returns the right tangent angle (in degrees) for the point at `index`.
  func get_point_right_tangent(index: int) -> float: pass

  ## Returns the difference between `min_value` and `max_value`.
  func get_value_range() -> float: pass

  ## Removes the point at `index` from the curve.
  func remove_point(index: int) -> void: pass

  ## Returns the Y value for the point that would exist at the X position `offset` along the curve.
  func sample(offset: float) -> float: pass

  ## Returns the Y value for the point that would exist at the X position `offset` along the curve using the baked cache. Bakes the curve's points if not already baked.
  func sample_baked(offset: float) -> float: pass

  ## Sets the left `TangentMode` for the point at `index` to `mode`.
  func set_point_left_mode(index: int, mode: int) -> void: pass

  ## Sets the left tangent angle for the point at `index` to `tangent`.
  func set_point_left_tangent(index: int, tangent: float) -> void: pass

  ## Assigns the horizontal position `offset` to the point at `index`.
  func set_point_offset(index: int, offset: float) -> int: pass

  ## Sets the right `TangentMode` for the point at `index` to `mode`.
  func set_point_right_mode(index: int, mode: int) -> void: pass

  ## Sets the right tangent angle for the point at `index` to `tangent`.
  func set_point_right_tangent(index: int, tangent: float) -> void: pass

  ## Assigns the vertical position `y` to the point at `index`.
  func set_point_value(index: int, y: float) -> void: pass

  ## Emitted when `max_domain` or `min_domain` is changed.
  signal domain_changed()

  ## Emitted when `max_value` or `min_value` is changed.
  signal range_changed()

  ## The number of points to include in the baked (i.e. cached) curve data.
  var bake_resolution: int

  ## The maximum domain (x-coordinate) that points can have.
  var max_domain: float

  ## The maximum value (y-coordinate) that points can have. Tangents can cause higher values between points.
  var max_value: float

  ## The minimum domain (x-coordinate) that points can have.
  var min_domain: float

  ## The minimum value (y-coordinate) that points can have. Tangents can cause lower values between points.
  var min_value: float

  ## The number of points describing the curve.
  var point_count: int

  ## The left `TangentMode` for the point at `index`.
  var point_{index}/left_mode: int

  ## The left tangent angle (in degrees) for the point at `index`.
  var point_{index}/left_tangent: float

  ## The position of the point at `index`.
  var point_{index}/position: Vector2

  ## The right `TangentMode` for the point at `index`.
  var point_{index}/right_mode: int

  ## The right tangent angle (in degrees) for the point at `index`.
  var point_{index}/right_tangent: float

  ## The tangent on this side of the point is user-defined.
  const TANGENT_FREE = 0

  ## The curve calculates the tangent on this side of the point as the slope halfway towards the adjacent point.
  const TANGENT_LINEAR = 1

  ## The total number of available tangent modes.
  const TANGENT_MODE_COUNT = 2
