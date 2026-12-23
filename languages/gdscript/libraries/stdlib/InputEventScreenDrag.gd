## Represents a screen drag event.
class InputEventScreenDrag extends InputEventFromWindow:

  ## The drag event index in the case of a multi-drag event.
  var index: int

  ## Returns `true` when using the eraser end of a stylus pen.
  var pen_inverted: bool

  ## The drag position in the viewport the node is in, using the coordinate system of this viewport.
  var position: Vector2

  ## Represents the pressure the user puts on the pen. Ranges from `0.0` to `1.0`.
  var pressure: float

  ## The drag position relative to the previous position (position at the last frame).
  var relative: Vector2

  ## The unscaled drag position relative to the previous position in screen coordinates (position at the last frame). This position is not scaled according to the content scale factor or calls to `InputEvent.xformed_by`. This should be preferred over `relative` for touch aiming regardless of the project's stretch mode.
  var screen_relative: Vector2

  ## The unscaled drag velocity in pixels per second in screen coordinates. This velocity is not scaled according to the content scale factor or calls to `InputEvent.xformed_by`. This should be preferred over `velocity` for touch aiming regardless of the project's stretch mode.
  var screen_velocity: Vector2

  ## Represents the angles of tilt of the pen. Positive X-coordinate value indicates a tilt to the right. Positive Y-coordinate value indicates a tilt toward the user. Ranges from `-1.0` to `1.0` for both axes.
  var tilt: Vector2

  ## The drag velocity.
  var velocity: Vector2
