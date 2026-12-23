## Point sampler for a `Path2D`.
class PathFollow2D extends Node2D:

  ## If `true`, the position between two cached points is interpolated cubically, and linearly otherwise.
  var cubic_interp: bool

  ## The node's offset along the curve.
  var h_offset: float

  ## If `true`, any offset outside the path's length will wrap around, instead of stopping at the ends. Use it for cyclic paths.
  var loop: bool

  ## The distance along the path, in pixels. Changing this value sets this node's position to a point within the path.
  var progress: float

  ## The distance along the path as a number in the range 0.0 (for the first vertex) to 1.0 (for the last). This is just another way of expressing the progress within the path, as the offset supplied is multiplied internally by the path's length.
  var progress_ratio: float

  ## If `true`, this node rotates to follow the path, with the +X direction facing forward on the path.
  var rotates: bool

  ## The node's offset perpendicular to the curve.
  var v_offset: float
