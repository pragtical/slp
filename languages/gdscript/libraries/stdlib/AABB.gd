## A 3D axis-aligned bounding box.
class AABB:

  ## Returns an `AABB` equivalent to this bounding box, with its width, height, and depth modified to be non-negative values.
  func abs() -> AABB: pass

  ## Returns `true` if this bounding box completely encloses the `with` box. The edges of both boxes are included.
  func encloses(with: AABB) -> bool: pass

  ## Returns a copy of this bounding box expanded to align the edges with the given `to_point`, if necessary.
  func expand(to_point: Vector3) -> AABB: pass

  ## Returns the center point of the bounding box. This is the same as `position + (size / 2.0)`.
  func get_center() -> Vector3: pass

  ## Returns the position of one of the 8 vertices that compose this bounding box. With an `idx` of `0` this is the same as `position`, and an `idx` of `7` is the same as `end`.
  func get_endpoint(idx: int) -> Vector3: pass

  ## Returns the longest normalized axis of this bounding box's `size`, as a `Vector3` (`Vector3.RIGHT`, `Vector3.UP`, or `Vector3.BACK`).
  func get_longest_axis() -> Vector3: pass

  ## Returns the index to the longest axis of this bounding box's `size` (see `Vector3.AXIS_X`, `Vector3.AXIS_Y`, and `Vector3.AXIS_Z`).
  func get_longest_axis_index() -> int: pass

  ## Returns the longest dimension of this bounding box's `size`.
  func get_longest_axis_size() -> float: pass

  ## Returns the shortest normalized axis of this bounding box's `size`, as a `Vector3` (`Vector3.RIGHT`, `Vector3.UP`, or `Vector3.BACK`).
  func get_shortest_axis() -> Vector3: pass

  ## Returns the index to the shortest axis of this bounding box's `size` (see `Vector3.AXIS_X`, `Vector3.AXIS_Y`, and `Vector3.AXIS_Z`).
  func get_shortest_axis_index() -> int: pass

  ## Returns the shortest dimension of this bounding box's `size`.
  func get_shortest_axis_size() -> float: pass

  ## Returns the vertex's position of this bounding box that's the farthest in the given direction. This point is commonly known as the support point in collision detection algorithms.
  func get_support(direction: Vector3) -> Vector3: pass

  ## Returns the bounding box's volume. This is equivalent to `size.x * size.y * size.z`. See also `has_volume`.
  func get_volume() -> float: pass

  ## Returns a copy of this bounding box extended on all sides by the given amount `by`. A negative amount shrinks the box instead.
  func grow(by: float) -> AABB: pass

  ## Returns `true` if the bounding box contains the given `point`. By convention, points exactly on the right, top, and front sides are not included.
  func has_point(point: Vector3) -> bool: pass

  ## Returns `true` if this bounding box has a surface or a length, that is, at least one component of `size` is greater than `0`. Otherwise, returns `false`.
  func has_surface() -> bool: pass

  ## Returns `true` if this bounding box's width, height, and depth are all positive. See also `get_volume`.
  func has_volume() -> bool: pass

  ## Returns the intersection between this bounding box and `with`. If the boxes do not intersect, returns an empty `AABB`. If the boxes intersect at the edge, returns a flat `AABB` with no volume (see `has_surface` and `has_volume`).
  func intersection(with: AABB) -> AABB: pass

  ## Returns `true` if this bounding box overlaps with the box `with`. The edges of both boxes are always excluded.
  func intersects(with: AABB) -> bool: pass

  ## Returns `true` if this bounding box is on both sides of the given `plane`.
  func intersects_plane(plane: Plane) -> bool: pass

  ## Returns the first point where this bounding box and the given ray intersect, as a `Vector3`. If no intersection occurs, returns `null`.
  func intersects_ray(from: Vector3, dir: Vector3) -> Variant: pass

  ## Returns the first point where this bounding box and the given segment intersect, as a `Vector3`. If no intersection occurs, returns `null`.
  func intersects_segment(from: Vector3, to: Vector3) -> Variant: pass

  ## Returns `true` if this bounding box and `aabb` are approximately equal, by calling `Vector3.is_equal_approx` on the `position` and the `size`.
  func is_equal_approx(aabb: AABB) -> bool: pass

  ## Returns `true` if this bounding box's values are finite, by calling `Vector3.is_finite` on the `position` and the `size`.
  func is_finite() -> bool: pass

  ## Returns an `AABB` that encloses both this bounding box and `with` around the edges. See also `encloses`.
  func merge(with: AABB) -> AABB: pass

  ## The ending point. This is usually the corner on the top-right and back of the bounding box, and is equivalent to `position + size`. Setting this point affects the `size`.
  var end: Vector3

  ## The origin point. This is usually the corner on the bottom-left and forward of the bounding box.
  var position: Vector3

  ## The bounding box's width, height, and depth starting from `position`. Setting this value also affects the `end` point.
  var size: Vector3
