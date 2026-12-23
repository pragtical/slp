## The analog threshold binding modifier can modify a float input to a boolean input with specified thresholds.
class OpenXRAnalogThresholdModifier extends OpenXRActionBindingModifier:

  ## Haptic pulse to emit when the user releases the input.
  var off_haptic: OpenXRHapticBase

  ## When our input value falls below this, our output becomes `false`.
  var off_threshold: float

  ## Haptic pulse to emit when the user presses the input.
  var on_haptic: OpenXRHapticBase

  ## When our input value is equal or larger than this value, our output becomes `true`. It stays `true` until it falls under the `off_threshold` value.
  var on_threshold: float
