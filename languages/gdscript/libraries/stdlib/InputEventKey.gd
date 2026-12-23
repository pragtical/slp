## Represents a key on a keyboard being pressed or released.
class InputEventKey extends InputEventWithModifiers:

  ## Returns a `String` representation of the event's `key_label` and modifiers.
  func as_text_key_label() -> String: pass

  ## Returns a `String` representation of the event's `keycode` and modifiers.
  func as_text_keycode() -> String: pass

  ## Returns a `String` representation of the event's `location`. This will be a blank string if the event is not specific to a location.
  func as_text_location() -> String: pass

  ## Returns a `String` representation of the event's `physical_keycode` and modifiers.
  func as_text_physical_keycode() -> String: pass

  ## Returns the localized key label combined with modifier keys such as `kbd`Shift[/kbd] or `kbd`Alt[/kbd]. See also `InputEventWithModifiers`.
  func get_key_label_with_modifiers() -> int: pass

  ## Returns the Latin keycode combined with modifier keys such as `kbd`Shift[/kbd] or `kbd`Alt[/kbd]. See also `InputEventWithModifiers`.
  func get_keycode_with_modifiers() -> int: pass

  ## Returns the physical keycode combined with modifier keys such as `kbd`Shift[/kbd] or `kbd`Alt[/kbd]. See also `InputEventWithModifiers`.
  func get_physical_keycode_with_modifiers() -> int: pass

  ## If `true`, the key was already pressed before this event. An echo event is a repeated key event sent when the user is holding down the key.
  var echo: bool

  ## Represents the localized label printed on the key in the current keyboard layout, which corresponds to one of the `Key` constants or any valid Unicode character. Key labels are meant for key prompts.
  var key_label: int

  ## Latin label printed on the key in the current keyboard layout, which corresponds to one of the `Key` constants. Key codes are meant for shortcuts expressed with a standard Latin keyboard, such as `kbd`Ctrl + S[/kbd] for a "Save" shortcut.
  var keycode: int

  ## Represents the location of a key which has both left and right versions, such as `kbd`Shift[/kbd] or `kbd`Alt[/kbd].
  var location: int

  ## Represents the physical location of a key on the 101/102-key US QWERTY keyboard, which corresponds to one of the `Key` constants. Physical key codes meant for game input, such as WASD movement, where only the location of the keys is important.
  var physical_keycode: int

  ## If `true`, the key's state is pressed. If `false`, the key's state is released.
  var pressed: bool

  ## The key Unicode character code (when relevant), shifted by modifier keys. Unicode character codes for composite characters and complex scripts may not be available unless IME input mode is active. See `Window.set_ime_active` for more information. Unicode character codes are meant for text input.
  var unicode: int
