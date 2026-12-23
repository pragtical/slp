## A group of buttons that doesn't allow more than one button to be pressed at a time.
class ButtonGroup extends Resource:

  ## Returns an `Array` of `Button`s who have this as their `ButtonGroup` (see `BaseButton.button_group`).
  func get_buttons() -> BaseButton[]: pass

  ## Returns the current pressed button.
  func get_pressed_button() -> BaseButton: pass

  ## Emitted when one of the buttons of the group is pressed.
  signal pressed(button: BaseButton)

  ## If `true`, it is possible to unpress all buttons in this `ButtonGroup`.
  var allow_unpress: bool

  ## Overrides `Resource.resource_local_to_scene` on `ButtonGroup`. Defaults to `true`.
  var resource_local_to_scene: bool
