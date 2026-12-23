## A 2D world boundary (half-plane) shape used for physics collision.
class WorldBoundaryShape2D extends Shape2D:

  ## The distance from the origin to the line, expressed in terms of `normal` (according to its direction and magnitude). Actual absolute distance from the origin to the line can be calculated as `abs(distance) / normal.length()`.
  var distance: float

  ## The line's normal, typically a unit vector. Its direction indicates the non-colliding half-plane. Can be of any length but zero. Defaults to `Vector2.UP`.
  var normal: Vector2
