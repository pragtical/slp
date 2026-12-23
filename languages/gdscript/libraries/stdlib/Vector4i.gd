## A 4D vector using integer coordinates.
class Vector4i:

  ## Returns a new vector with all components in absolute values (i.e. positive).
  func abs() -> Vector4i: pass

  ## Returns a new vector with all components clamped between the components of `min` and `max`, by running [method @GlobalScope.clamp] on each component.
  func clamp(min: Vector4i, max: Vector4i) -> Vector4i: pass

  ## Returns a new vector with all components clamped between `min` and `max`, by running [method @GlobalScope.clamp] on each component.
  func clampi(min: int, max: int) -> Vector4i: pass

  ## Returns the squared [url=https://en.wikipedia.org/wiki/Euclidean_distance]Euclidean distance[/url] between this vector and `to`.
  func distance_squared_to(to: Vector4i) -> int: pass

  ## Returns the [url=https://en.wikipedia.org/wiki/Euclidean_distance]Euclidean distance[/url] between this vector and `to`.
  func distance_to(to: Vector4i) -> float: pass

  ## Returns the length (magnitude) of this vector.
  func length() -> float: pass

  ## Returns the squared length (squared magnitude) of this vector.
  func length_squared() -> int: pass

  ## Returns the component-wise maximum of this and `with`, equivalent to `Vector4i(maxi(x, with.x), maxi(y, with.y), maxi(z, with.z), maxi(w, with.w))`.
  func max(with: Vector4i) -> Vector4i: pass

  ## Returns the axis of the vector's highest value. See `AXIS_*` constants. If all components are equal, this method returns `AXIS_X`.
  func max_axis_index() -> int: pass

  ## Returns the component-wise maximum of this and `with`, equivalent to `Vector4i(maxi(x, with), maxi(y, with), maxi(z, with), maxi(w, with))`.
  func maxi(with: int) -> Vector4i: pass

  ## Returns the component-wise minimum of this and `with`, equivalent to `Vector4i(mini(x, with.x), mini(y, with.y), mini(z, with.z), mini(w, with.w))`.
  func min(with: Vector4i) -> Vector4i: pass

  ## Returns the axis of the vector's lowest value. See `AXIS_*` constants. If all components are equal, this method returns `AXIS_W`.
  func min_axis_index() -> int: pass

  ## Returns the component-wise minimum of this and `with`, equivalent to `Vector4i(mini(x, with), mini(y, with), mini(z, with), mini(w, with))`.
  func mini(with: int) -> Vector4i: pass

  ## Returns a new vector with each component set to `1` if it's positive, `-1` if it's negative, and `0` if it's zero. The result is identical to calling [method @GlobalScope.sign] on each component.
  func sign() -> Vector4i: pass

  ## Returns a new vector with each component snapped to the closest multiple of the corresponding component in `step`.
  func snapped(step: Vector4i) -> Vector4i: pass

  ## Returns a new vector with each component snapped to the closest multiple of `step`.
  func snappedi(step: int) -> Vector4i: pass

  ## The vector's W component. Also accessible by using the index position ``3``.
  var w: int

  ## The vector's X component. Also accessible by using the index position ``0``.
  var x: int

  ## The vector's Y component. Also accessible by using the index position ``1``.
  var y: int

  ## The vector's Z component. Also accessible by using the index position ``2``.
  var z: int

  ## Enumerated value for the X axis. Returned by `max_axis_index` and `min_axis_index`.
  const AXIS_X = 0

  ## Enumerated value for the Y axis. Returned by `max_axis_index` and `min_axis_index`.
  const AXIS_Y = 1

  ## Enumerated value for the Z axis. Returned by `max_axis_index` and `min_axis_index`.
  const AXIS_Z = 2

  ## Enumerated value for the W axis. Returned by `max_axis_index` and `min_axis_index`.
  const AXIS_W = 3

  ## Zero vector, a vector with all components set to `0`.
  const ZERO = Vector4i(0, 0, 0, 0)

  ## One vector, a vector with all components set to `1`.
  const ONE = Vector4i(1, 1, 1, 1)

  ## Min vector, a vector with all components equal to `INT32_MIN`. Can be used as a negative integer equivalent of `Vector4.INF`.
  const MIN = Vector4i(-2147483648, -2147483648, -2147483648, -2147483648)

  ## Max vector, a vector with all components equal to `INT32_MAX`. Can be used as an integer equivalent of `Vector4.INF`.
  const MAX = Vector4i(2147483647, 2147483647, 2147483647, 2147483647)
