## A 3D vector using floating-point coordinates.
class Vector3:

  ## Returns a new vector with all components in absolute values (i.e. positive).
  func abs() -> Vector3: pass

  ## Returns the unsigned minimum angle to the given vector, in radians.
  func angle_to(to: Vector3) -> float: pass

  ## Returns the derivative at the given `t` on the [url=https://en.wikipedia.org/wiki/B%C3%A9zier_curve]Bézier curve[/url] defined by this vector and the given `control_1`, `control_2`, and `end` points.
  func bezier_derivative(control_1: Vector3, control_2: Vector3, end: Vector3, t: float) -> Vector3: pass

  ## Returns the point at the given `t` on the [url=https://en.wikipedia.org/wiki/B%C3%A9zier_curve]Bézier curve[/url] defined by this vector and the given `control_1`, `control_2`, and `end` points.
  func bezier_interpolate(control_1: Vector3, control_2: Vector3, end: Vector3, t: float) -> Vector3: pass

  ## Returns the vector "bounced off" from a plane defined by the given normal `n`.
  func bounce(n: Vector3) -> Vector3: pass

  ## Returns a new vector with all components rounded up (towards positive infinity).
  func ceil() -> Vector3: pass

  ## Returns a new vector with all components clamped between the components of `min` and `max`, by running [method @GlobalScope.clamp] on each component.
  func clamp(min: Vector3, max: Vector3) -> Vector3: pass

  ## Returns a new vector with all components clamped between `min` and `max`, by running [method @GlobalScope.clamp] on each component.
  func clampf(min: float, max: float) -> Vector3: pass

  ## Returns the cross product of this vector and `with`.
  func cross(with: Vector3) -> Vector3: pass

  ## Performs a cubic interpolation between this vector and `b` using `pre_a` and `post_b` as handles, and returns the result at position `weight`. `weight` is on the range of `0.0` to `1.0`, representing the amount of interpolation.
  func cubic_interpolate(b: Vector3, pre_a: Vector3, post_b: Vector3, weight: float) -> Vector3: pass

  ## Performs a cubic interpolation between this vector and `b` using `pre_a` and `post_b` as handles, and returns the result at position `weight`. `weight` is on the range of `0.0` to `1.0`, representing the amount of interpolation.
  func cubic_interpolate_in_time(b: Vector3, pre_a: Vector3, post_b: Vector3, weight: float, b_t: float, pre_a_t: float, post_b_t: float) -> Vector3: pass

  ## Returns the normalized vector pointing from this vector to `to`.
  func direction_to(to: Vector3) -> Vector3: pass

  ## Returns the squared [url=https://en.wikipedia.org/wiki/Euclidean_distance]Euclidean distance[/url] between this vector and `to`.
  func distance_squared_to(to: Vector3) -> float: pass

  ## Returns the [url=https://en.wikipedia.org/wiki/Euclidean_distance]Euclidean distance[/url] between this vector and `to`.
  func distance_to(to: Vector3) -> float: pass

  ## Returns the dot product of this vector and `with`. This can be used to compare the angle between two vectors. For example, this can be used to determine whether an enemy is facing the player.
  func dot(with: Vector3) -> float: pass

  ## Returns a new vector with all components rounded down (towards negative infinity).
  func floor() -> Vector3: pass

  ## Returns the inverse of the vector. This is the same as `Vector3(1.0 / v.x, 1.0 / v.y, 1.0 / v.z)`.
  func inverse() -> Vector3: pass

  ## Returns `true` if this vector and `to` are approximately equal, by running [method @GlobalScope.is_equal_approx] on each component.
  func is_equal_approx(to: Vector3) -> bool: pass

  ## Returns `true` if this vector is finite, by calling [method @GlobalScope.is_finite] on each component.
  func is_finite() -> bool: pass

  ## Returns `true` if the vector is normalized, i.e. its length is approximately equal to 1.
  func is_normalized() -> bool: pass

  ## Returns `true` if this vector's values are approximately zero, by running [method @GlobalScope.is_zero_approx] on each component.
  func is_zero_approx() -> bool: pass

  ## Returns the length (magnitude) of this vector.
  func length() -> float: pass

  ## Returns the squared length (squared magnitude) of this vector.
  func length_squared() -> float: pass

  ## Returns the result of the linear interpolation between this vector and `to` by amount `weight`. `weight` is on the range of `0.0` to `1.0`, representing the amount of interpolation.
  func lerp(to: Vector3, weight: float) -> Vector3: pass

  ## Returns the vector with a maximum length by limiting its length to `length`. If the vector is non-finite, the result is undefined.
  func limit_length(length: float = 1.0) -> Vector3: pass

  ## Returns the component-wise maximum of this and `with`, equivalent to `Vector3(maxf(x, with.x), maxf(y, with.y), maxf(z, with.z))`.
  func max(with: Vector3) -> Vector3: pass

  ## Returns the axis of the vector's highest value. See `AXIS_*` constants. If all components are equal, this method returns `AXIS_X`.
  func max_axis_index() -> int: pass

  ## Returns the component-wise maximum of this and `with`, equivalent to `Vector3(maxf(x, with), maxf(y, with), maxf(z, with))`.
  func maxf(with: float) -> Vector3: pass

  ## Returns the component-wise minimum of this and `with`, equivalent to `Vector3(minf(x, with.x), minf(y, with.y), minf(z, with.z))`.
  func min(with: Vector3) -> Vector3: pass

  ## Returns the axis of the vector's lowest value. See `AXIS_*` constants. If all components are equal, this method returns `AXIS_Z`.
  func min_axis_index() -> int: pass

  ## Returns the component-wise minimum of this and `with`, equivalent to `Vector3(minf(x, with), minf(y, with), minf(z, with))`.
  func minf(with: float) -> Vector3: pass

  ## Returns a new vector moved toward `to` by the fixed `delta` amount. Will not go past the final value.
  func move_toward(to: Vector3, delta: float) -> Vector3: pass

  ## Returns the result of scaling the vector to unit length. Equivalent to `v / v.length()`. Returns `(0, 0, 0)` if `v.length() == 0`. See also `is_normalized`.
  func normalized() -> Vector3: pass

  ## Returns the `Vector3` from an octahedral-compressed form created using `octahedron_encode` (stored as a `Vector2`).
  static func octahedron_decode(uv: Vector2) -> Vector3: pass

  ## Returns the octahedral-encoded (oct32) form of this `Vector3` as a `Vector2`. Since a `Vector2` occupies 1/3 less memory compared to `Vector3`, this form of compression can be used to pass greater amounts of `normalized` `Vector3`s without increasing storage or memory requirements. See also `octahedron_decode`.
  func octahedron_encode() -> Vector2: pass

  ## Returns the outer product with `with`.
  func outer(with: Vector3) -> Basis: pass

  ## Returns a vector composed of the [method @GlobalScope.fposmod] of this vector's components and `mod`.
  func posmod(mod: float) -> Vector3: pass

  ## Returns a vector composed of the [method @GlobalScope.fposmod] of this vector's components and `modv`'s components.
  func posmodv(modv: Vector3) -> Vector3: pass

  ## Returns a new vector resulting from projecting this vector onto the given vector `b`. The resulting new vector is parallel to `b`. See also `slide`.
  func project(b: Vector3) -> Vector3: pass

  ## Returns the result of reflecting the vector through a plane defined by the given normal vector `n`.
  func reflect(n: Vector3) -> Vector3: pass

  ## Returns the result of rotating this vector around a given axis by `angle` (in radians). The axis must be a normalized vector. See also [method @GlobalScope.deg_to_rad].
  func rotated(axis: Vector3, angle: float) -> Vector3: pass

  ## Returns a new vector with all components rounded to the nearest integer, with halfway cases rounded away from zero.
  func round() -> Vector3: pass

  ## Returns a new vector with each component set to `1.0` if it's positive, `-1.0` if it's negative, and `0.0` if it's zero. The result is identical to calling [method @GlobalScope.sign] on each component.
  func sign() -> Vector3: pass

  ## Returns the signed angle to the given vector, in radians. The sign of the angle is positive in a counter-clockwise direction and negative in a clockwise direction when viewed from the side specified by the `axis`.
  func signed_angle_to(to: Vector3, axis: Vector3) -> float: pass

  ## Returns the result of spherical linear interpolation between this vector and `to`, by amount `weight`. `weight` is on the range of 0.0 to 1.0, representing the amount of interpolation.
  func slerp(to: Vector3, weight: float) -> Vector3: pass

  ## Returns a new vector resulting from sliding this vector along a plane with normal `n`. The resulting new vector is perpendicular to `n`, and is equivalent to this vector minus its projection on `n`. See also `project`.
  func slide(n: Vector3) -> Vector3: pass

  ## Returns a new vector with each component snapped to the nearest multiple of the corresponding component in `step`. This can also be used to round the components to an arbitrary number of decimals.
  func snapped(step: Vector3) -> Vector3: pass

  ## Returns a new vector with each component snapped to the nearest multiple of `step`. This can also be used to round the components to an arbitrary number of decimals.
  func snappedf(step: float) -> Vector3: pass

  ## The vector's X component. Also accessible by using the index position ``0``.
  var x: float

  ## The vector's Y component. Also accessible by using the index position ``1``.
  var y: float

  ## The vector's Z component. Also accessible by using the index position ``2``.
  var z: float

  ## Enumerated value for the X axis. Returned by `max_axis_index` and `min_axis_index`.
  const AXIS_X = 0

  ## Enumerated value for the Y axis. Returned by `max_axis_index` and `min_axis_index`.
  const AXIS_Y = 1

  ## Enumerated value for the Z axis. Returned by `max_axis_index` and `min_axis_index`.
  const AXIS_Z = 2

  ## Zero vector, a vector with all components set to `0`.
  const ZERO = Vector3(0, 0, 0)

  ## One vector, a vector with all components set to `1`.
  const ONE = Vector3(1, 1, 1)

  ## Infinity vector, a vector with all components set to [constant @GDScript.INF].
  const INF = Vector3(inf, inf, inf)

  ## Left unit vector. Represents the local direction of left, and the global direction of west.
  const LEFT = Vector3(-1, 0, 0)

  ## Right unit vector. Represents the local direction of right, and the global direction of east.
  const RIGHT = Vector3(1, 0, 0)

  ## Up unit vector.
  const UP = Vector3(0, 1, 0)

  ## Down unit vector.
  const DOWN = Vector3(0, -1, 0)

  ## Forward unit vector. Represents the local direction of forward, and the global direction of north. Keep in mind that the forward direction for lights, cameras, etc is different from 3D assets like characters, which face towards the camera by convention. Use `Vector3.MODEL_FRONT` and similar constants when working in 3D asset space.
  const FORWARD = Vector3(0, 0, -1)

  ## Back unit vector. Represents the local direction of back, and the global direction of south.
  const BACK = Vector3(0, 0, 1)

  ## Unit vector pointing towards the left side of imported 3D assets.
  const MODEL_LEFT = Vector3(1, 0, 0)

  ## Unit vector pointing towards the right side of imported 3D assets.
  const MODEL_RIGHT = Vector3(-1, 0, 0)

  ## Unit vector pointing towards the top side (up) of imported 3D assets.
  const MODEL_TOP = Vector3(0, 1, 0)

  ## Unit vector pointing towards the bottom side (down) of imported 3D assets.
  const MODEL_BOTTOM = Vector3(0, -1, 0)

  ## Unit vector pointing towards the front side (facing forward) of imported 3D assets.
  const MODEL_FRONT = Vector3(0, 0, 1)

  ## Unit vector pointing towards the rear side (back) of imported 3D assets.
  const MODEL_REAR = Vector3(0, 0, -1)
