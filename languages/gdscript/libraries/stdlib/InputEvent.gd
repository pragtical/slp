## Abstract base class for input events.
class InputEvent extends Resource:

  ## Returns `true` if the given input event and this input event can be added together (only for events of type `InputEventMouseMotion`).
  func accumulate(with_event: InputEvent) -> bool: pass

  ## Returns a `String` representation of the event.
  func as_text() -> String: pass

  ## Returns a value between `0.0` and `1.0` depending on the given action's state. Useful for getting the value of events of type `InputEventJoypadMotion`.
  func get_action_strength(action: StringName, exact_match: bool = false) -> float: pass

  ## Returns `true` if this input event matches a pre-defined action of any type.
  func is_action(action: StringName, exact_match: bool = false) -> bool: pass

  ## Returns `true` if the given action matches this event and is being pressed (and is not an echo event for `InputEventKey` events, unless `allow_echo` is `true`). Not relevant for events of type `InputEventMouseMotion` or `InputEventScreenDrag`.
  func is_action_pressed(action: StringName, allow_echo: bool = false, exact_match: bool = false) -> bool: pass

  ## Returns `true` if the given action matches this event and is released (i.e. not pressed). Not relevant for events of type `InputEventMouseMotion` or `InputEventScreenDrag`.
  func is_action_released(action: StringName, exact_match: bool = false) -> bool: pass

  ## Returns `true` if this input event's type is one that can be assigned to an input action: `InputEventKey`, `InputEventMouseButton`, `InputEventJoypadButton`, `InputEventJoypadMotion`, `InputEventAction`. Returns `false` for all other input event types.
  func is_action_type() -> bool: pass

  ## Returns `true` if this input event has been canceled.
  func is_canceled() -> bool: pass

  ## Returns `true` if this input event is an echo event (only for events of type `InputEventKey`). An echo event is a repeated key event sent when the user is holding down the key. Any other event type returns `false`.
  func is_echo() -> bool: pass

  ## Returns `true` if the specified `event` matches this event. Only valid for action events, which include key (`InputEventKey`), button (`InputEventMouseButton` or `InputEventJoypadButton`), axis `InputEventJoypadMotion`, and action (`InputEventAction`) events.
  func is_match(event: InputEvent, exact_match: bool = true) -> bool: pass

  ## Returns `true` if this input event is pressed. Not relevant for events of type `InputEventMouseMotion` or `InputEventScreenDrag`.
  func is_pressed() -> bool: pass

  ## Returns `true` if this input event is released. Not relevant for events of type `InputEventMouseMotion` or `InputEventScreenDrag`.
  func is_released() -> bool: pass

  ## Returns a copy of the given input event which has been offset by `local_ofs` and transformed by `xform`. Relevant for events of type `InputEventMouseButton`, `InputEventMouseMotion`, `InputEventScreenTouch`, `InputEventScreenDrag`, `InputEventMagnifyGesture` and `InputEventPanGesture`.
  func xformed_by(xform: Transform2D, local_ofs: Vector2 = Vector2(0, 0)) -> InputEvent: pass

  ## The event's device ID.
  var device: int

  ## Device ID used for emulated mouse input from a touchscreen, or for emulated touch input from a mouse. This can be used to distinguish emulated mouse input from physical mouse input, or emulated touch input from physical touch input.
  const DEVICE_ID_EMULATION = -1

  ## Device ID used for input from a keyboard. This can be used to distinguish keyboard input events from joypad input events.
  const DEVICE_ID_KEYBOARD = 16

  ## Device ID used for input from a mouse. This can be used to distinguish mouse input events from joypad input events.
  const DEVICE_ID_MOUSE = 32
