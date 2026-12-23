## A 2D vector using integer coordinates.
class Vector2i:

  ## Returns a new vector with all components in absolute values (i.e. positive).
  func abs() -> Vector2i: pass

  ## Returns the aspect ratio of this vector, the ratio of `x` to `y`.
  func aspect() -> float: pass

  ## Returns a new vector with all components clamped between the components of `min` and `max`, by running [method @GlobalScope.clamp] on each component.
  func clamp(min: Vector2i, max: Vector2i) -> Vector2i: pass

  ## Returns a new vector with all components clamped between `min` and `max`, by running [method @GlobalScope.clamp] on each component.
  func clampi(min: int, max: int) -> Vector2i: pass

  ## Returns the squared [url=https://en.wikipedia.org/wiki/Euclidean_distance]Euclidean distance[/url] between this vector and `to`.
  func distance_squared_to(to: Vector2i) -> int: pass

  ## Returns the [url=https://en.wikipedia.org/wiki/Euclidean_distance]Euclidean distance[/url] between this vector and `to`.
  func distance_to(to: Vector2i) -> float: pass

  ## Returns the length (magnitude) of this vector.
  func length() -> float: pass

  ## Returns the squared length (squared magnitude) of this vector.
  func length_squared() -> int: pass

  ## Returns the component-wise maximum of this and `with`, equivalent to `Vector2i(maxi(x, with.x), maxi(y, with.y))`.
  func max(with: Vector2i) -> Vector2i: pass

  ## Returns the axis of the vector's highest value. See `AXIS_*` constants. If all components are equal, this method returns `AXIS_X`.
  func max_axis_index() -> int: pass

  ## Returns the component-wise maximum of this and `with`, equivalent to `Vector2i(maxi(x, with), maxi(y, with))`.
  func maxi(with: int) -> Vector2i: pass

  ## Returns the component-wise minimum of this and `with`, equivalent to `Vector2i(mini(x, with.x), mini(y, with.y))`.
  func min(with: Vector2i) -> Vector2i: pass

  ## Returns the axis of the vector's lowest value. See `AXIS_*` constants. If all components are equal, this method returns `AXIS_Y`.
  func min_axis_index() -> int: pass

  ## Returns the component-wise minimum of this and `with`, equivalent to `Vector2i(mini(x, with), mini(y, with))`.
  func mini(with: int) -> Vector2i: pass

  ## Returns a new vector with each component set to `1` if it's positive, `-1` if it's negative, and `0` if it's zero. The result is identical to calling [method @GlobalScope.sign] on each component.
  func sign() -> Vector2i: pass

  ## Returns a new vector with each component snapped to the closest multiple of the corresponding component in `step`.
  func snapped(step: Vector2i) -> Vector2i: pass

  ## Returns a new vector with each component snapped to the closest multiple of `step`.
  func snappedi(step: int) -> Vector2i: pass

  ## The vector's X component. Also accessible by using the index position ``0``.
  var x: int

  ## The vector's Y component. Also accessible by using the index position ``1``.
  var y: int

  ## Enumerated value for the X axis. Returned by `max_axis_index` and `min_axis_index`.
  const AXIS_X = 0

  ## Enumerated value for the Y axis. Returned by `max_axis_index` and `min_axis_index`.
  const AXIS_Y = 1

  ## Zero vector, a vector with all components set to `0`.
  const ZERO = Vector2i(0, 0)

  ## One vector, a vector with all components set to `1`.
  const ONE = Vector2i(1, 1)

  ## Min vector, a vector with all components equal to `INT32_MIN`. Can be used as a negative integer equivalent of `Vector2.INF`.
  const MIN = Vector2i(-2147483648, -2147483648)

  ## Max vector, a vector with all components equal to `INT32_MAX`. Can be used as an integer equivalent of `Vector2.INF`.
  const MAX = Vector2i(2147483647, 2147483647)

  ## Left unit vector. Represents the direction of left.
  const LEFT = Vector2i(-1, 0)

  ## Right unit vector. Represents the direction of right.
  const RIGHT = Vector2i(1, 0)

  ## Up unit vector. Y is down in 2D, so this vector points -Y.
  const UP = Vector2i(0, -1)

  ## Down unit vector. Y is down in 2D, so this vector points +Y.
  const DOWN = Vector2i(0, 1)
