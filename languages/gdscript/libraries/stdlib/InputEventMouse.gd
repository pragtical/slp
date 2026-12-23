## Base input event type for mouse events.
class InputEventMouse extends InputEventWithModifiers:

  ## The mouse button mask identifier, one of or a bitwise combination of the `MouseButton` button masks.
  var button_mask: int

  ## Overrides `InputEvent.device` on `InputEventMouse`. Defaults to `32`.
  var device: int

  ## When received in `Node._input` or `Node._unhandled_input`, returns the mouse's position in the root `Viewport` using the coordinate system of the root `Viewport`.
  var global_position: Vector2

  ## When received in `Node._input` or `Node._unhandled_input`, returns the mouse's position in the `Viewport` this `Node` is in using the coordinate system of this `Viewport`.
  var position: Vector2
