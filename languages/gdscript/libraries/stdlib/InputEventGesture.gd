## Abstract base class for touch gestures.
class InputEventGesture extends InputEventWithModifiers:

  ## Overrides `InputEvent.device` on `InputEventGesture`. Defaults to `0`.
  var device: int

  ## The local gesture position relative to the `Viewport`. If used in `Control._gui_input`, the position is relative to the current `Control` that received this gesture.
  var position: Vector2
