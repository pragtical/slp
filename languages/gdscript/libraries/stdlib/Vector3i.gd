## A 3D vector using integer coordinates.
class Vector3i:

  ## Returns a new vector with all components in absolute values (i.e. positive).
  func abs() -> Vector3i: pass

  ## Returns a new vector with all components clamped between the components of `min` and `max`, by running [method @GlobalScope.clamp] on each component.
  func clamp(min: Vector3i, max: Vector3i) -> Vector3i: pass

  ## Returns a new vector with all components clamped between `min` and `max`, by running [method @GlobalScope.clamp] on each component.
  func clampi(min: int, max: int) -> Vector3i: pass

  ## Returns the squared [url=https://en.wikipedia.org/wiki/Euclidean_distance]Euclidean distance[/url] between this vector and `to`.
  func distance_squared_to(to: Vector3i) -> int: pass

  ## Returns the [url=https://en.wikipedia.org/wiki/Euclidean_distance]Euclidean distance[/url] between this vector and `to`.
  func distance_to(to: Vector3i) -> float: pass

  ## Returns the length (magnitude) of this vector.
  func length() -> float: pass

  ## Returns the squared length (squared magnitude) of this vector.
  func length_squared() -> int: pass

  ## Returns the component-wise maximum of this and `with`, equivalent to `Vector3i(maxi(x, with.x), maxi(y, with.y), maxi(z, with.z))`.
  func max(with: Vector3i) -> Vector3i: pass

  ## Returns the axis of the vector's highest value. See `AXIS_*` constants. If all components are equal, this method returns `AXIS_X`.
  func max_axis_index() -> int: pass

  ## Returns the component-wise maximum of this and `with`, equivalent to `Vector3i(maxi(x, with), maxi(y, with), maxi(z, with))`.
  func maxi(with: int) -> Vector3i: pass

  ## Returns the component-wise minimum of this and `with`, equivalent to `Vector3i(mini(x, with.x), mini(y, with.y), mini(z, with.z))`.
  func min(with: Vector3i) -> Vector3i: pass

  ## Returns the axis of the vector's lowest value. See `AXIS_*` constants. If all components are equal, this method returns `AXIS_Z`.
  func min_axis_index() -> int: pass

  ## Returns the component-wise minimum of this and `with`, equivalent to `Vector3i(mini(x, with), mini(y, with), mini(z, with))`.
  func mini(with: int) -> Vector3i: pass

  ## Returns a new vector with each component set to `1` if it's positive, `-1` if it's negative, and `0` if it's zero. The result is identical to calling [method @GlobalScope.sign] on each component.
  func sign() -> Vector3i: pass

  ## Returns a new vector with each component snapped to the closest multiple of the corresponding component in `step`.
  func snapped(step: Vector3i) -> Vector3i: pass

  ## Returns a new vector with each component snapped to the closest multiple of `step`.
  func snappedi(step: int) -> Vector3i: pass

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

  ## Zero vector, a vector with all components set to `0`.
  const ZERO = Vector3i(0, 0, 0)

  ## One vector, a vector with all components set to `1`.
  const ONE = Vector3i(1, 1, 1)

  ## Min vector, a vector with all components equal to `INT32_MIN`. Can be used as a negative integer equivalent of `Vector3.INF`.
  const MIN = Vector3i(-2147483648, -2147483648, -2147483648)

  ## Max vector, a vector with all components equal to `INT32_MAX`. Can be used as an integer equivalent of `Vector3.INF`.
  const MAX = Vector3i(2147483647, 2147483647, 2147483647)

  ## Left unit vector. Represents the local direction of left, and the global direction of west.
  const LEFT = Vector3i(-1, 0, 0)

  ## Right unit vector. Represents the local direction of right, and the global direction of east.
  const RIGHT = Vector3i(1, 0, 0)

  ## Up unit vector.
  const UP = Vector3i(0, 1, 0)

  ## Down unit vector.
  const DOWN = Vector3i(0, -1, 0)

  ## Forward unit vector. Represents the local direction of forward, and the global direction of north.
  const FORWARD = Vector3i(0, 0, -1)

  ## Back unit vector. Represents the local direction of back, and the global direction of south.
  const BACK = Vector3i(0, 0, 1)
