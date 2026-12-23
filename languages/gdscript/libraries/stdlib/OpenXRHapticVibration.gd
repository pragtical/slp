## Vibration haptic feedback.
class OpenXRHapticVibration extends OpenXRHapticBase:

  ## The amplitude of the pulse between `0.0` and `1.0`.
  var amplitude: float

  ## The duration of the pulse in nanoseconds. Use `-1` for a minimum duration pulse for the current XR runtime.
  var duration: int

  ## The frequency of the pulse in Hz. `0.0` will let the XR runtime chose an optimal frequency for the device used.
  var frequency: float
