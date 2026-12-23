## The DPad binding modifier converts an axis input to a dpad output.
class OpenXRDpadBindingModifier extends OpenXRIPBindingModifier:

  ## Action set for which this dpad binding modifier is active.
  var action_set: OpenXRActionSet

  ## Center region in which our center position of our dpad return `true`.
  var center_region: float

  ## Input path for this dpad binding modifier.
  var input_path: String

  ## If `false`, when the joystick enters a new dpad zone this becomes `true`.
  var is_sticky: bool

  ## Haptic pulse to emit when the user releases the input.
  var off_haptic: OpenXRHapticBase

  ## Haptic pulse to emit when the user presses the input.
  var on_haptic: OpenXRHapticBase

  ## When our input value is equal or larger than this value, our dpad in that direction becomes `true`. It stays `true` until it falls under the `threshold_released` value.
  var threshold: float

  ## When our input value falls below this, our output becomes `false`.
  var threshold_released: float

  ## The angle of each wedge that identifies the 4 directions of the emulated dpad.
  var wedge_angle: float
