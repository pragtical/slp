## Represents a mouse button being pressed or released.
class InputEventMouseButton extends InputEventMouse:

  ## The mouse button identifier, one of the `MouseButton` button or button wheel constants.
  var button_index: int

  ## If `true`, the mouse button event has been canceled.
  var canceled: bool

  ## If `true`, the mouse button's state is a double-click.
  var double_click: bool

  ## The amount (or delta) of the event. When used for high-precision scroll events, this indicates the scroll amount (vertical or horizontal). This is only supported on some platforms; the reported sensitivity varies depending on the platform. May be `0` if not supported.
  var factor: float

  ## If `true`, the mouse button's state is pressed. If `false`, the mouse button's state is released.
  var pressed: bool
