## A button that brings up a `ColorPicker` when pressed.
class ColorPickerButton extends Button:

  ## Returns the `ColorPicker` that this node toggles.
  func get_picker() -> ColorPicker: pass

  ## Returns the control's `PopupPanel` which allows you to connect to popup signals. This allows you to handle events when the ColorPicker is shown or hidden.
  func get_popup() -> PopupPanel: pass

  ## Emitted when the color changes.
  signal color_changed(color: Color)

  ## Emitted when the `ColorPicker` is created (the button is pressed for the first time).
  signal picker_created()

  ## Emitted when the `ColorPicker` is closed.
  signal popup_closed()

  ## The currently selected color.
  var color: Color

  ## If `true`, the alpha channel in the displayed `ColorPicker` will be visible.
  var edit_alpha: bool

  ## If `true`, the intensity slider in the displayed `ColorPicker` will be visible.
  var edit_intensity: bool

  ## Overrides `BaseButton.toggle_mode` on `ColorPickerButton`. Defaults to `true`.
  var toggle_mode: bool
