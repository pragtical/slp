## Represents axis motions (such as joystick or analog triggers) from a gamepad.
class InputEventJoypadMotion extends InputEvent:

  ## Axis identifier.
  var axis: int

  ## Current position of the joystick on the given axis. The value ranges from `-1.0` to `1.0`. A value of `0` means the axis is in its resting position.
  var axis_value: float
