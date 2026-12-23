## Point sampler for a `Path3D`.
class PathFollow3D extends Node3D:

  ## Correct the `transform`. `rotation_mode` implicitly specifies how posture (forward, up and sideway direction) is calculated.
  static func correct_posture(transform: Transform3D, rotation_mode: int) -> Transform3D: pass

  ## If `true`, the position between two cached points is interpolated cubically, and linearly otherwise.
  var cubic_interp: bool

  ## The node's offset along the curve.
  var h_offset: float

  ## If `true`, any offset outside the path's length will wrap around, instead of stopping at the ends. Use it for cyclic paths.
  var loop: bool

  ## The distance from the first vertex, measured in 3D units along the path. Changing this value sets this node's position to a point within the path.
  var progress: float

  ## The distance from the first vertex, considering 0.0 as the first vertex and 1.0 as the last. This is just another way of expressing the progress within the path, as the progress supplied is multiplied internally by the path's length.
  var progress_ratio: float

  ## Allows or forbids rotation on one or more axes, depending on the `RotationMode` constants being used.
  var rotation_mode: int

  ## If `true`, the tilt property of `Curve3D` takes effect.
  var tilt_enabled: bool

  ## If `true`, the node moves on the travel path with orienting the +Z axis as forward. See also `Vector3.FORWARD` and `Vector3.MODEL_FRONT`.
  var use_model_front: bool

  ## The node's offset perpendicular to the curve.
  var v_offset: float

  ## Forbids the PathFollow3D to rotate.
  const ROTATION_NONE = 0

  ## Allows the PathFollow3D to rotate in the Y axis only.
  const ROTATION_Y = 1

  ## Allows the PathFollow3D to rotate in both the X, and Y axes.
  const ROTATION_XY = 2

  ## Allows the PathFollow3D to rotate in any axis.
  const ROTATION_XYZ = 3

  ## Uses the up vector information in a `Curve3D` to enforce orientation. This rotation mode requires the `Path3D`'s `Curve3D.up_vector_enabled` property to be set to `true`.
  const ROTATION_ORIENTED = 4
