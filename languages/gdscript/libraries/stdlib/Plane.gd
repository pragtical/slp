## A plane in Hessian normal form.
class Plane:

  ## Returns the shortest distance from the plane to the position `point`. If the point is above the plane, the distance will be positive. If below, the distance will be negative.
  func distance_to(point: Vector3) -> float: pass

  ## Returns the center of the plane.
  func get_center() -> Vector3: pass

  ## Returns `true` if `point` is inside the plane. Comparison uses a custom minimum `tolerance` threshold.
  func has_point(point: Vector3, tolerance: float = 1e-05) -> bool: pass

  ## Returns the intersection point of the three planes `b`, `c` and this plane. If no intersection is found, `null` is returned.
  func intersect_3(b: Plane, c: Plane) -> Variant: pass

  ## Returns the intersection point of a ray consisting of the position `from` and the direction normal `dir` with this plane. If no intersection is found, `null` is returned.
  func intersects_ray(from: Vector3, dir: Vector3) -> Variant: pass

  ## Returns the intersection point of a segment from position `from` to position `to` with this plane. If no intersection is found, `null` is returned.
  func intersects_segment(from: Vector3, to: Vector3) -> Variant: pass

  ## Returns `true` if this plane and `to_plane` are approximately equal, by running [method @GlobalScope.is_equal_approx] on each component.
  func is_equal_approx(to_plane: Plane) -> bool: pass

  ## Returns `true` if this plane is finite, by calling [method @GlobalScope.is_finite] on each component.
  func is_finite() -> bool: pass

  ## Returns `true` if `point` is located above the plane.
  func is_point_over(point: Vector3) -> bool: pass

  ## Returns a copy of the plane, with normalized `normal` (so it's a unit vector). Returns `Plane(0, 0, 0, 0)` if `normal` can't be normalized (it has zero length).
  func normalized() -> Plane: pass

  ## Returns the orthogonal projection of `point` into a point in the plane.
  func project(point: Vector3) -> Vector3: pass

  ## The distance from the origin to the plane, expressed in terms of `normal` (according to its direction and magnitude). Actual absolute distance from the origin to the plane can be calculated as `abs(d) / normal.length()` (if `normal` has zero length then this `Plane` does not represent a valid plane).
  var d: float

  ## The normal of the plane, typically a unit vector. Shouldn't be a zero vector as `Plane` with such `normal` does not represent a valid plane.
  var normal: Vector3

  ## The X component of the plane's `normal` vector.
  var x: float

  ## The Y component of the plane's `normal` vector.
  var y: float

  ## The Z component of the plane's `normal` vector.
  var z: float

  ## A plane that extends in the Y and Z axes (normal vector points +X).
  const PLANE_YZ = Plane(1, 0, 0, 0)

  ## A plane that extends in the X and Z axes (normal vector points +Y).
  const PLANE_XZ = Plane(0, 1, 0, 0)

  ## A plane that extends in the X and Y axes (normal vector points +Z).
  const PLANE_XY = Plane(0, 0, 1, 0)
