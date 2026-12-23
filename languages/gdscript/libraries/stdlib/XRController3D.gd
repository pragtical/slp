## A 3D node representing a spatially-tracked controller.
class XRController3D extends XRNode3D:

  ## Returns a numeric value for the input with the given `name`. This is used for triggers and grip sensors.
  func get_float(name: StringName) -> float: pass

  ## Returns a `Variant` for the input with the given `name`. This works for any input type, the variant will be typed according to the actions configuration.
  func get_input(name: StringName) -> Variant: pass

  ## Returns the hand holding this controller, if known.
  func get_tracker_hand() -> int: pass

  ## Returns a `Vector2` for the input with the given `name`. This is used for thumbsticks and thumbpads found on many controllers.
  func get_vector2(name: StringName) -> Vector2: pass

  ## Returns `true` if the button with the given `name` is pressed.
  func is_button_pressed(name: StringName) -> bool: pass

  ## Emitted when a button on this controller is pressed.
  signal button_pressed(action_name: String)

  ## Emitted when a button on this controller is released.
  signal button_released(action_name: String)

  ## Emitted when a trigger or similar input on this controller changes value.
  signal input_float_changed(action_name: String, value: float)

  ## Emitted when a thumbstick or thumbpad on this controller is moved.
  signal input_vector2_changed(action_name: String, value: Vector2)

  ## Emitted when the interaction profile on this controller is changed.
  signal profile_changed(role: String)
