## A 2D axis-aligned bounding box using floating-point coordinates.
class Rect2:

  ## Returns a `Rect2` equivalent to this rectangle, with its width and height modified to be non-negative values, and with its `position` being the top-left corner of the rectangle.
  func abs() -> Rect2: pass

  ## Returns `true` if this rectangle completely encloses the `b` rectangle.
  func encloses(b: Rect2) -> bool: pass

  ## Returns a copy of this rectangle expanded to align the edges with the given `to` point, if necessary.
  func expand(to: Vector2) -> Rect2: pass

  ## Returns the rectangle's area. This is equivalent to `size.x * size.y`. See also `has_area`.
  func get_area() -> float: pass

  ## Returns the center point of the rectangle. This is the same as `position + (size / 2.0)`.
  func get_center() -> Vector2: pass

  ## Returns the vertex's position of this rect that's the farthest in the given direction. This point is commonly known as the support point in collision detection algorithms.
  func get_support(direction: Vector2) -> Vector2: pass

  ## Returns a copy of this rectangle extended on all sides by the given `amount`. A negative `amount` shrinks the rectangle instead. See also `grow_individual` and `grow_side`.
  func grow(amount: float) -> Rect2: pass

  ## Returns a copy of this rectangle with its `left`, `top`, `right`, and `bottom` sides extended by the given amounts. Negative values shrink the sides, instead. See also `grow` and `grow_side`.
  func grow_individual(left: float, top: float, right: float, bottom: float) -> Rect2: pass

  ## Returns a copy of this rectangle with its `side` extended by the given `amount` (see `Side` constants). A negative `amount` shrinks the rectangle, instead. See also `grow` and `grow_individual`.
  func grow_side(side: int, amount: float) -> Rect2: pass

  ## Returns `true` if this rectangle has positive width and height. See also `get_area`.
  func has_area() -> bool: pass

  ## Returns `true` if the rectangle contains the given `point`. By convention, points on the right and bottom edges are not included.
  func has_point(point: Vector2) -> bool: pass

  ## Returns the intersection between this rectangle and `b`. If the rectangles do not intersect, returns an empty `Rect2`.
  func intersection(b: Rect2) -> Rect2: pass

  ## Returns `true` if this rectangle overlaps with the `b` rectangle. The edges of both rectangles are excluded, unless `include_borders` is `true`.
  func intersects(b: Rect2, include_borders: bool = false) -> bool: pass

  ## Returns `true` if this rectangle and `rect` are approximately equal, by calling `Vector2.is_equal_approx` on the `position` and the `size`.
  func is_equal_approx(rect: Rect2) -> bool: pass

  ## Returns `true` if this rectangle's values are finite, by calling `Vector2.is_finite` on the `position` and the `size`.
  func is_finite() -> bool: pass

  ## Returns a `Rect2` that encloses both this rectangle and `b` around the edges. See also `encloses`.
  func merge(b: Rect2) -> Rect2: pass

  ## The ending point. This is usually the bottom-right corner of the rectangle, and is equivalent to `position + size`. Setting this point affects the `size`.
  var end: Vector2

  ## The origin point. This is usually the top-left corner of the rectangle.
  var position: Vector2

  ## The rectangle's width and height, starting from `position`. Setting this value also affects the `end` point.
  var size: Vector2
