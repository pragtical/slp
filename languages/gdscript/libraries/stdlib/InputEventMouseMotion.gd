## Represents a mouse or a pen movement.
class InputEventMouseMotion extends InputEventMouse:

  ## Returns `true` when using the eraser end of a stylus pen.
  var pen_inverted: bool

  ## Represents the pressure the user puts on the pen. Ranges from `0.0` to `1.0`.
  var pressure: float

  ## The mouse position relative to the previous position (position at the last frame).
  var relative: Vector2

  ## The unscaled mouse position relative to the previous position in the coordinate system of the screen (position at the last frame).
  var screen_relative: Vector2

  ## The unscaled mouse velocity in pixels per second in screen coordinates. This velocity is not scaled according to the content scale factor or calls to `InputEvent.xformed_by`.
  var screen_velocity: Vector2

  ## Represents the angles of tilt of the pen. Positive X-coordinate value indicates a tilt to the right. Positive Y-coordinate value indicates a tilt toward the user. Ranges from `-1.0` to `1.0` for both axes.
  var tilt: Vector2

  ## The mouse velocity in pixels per second.
  var velocity: Vector2
