## Button for touch screen devices for gameplay use.
class TouchScreenButton extends Node2D:

  ## Returns `true` if this button is currently pressed.
  func is_pressed() -> bool: pass

  ## Emitted when the button is pressed (down).
  signal pressed()

  ## Emitted when the button is released (up).
  signal released()

  ## The button's action. Actions can be handled with `InputEventAction`.
  var action: String

  ## The button's bitmask.
  var bitmask: BitMap

  ## If `true`, the `pressed` and `released` signals are emitted whenever a pressed finger goes in and out of the button, even if the pressure started outside the active area of the button.
  var passby_press: bool

  ## The button's shape.
  var shape: Shape2D

  ## If `true`, the button's shape is centered in the provided texture. If no texture is used, this property has no effect.
  var shape_centered: bool

  ## If `true`, the button's shape is visible in the editor.
  var shape_visible: bool

  ## The button's texture for the normal state.
  var texture_normal: Texture2D

  ## The button's texture for the pressed state.
  var texture_pressed: Texture2D

  ## The button's visibility mode.
  var visibility_mode: int

  ## Always visible.
  const VISIBILITY_ALWAYS = 0

  ## Visible on touch screens only.
  const VISIBILITY_TOUCHSCREEN_ONLY = 1
