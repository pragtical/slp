## A 2D vector using floating-point coordinates.
class Vector2:

  ## Returns a new vector with all components in absolute values (i.e. positive).
  func abs() -> Vector2: pass

  ## Returns this vector's angle with respect to the positive X axis, or `(1, 0)` vector, in radians.
  func angle() -> float: pass

  ## Returns the signed angle to the given vector, in radians. The result ranges from `-PI` to `PI` (inclusive).
  func angle_to(to: Vector2) -> float: pass

  ## Returns the signed angle between the X axis and the line from this vector to point `to`, in radians. The result ranges from `-PI` to `PI` (inclusive).
  func angle_to_point(to: Vector2) -> float: pass

  ## Returns this vector's aspect ratio, which is `x` divided by `y`.
  func aspect() -> float: pass

  ## Returns the derivative at the given `t` on the [url=https://en.wikipedia.org/wiki/B%C3%A9zier_curve]Bézier curve[/url] defined by this vector and the given `control_1`, `control_2`, and `end` points.
  func bezier_derivative(control_1: Vector2, control_2: Vector2, end: Vector2, t: float) -> Vector2: pass

  ## Returns the point at the given `t` on the [url=https://en.wikipedia.org/wiki/B%C3%A9zier_curve]Bézier curve[/url] defined by this vector and the given `control_1`, `control_2`, and `end` points.
  func bezier_interpolate(control_1: Vector2, control_2: Vector2, end: Vector2, t: float) -> Vector2: pass

  ## Returns the vector "bounced off" from a line defined by the given normal `n` perpendicular to the line.
  func bounce(n: Vector2) -> Vector2: pass

  ## Returns a new vector with all components rounded up (towards positive infinity).
  func ceil() -> Vector2: pass

  ## Returns a new vector with all components clamped between the components of `min` and `max`, by running [method @GlobalScope.clamp] on each component.
  func clamp(min: Vector2, max: Vector2) -> Vector2: pass

  ## Returns a new vector with all components clamped between `min` and `max`, by running [method @GlobalScope.clamp] on each component.
  func clampf(min: float, max: float) -> Vector2: pass

  ## Returns the 2D analog of the cross product for this vector and `with`.
  func cross(with: Vector2) -> float: pass

  ## Performs a cubic interpolation between this vector and `b` using `pre_a` and `post_b` as handles, and returns the result at position `weight`. `weight` is on the range of `0.0` to `1.0`, representing the amount of interpolation.
  func cubic_interpolate(b: Vector2, pre_a: Vector2, post_b: Vector2, weight: float) -> Vector2: pass

  ## Performs a cubic interpolation between this vector and `b` using `pre_a` and `post_b` as handles, and returns the result at position `weight`. `weight` is on the range of `0.0` to `1.0`, representing the amount of interpolation.
  func cubic_interpolate_in_time(b: Vector2, pre_a: Vector2, post_b: Vector2, weight: float, b_t: float, pre_a_t: float, post_b_t: float) -> Vector2: pass

  ## Returns the normalized vector pointing from this vector to `to`.
  func direction_to(to: Vector2) -> Vector2: pass

  ## Returns the squared [url=https://en.wikipedia.org/wiki/Euclidean_distance]Euclidean distance[/url] between this vector and `to`.
  func distance_squared_to(to: Vector2) -> float: pass

  ## Returns the [url=https://en.wikipedia.org/wiki/Euclidean_distance]Euclidean distance[/url] between this vector and `to`.
  func distance_to(to: Vector2) -> float: pass

  ## Returns the dot product of this vector and `with`. This can be used to compare the angle between two vectors. For example, this can be used to determine whether an enemy is facing the player.
  func dot(with: Vector2) -> float: pass

  ## Returns a new vector with all components rounded down (towards negative infinity).
  func floor() -> Vector2: pass

  ## Creates a `Vector2` rotated to the given `angle` in radians. This is equivalent to doing `Vector2(cos(angle), sin(angle))` or `Vector2.RIGHT.rotated(angle)`.
  static func from_angle(angle: float) -> Vector2: pass

  ## Returns the inverse of the vector. This is the same as `Vector2(1.0 / v.x, 1.0 / v.y)`.
  func inverse() -> Vector2: pass

  ## Returns `true` if this vector and `to` are approximately equal, by running [method @GlobalScope.is_equal_approx] on each component.
  func is_equal_approx(to: Vector2) -> bool: pass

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
  func lerp(to: Vector2, weight: float) -> Vector2: pass

  ## Returns the vector with a maximum length by limiting its length to `length`. If the vector is non-finite, the result is undefined.
  func limit_length(length: float = 1.0) -> Vector2: pass

  ## Returns the component-wise maximum of this and `with`, equivalent to `Vector2(maxf(x, with.x), maxf(y, with.y))`.
  func max(with: Vector2) -> Vector2: pass

  ## Returns the axis of the vector's highest value. See `AXIS_*` constants. If all components are equal, this method returns `AXIS_X`.
  func max_axis_index() -> int: pass

  ## Returns the component-wise maximum of this and `with`, equivalent to `Vector2(maxf(x, with), maxf(y, with))`.
  func maxf(with: float) -> Vector2: pass

  ## Returns the component-wise minimum of this and `with`, equivalent to `Vector2(minf(x, with.x), minf(y, with.y))`.
  func min(with: Vector2) -> Vector2: pass

  ## Returns the axis of the vector's lowest value. See `AXIS_*` constants. If all components are equal, this method returns `AXIS_Y`.
  func min_axis_index() -> int: pass

  ## Returns the component-wise minimum of this and `with`, equivalent to `Vector2(minf(x, with), minf(y, with))`.
  func minf(with: float) -> Vector2: pass

  ## Returns a new vector moved toward `to` by the fixed `delta` amount. Will not go past the final value.
  func move_toward(to: Vector2, delta: float) -> Vector2: pass

  ## Returns the result of scaling the vector to unit length. Equivalent to `v / v.length()`. Returns `(0, 0)` if `v.length() == 0`. See also `is_normalized`.
  func normalized() -> Vector2: pass

  ## Returns a perpendicular vector rotated 90 degrees counter-clockwise compared to the original, with the same length.
  func orthogonal() -> Vector2: pass

  ## Returns a vector composed of the [method @GlobalScope.fposmod] of this vector's components and `mod`.
  func posmod(mod: float) -> Vector2: pass

  ## Returns a vector composed of the [method @GlobalScope.fposmod] of this vector's components and `modv`'s components.
  func posmodv(modv: Vector2) -> Vector2: pass

  ## Returns a new vector resulting from projecting this vector onto the given vector `b`. The resulting new vector is parallel to `b`. See also `slide`.
  func project(b: Vector2) -> Vector2: pass

  ## Returns the result of reflecting the vector from a line defined by the given direction vector `line`.
  func reflect(line: Vector2) -> Vector2: pass

  ## Returns the result of rotating this vector by `angle` (in radians). See also [method @GlobalScope.deg_to_rad].
  func rotated(angle: float) -> Vector2: pass

  ## Returns a new vector with all components rounded to the nearest integer, with halfway cases rounded away from zero.
  func round() -> Vector2: pass

  ## Returns a new vector with each component set to `1.0` if it's positive, `-1.0` if it's negative, and `0.0` if it's zero. The result is identical to calling [method @GlobalScope.sign] on each component.
  func sign() -> Vector2: pass

  ## Returns the result of spherical linear interpolation between this vector and `to`, by amount `weight`. `weight` is on the range of 0.0 to 1.0, representing the amount of interpolation.
  func slerp(to: Vector2, weight: float) -> Vector2: pass

  ## Returns a new vector resulting from sliding this vector along a line with normal `n`. The resulting new vector is perpendicular to `n`, and is equivalent to this vector minus its projection on `n`. See also `project`.
  func slide(n: Vector2) -> Vector2: pass

  ## Returns a new vector with each component snapped to the nearest multiple of the corresponding component in `step`. This can also be used to round the components to an arbitrary number of decimals.
  func snapped(step: Vector2) -> Vector2: pass

  ## Returns a new vector with each component snapped to the nearest multiple of `step`. This can also be used to round the components to an arbitrary number of decimals.
  func snappedf(step: float) -> Vector2: pass

  ## The vector's X component. Also accessible by using the index position ``0``.
  var x: float

  ## The vector's Y component. Also accessible by using the index position ``1``.
  var y: float

  ## Enumerated value for the X axis. Returned by `max_axis_index` and `min_axis_index`.
  const AXIS_X = 0

  ## Enumerated value for the Y axis. Returned by `max_axis_index` and `min_axis_index`.
  const AXIS_Y = 1

  ## Zero vector, a vector with all components set to `0`.
  const ZERO = Vector2(0, 0)

  ## One vector, a vector with all components set to `1`.
  const ONE = Vector2(1, 1)

  ## Infinity vector, a vector with all components set to [constant @GDScript.INF].
  const INF = Vector2(inf, inf)

  ## Left unit vector. Represents the direction of left.
  const LEFT = Vector2(-1, 0)

  ## Right unit vector. Represents the direction of right.
  const RIGHT = Vector2(1, 0)

  ## Up unit vector. Y is down in 2D, so this vector points -Y.
  const UP = Vector2(0, -1)

  ## Down unit vector. Y is down in 2D, so this vector points +Y.
  const DOWN = Vector2(0, 1)
