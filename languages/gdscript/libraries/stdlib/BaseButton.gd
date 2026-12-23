## Abstract base class for GUI buttons.
class BaseButton extends Control:

  ## Called when the button is pressed. If you need to know the button's pressed state (and `toggle_mode` is active), use `_toggled` instead.
  func _pressed() -> void: pass

  ## Called when the button is toggled (only if `toggle_mode` is active).
  func _toggled(toggled_on: bool) -> void: pass

  ## Returns the visual state used to draw the button. This is useful mainly when implementing your own draw code by either overriding _draw() or connecting to "draw" signal. The visual state of the button is defined by the `DrawMode` enum.
  func get_draw_mode() -> int: pass

  ## Returns `true` if the mouse has entered the button and has not left it yet.
  func is_hovered() -> bool: pass

  ## Presses the button. This causes the corresponding virtual method to be called and the corresponding signal to be emitted, depending on `toggle_mode`. If `disabled` is `true`, nothing happens.
  func press() -> void: pass

  ## Changes the `button_pressed` state of the button, without emitting `toggled`. Use when you just want to change the state of the button without sending the pressed event (e.g. when initializing scene). Only works if `toggle_mode` is `true`.
  func set_pressed_no_signal(pressed: bool) -> void: pass

  ## Emitted when the button starts being held down.
  signal button_down()

  ## Emitted when the button stops being held down.
  signal button_up()

  ## Emitted when the button is toggled or pressed. This is on `button_down` if `action_mode` is `ACTION_MODE_BUTTON_PRESS` and on `button_up` otherwise.
  signal pressed()

  ## Emitted when the button was just toggled between pressed and normal states (only if `toggle_mode` is active). The new state is contained in the `toggled_on` argument.
  signal toggled(toggled_on: bool)

  ## Determines when the button is considered clicked.
  var action_mode: int

  ## The `ButtonGroup` associated with the button. Not to be confused with node groups.
  var button_group: ButtonGroup

  ## Binary mask to choose which mouse buttons this button will respond to.
  var button_mask: int

  ## If `true`, the button's state is pressed. Means the button is pressed down or toggled (if `toggle_mode` is active). Only works if `toggle_mode` is `true`.
  var button_pressed: bool

  ## If `true`, the button is in disabled state and can't be clicked or toggled.
  var disabled: bool

  ## Overrides `Control.focus_mode` on `BaseButton`. Defaults to `2`.
  var focus_mode: int

  ## If `true`, the button stays pressed when moving the cursor outside the button while pressing it.
  var keep_pressed_outside: bool

  ## `Shortcut` associated to the button.
  var shortcut: Shortcut

  ## If `true`, the button will highlight for a short amount of time when its shortcut is activated. If `false` and `toggle_mode` is `false`, the shortcut will activate without any visual feedback.
  var shortcut_feedback: bool

  ## If `true`, the button will add information about its shortcut in the tooltip. This includes the shortcut's events and its `Resource.resource_name`. If both events and name are empty, the shortcut will not be included.
  var shortcut_in_tooltip: bool

  ## If `true`, the button is in toggle mode. Makes the button flip state between pressed and unpressed each time its area is clicked.
  var toggle_mode: bool

  ## The normal state (i.e. not pressed, not hovered, not toggled and enabled) of buttons.
  const DRAW_NORMAL = 0

  ## The state of buttons are pressed.
  const DRAW_PRESSED = 1

  ## The state of buttons are hovered.
  const DRAW_HOVER = 2

  ## The state of buttons are disabled.
  const DRAW_DISABLED = 3

  ## The state of buttons are both hovered and pressed.
  const DRAW_HOVER_PRESSED = 4

  ## Require just a press to consider the button clicked.
  const ACTION_MODE_BUTTON_PRESS = 0

  ## Require a press and a subsequent release before considering the button clicked.
  const ACTION_MODE_BUTTON_RELEASE = 1
