## Represents a screen touch event.
class InputEventScreenTouch extends InputEventFromWindow:

  ## If `true`, the touch event has been canceled.
  var canceled: bool

  ## If `true`, the touch's state is a double tap.
  var double_tap: bool

  ## The touch index in the case of a multi-touch event. One index = one finger.
  var index: int

  ## If `true`, the touch's state is a long press.
  var long_press: bool

  ## The touch position in the viewport the node is in, using the coordinate system of this viewport.
  var position: Vector2

  ## If `true`, the touch's state is pressed. If `false`, the touch's state is released.
  var pressed: bool
