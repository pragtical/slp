## Describes a Bézier curve in 2D space.
class Curve2D extends Resource:

  ## Adds a point with the specified `position` relative to the curve's own position, with control points `in` and `out`. Appends the new point at the end of the point list.
  func add_point(position: Vector2, in: Vector2 = Vector2(0, 0), out: Vector2 = Vector2(0, 0), index: int = -1) -> void: pass

  ## Removes all points from the curve.
  func clear_points() -> void: pass

  ## Returns the total length of the curve, based on the cached points. Given enough density (see `bake_interval`), it should be approximate enough.
  func get_baked_length() -> float: pass

  ## Returns the cache of points as a `PackedVector2Array`.
  func get_baked_points() -> PackedVector2Array: pass

  ## Returns the closest offset to `to_point`. This offset is meant to be used in `sample_baked`.
  func get_closest_offset(to_point: Vector2) -> float: pass

  ## Returns the closest point on baked segments (in curve's local space) to `to_point`.
  func get_closest_point(to_point: Vector2) -> Vector2: pass

  ## Returns the position of the control point leading to the vertex `idx`. The returned position is relative to the vertex `idx`. If the index is out of bounds, the function sends an error to the console, and returns `(0, 0)`.
  func get_point_in(idx: int) -> Vector2: pass

  ## Returns the position of the control point leading out of the vertex `idx`. The returned position is relative to the vertex `idx`. If the index is out of bounds, the function sends an error to the console, and returns `(0, 0)`.
  func get_point_out(idx: int) -> Vector2: pass

  ## Returns the position of the vertex `idx`. If the index is out of bounds, the function sends an error to the console, and returns `(0, 0)`.
  func get_point_position(idx: int) -> Vector2: pass

  ## Deletes the point `idx` from the curve. Sends an error to the console if `idx` is out of bounds.
  func remove_point(idx: int) -> void: pass

  ## Returns the position between the vertex `idx` and the vertex `idx + 1`, where `t` controls if the point is the first vertex (`t = 0.0`), the last vertex (`t = 1.0`), or in between. Values of `t` outside the range (`0.0 <= t <= 1.0`) give strange, but predictable results.
  func sample(idx: int, t: float) -> Vector2: pass

  ## Returns a point within the curve at position `offset`, where `offset` is measured as a pixel distance along the curve.
  func sample_baked(offset: float = 0.0, cubic: bool = false) -> Vector2: pass

  ## Similar to `sample_baked`, but returns `Transform2D` that includes a rotation along the curve, with `Transform2D.origin` as the point position and the `Transform2D.x` vector pointing in the direction of the path at that point. Returns an empty transform if the length of the curve is `0`.
  func sample_baked_with_rotation(offset: float = 0.0, cubic: bool = false) -> Transform2D: pass

  ## Returns the position at the vertex `fofs`. It calls `sample` using the integer part of `fofs` as `idx`, and its fractional part as `t`.
  func samplef(fofs: float) -> Vector2: pass

  ## Sets the position of the control point leading to the vertex `idx`. If the index is out of bounds, the function sends an error to the console. The position is relative to the vertex.
  func set_point_in(idx: int, position: Vector2) -> void: pass

  ## Sets the position of the control point leading out of the vertex `idx`. If the index is out of bounds, the function sends an error to the console. The position is relative to the vertex.
  func set_point_out(idx: int, position: Vector2) -> void: pass

  ## Sets the position for the vertex `idx`. If the index is out of bounds, the function sends an error to the console.
  func set_point_position(idx: int, position: Vector2) -> void: pass

  ## Returns a list of points along the curve, with a curvature controlled point density. That is, the curvier parts will have more points than the straighter parts.
  func tessellate(max_stages: int = 5, tolerance_degrees: float = 4) -> PackedVector2Array: pass

  ## Returns a list of points along the curve, with almost uniform density. `max_stages` controls how many subdivisions a curve segment may face before it is considered approximate enough. Each subdivision splits the segment in half, so the default 5 stages may mean up to 32 subdivisions per curve segment. Increase with care!
  func tessellate_even_length(max_stages: int = 5, tolerance_length: float = 20.0) -> PackedVector2Array: pass

  ## The distance in pixels between two adjacent cached points. Changing it forces the cache to be recomputed the next time the `get_baked_points` or `get_baked_length` function is called. The smaller the distance, the more points in the cache and the more memory it will consume, so use with care.
  var bake_interval: float

  ## The number of points describing the curve.
  var point_count: int

  ## The position of the control point leading to the vertex at `index`.
  var point_{index}/in: Vector2

  ## The position of the control point leading out of the vertex at `index`.
  var point_{index}/out: Vector2

  ## The position of for the vertex at `index`.
  var point_{index}/position: Vector2
