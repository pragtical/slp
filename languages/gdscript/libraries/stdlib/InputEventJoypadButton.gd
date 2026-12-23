## Represents a gamepad button being pressed or released.
class InputEventJoypadButton extends InputEvent:

  ## Button identifier. One of the `JoyButton` button constants.
  var button_index: int

  ## If `true`, the button's state is pressed. If `false`, the button's state is released.
  var pressed: bool
  ## Pressure for `InputEventJoypadButton`. Defaults to `0.0`. Change it with `set_pressure()`.
  var pressure: float
