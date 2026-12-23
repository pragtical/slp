## A 4D vector using floating-point coordinates.
class Vector4:

  ## Returns a new vector with all components in absolute values (i.e. positive).
  func abs() -> Vector4: pass

  ## Returns a new vector with all components rounded up (towards positive infinity).
  func ceil() -> Vector4: pass

  ## Returns a new vector with all components clamped between the components of `min` and `max`, by running [method @GlobalScope.clamp] on each component.
  func clamp(min: Vector4, max: Vector4) -> Vector4: pass

  ## Returns a new vector with all components clamped between `min` and `max`, by running [method @GlobalScope.clamp] on each component.
  func clampf(min: float, max: float) -> Vector4: pass

  ## Performs a cubic interpolation between this vector and `b` using `pre_a` and `post_b` as handles, and returns the result at position `weight`. `weight` is on the range of `0.0` to `1.0`, representing the amount of interpolation.
  func cubic_interpolate(b: Vector4, pre_a: Vector4, post_b: Vector4, weight: float) -> Vector4: pass

  ## Performs a cubic interpolation between this vector and `b` using `pre_a` and `post_b` as handles, and returns the result at position `weight`. `weight` is on the range of `0.0` to `1.0`, representing the amount of interpolation.
  func cubic_interpolate_in_time(b: Vector4, pre_a: Vector4, post_b: Vector4, weight: float, b_t: float, pre_a_t: float, post_b_t: float) -> Vector4: pass

  ## Returns the normalized vector pointing from this vector to `to`.
  func direction_to(to: Vector4) -> Vector4: pass

  ## Returns the squared [url=https://en.wikipedia.org/wiki/Euclidean_distance]Euclidean distance[/url] between this vector and `to`.
  func distance_squared_to(to: Vector4) -> float: pass

  ## Returns the [url=https://en.wikipedia.org/wiki/Euclidean_distance]Euclidean distance[/url] between this vector and `to`.
  func distance_to(to: Vector4) -> float: pass

  ## Returns the dot product of this vector and `with`.
  func dot(with: Vector4) -> float: pass

  ## Returns a new vector with all components rounded down (towards negative infinity).
  func floor() -> Vector4: pass

  ## Returns the inverse of the vector. This is the same as `Vector4(1.0 / v.x, 1.0 / v.y, 1.0 / v.z, 1.0 / v.w)`.
  func inverse() -> Vector4: pass

  ## Returns `true` if this vector and `to` are approximately equal, by running [method @GlobalScope.is_equal_approx] on each component.
  func is_equal_approx(to: Vector4) -> bool: pass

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
  func lerp(to: Vector4, weight: float) -> Vector4: pass

  ## Returns the component-wise maximum of this and `with`, equivalent to `Vector4(maxf(x, with.x), maxf(y, with.y), maxf(z, with.z), maxf(w, with.w))`.
  func max(with: Vector4) -> Vector4: pass

  ## Returns the axis of the vector's highest value. See `AXIS_*` constants. If all components are equal, this method returns `AXIS_X`.
  func max_axis_index() -> int: pass

  ## Returns the component-wise maximum of this and `with`, equivalent to `Vector4(maxf(x, with), maxf(y, with), maxf(z, with), maxf(w, with))`.
  func maxf(with: float) -> Vector4: pass

  ## Returns the component-wise minimum of this and `with`, equivalent to `Vector4(minf(x, with.x), minf(y, with.y), minf(z, with.z), minf(w, with.w))`.
  func min(with: Vector4) -> Vector4: pass

  ## Returns the axis of the vector's lowest value. See `AXIS_*` constants. If all components are equal, this method returns `AXIS_W`.
  func min_axis_index() -> int: pass

  ## Returns the component-wise minimum of this and `with`, equivalent to `Vector4(minf(x, with), minf(y, with), minf(z, with), minf(w, with))`.
  func minf(with: float) -> Vector4: pass

  ## Returns the result of scaling the vector to unit length. Equivalent to `v / v.length()`. Returns `(0, 0, 0, 0)` if `v.length() == 0`. See also `is_normalized`.
  func normalized() -> Vector4: pass

  ## Returns a vector composed of the [method @GlobalScope.fposmod] of this vector's components and `mod`.
  func posmod(mod: float) -> Vector4: pass

  ## Returns a vector composed of the [method @GlobalScope.fposmod] of this vector's components and `modv`'s components.
  func posmodv(modv: Vector4) -> Vector4: pass

  ## Returns a new vector with all components rounded to the nearest integer, with halfway cases rounded away from zero.
  func round() -> Vector4: pass

  ## Returns a new vector with each component set to `1.0` if it's positive, `-1.0` if it's negative, and `0.0` if it's zero. The result is identical to calling [method @GlobalScope.sign] on each component.
  func sign() -> Vector4: pass

  ## Returns a new vector with each component snapped to the nearest multiple of the corresponding component in `step`. This can also be used to round the components to an arbitrary number of decimals.
  func snapped(step: Vector4) -> Vector4: pass

  ## Returns a new vector with each component snapped to the nearest multiple of `step`. This can also be used to round the components to an arbitrary number of decimals.
  func snappedf(step: float) -> Vector4: pass

  ## The vector's W component. Also accessible by using the index position ``3``.
  var w: float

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

  ## Enumerated value for the W axis. Returned by `max_axis_index` and `min_axis_index`.
  const AXIS_W = 3

  ## Zero vector, a vector with all components set to `0`.
  const ZERO = Vector4(0, 0, 0, 0)

  ## One vector, a vector with all components set to `1`.
  const ONE = Vector4(1, 1, 1, 1)

  ## Infinity vector, a vector with all components set to [constant @GDScript.INF].
  const INF = Vector4(inf, inf, inf, inf)
