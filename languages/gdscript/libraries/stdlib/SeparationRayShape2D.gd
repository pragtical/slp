## A 2D ray shape used for physics collision that tries to separate itself from any collider.
class SeparationRayShape2D extends Shape2D:

  ## The ray's length.
  var length: float

  ## If `false` (default), the shape always separates and returns a normal along its own direction.
  var slide_on_slope: bool
