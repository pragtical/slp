## Abstract base class for input events affected by modifier keys like `kbd`Shift[/kbd] and `kbd`Alt[/kbd].
class InputEventWithModifiers extends InputEventFromWindow:

  ## Returns the keycode combination of modifier keys.
  func get_modifiers_mask() -> int: pass

  ## On macOS, returns `true` if `kbd`Meta[/kbd] (`kbd`Cmd[/kbd]) is pressed.
  func is_command_or_control_pressed() -> bool: pass

  ## State of the `kbd`Alt[/kbd] modifier.
  var alt_pressed: bool

  ## Automatically use `kbd`Meta[/kbd] (`kbd`Cmd[/kbd]) on macOS and `kbd`Ctrl[/kbd] on other platforms. If `true`, `ctrl_pressed` and `meta_pressed` cannot be set.
  var command_or_control_autoremap: bool

  ## State of the `kbd`Ctrl[/kbd] modifier.
  var ctrl_pressed: bool

  ## Overrides `InputEvent.device` on `InputEventWithModifiers`. Defaults to `16`.
  var device: int

  ## State of the `kbd`Meta[/kbd] modifier. On Windows and Linux, this represents the Windows key (sometimes called "meta" or "super" on Linux). On macOS, this represents the Command key.
  var meta_pressed: bool

  ## State of the `kbd`Shift[/kbd] modifier.
  var shift_pressed: bool
