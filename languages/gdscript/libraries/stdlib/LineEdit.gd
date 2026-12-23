## An input field for single-line text.
class LineEdit extends Control:

  ## Applies text from the [url=https://en.wikipedia.org/wiki/Input_method]Input Method Editor[/url] (IME) and closes the IME if it is open.
  func apply_ime() -> void: pass

  ## Closes the [url=https://en.wikipedia.org/wiki/Input_method]Input Method Editor[/url] (IME) if it is open. Any text in the IME will be lost.
  func cancel_ime() -> void: pass

  ## Erases the `LineEdit`'s `text`.
  func clear() -> void: pass

  ## Deletes one character at the caret's current position (equivalent to pressing `kbd`Delete[/kbd]).
  func delete_char_at_caret() -> void: pass

  ## Deletes a section of the `text` going from position `from_column` to `to_column`. Both parameters should be within the text's length.
  func delete_text(from_column: int, to_column: int) -> void: pass

  ## Clears the current selection.
  func deselect() -> void: pass

  ## Allows entering edit mode whether the `LineEdit` is focused or not. If `hide_focus` is `true`, the focused state will not be shown (see `Control.grab_focus`).
  func edit(hide_focus: bool = false) -> void: pass

  ## Returns the `PopupMenu` of this `LineEdit`. By default, this menu is displayed when right-clicking on the `LineEdit`.
  func get_menu() -> PopupMenu: pass

  ## Returns the correct column at the end of a composite character like ❤️‍🩹 (mending heart; Unicode: `U+2764 U+FE0F U+200D U+1FA79`) which is comprised of more than one Unicode code point, if the caret is at the start of the composite character. Also returns the correct column with the caret at mid grapheme and for non-composite characters.
  func get_next_composite_character_column(column: int) -> int: pass

  ## Returns the correct column at the start of a composite character like ❤️‍🩹 (mending heart; Unicode: `U+2764 U+FE0F U+200D U+1FA79`) which is comprised of more than one Unicode code point, if the caret is at the end of the composite character. Also returns the correct column with the caret at mid grapheme and for non-composite characters.
  func get_previous_composite_character_column(column: int) -> int: pass

  ## Returns the scroll offset due to `caret_column`, as a number of characters.
  func get_scroll_offset() -> float: pass

  ## Returns the text inside the selection.
  func get_selected_text() -> String: pass

  ## Returns the selection begin column.
  func get_selection_from_column() -> int: pass

  ## Returns the selection end column.
  func get_selection_to_column() -> int: pass

  ## Returns `true` if the user has text in the [url=https://en.wikipedia.org/wiki/Input_method]Input Method Editor[/url] (IME).
  func has_ime_text() -> bool: pass

  ## Returns `true` if a "redo" action is available.
  func has_redo() -> bool: pass

  ## Returns `true` if the user has selected text.
  func has_selection() -> bool: pass

  ## Returns `true` if an "undo" action is available.
  func has_undo() -> bool: pass

  ## Inserts `text` at the caret. If the resulting value is longer than `max_length`, nothing happens.
  func insert_text_at_caret(text: String) -> void: pass

  ## Returns whether the `LineEdit` is being edited.
  func is_editing() -> bool: pass

  ## Returns whether the menu is visible. Use this instead of `get_menu().visible` to improve performance (so the creation of the menu is avoided).
  func is_menu_visible() -> bool: pass

  ## Executes a given action as defined in the `MenuItems` enum.
  func menu_option(option: int) -> void: pass

  ## Selects characters inside `LineEdit` between `from` and `to`. By default, `from` is at the beginning and `to` at the end.
  func select(from: int = 0, to: int = -1) -> void: pass

  ## Selects the whole `String`.
  func select_all() -> void: pass

  ## Allows exiting edit mode while preserving focus.
  func unedit() -> void: pass

  ## Emitted when the `LineEdit` switches in or out of edit mode.
  signal editing_toggled(toggled_on: bool)

  ## Emitted when appending text that overflows the `max_length`. The appended text is truncated to fit `max_length`, and the part that couldn't fit is passed as the `rejected_substring` argument.
  signal text_change_rejected(rejected_substring: String)

  ## Emitted when the text changes.
  signal text_changed(new_text: String)

  ## Emitted when the user presses the `ui_text_submit` action (by default: `kbd`Enter[/kbd] or `kbd`Kp Enter[/kbd]) while the `LineEdit` has focus.
  signal text_submitted(new_text: String)

  ## The text's horizontal alignment.
  var alignment: int

  ## If `true` and `caret_mid_grapheme` is `false`, backspace deletes an entire composite character such as ❤️‍🩹, instead of deleting part of the composite character.
  var backspace_deletes_composite_character_enabled: bool

  ## If `true`, makes the caret blink.
  var caret_blink: bool

  ## The interval at which the caret blinks (in seconds).
  var caret_blink_interval: float

  ## The caret's column position inside the `LineEdit`. When set, the text may scroll to accommodate it.
  var caret_column: int

  ## If `true`, the `LineEdit` will always show the caret, even if not editing or focus is lost.
  var caret_force_displayed: bool

  ## Allow moving caret, selecting and removing the individual composite character components.
  var caret_mid_grapheme: bool

  ## If `true`, the `LineEdit` will show a clear button if `text` is not empty, which can be used to clear the text quickly.
  var clear_button_enabled: bool

  ## If `true`, the context menu will appear when right-clicked.
  var context_menu_enabled: bool

  ## If `true`, the selected text will be deselected when focus is lost.
  var deselect_on_focus_loss_enabled: bool

  ## If `true`, allow drag and drop of selected text.
  var drag_and_drop_selection_enabled: bool

  ## If `true`, control characters are displayed.
  var draw_control_chars: bool

  ## If `false`, existing text cannot be modified and new text cannot be added.
  var editable: bool

  ## If `true`, "Emoji and Symbols" menu is enabled.
  var emoji_menu_enabled: bool

  ## If `true`, the `LineEdit` width will increase to stay longer than the `text`. It will not compress if the `text` is shortened.
  var expand_to_text_length: bool

  ## If `true`, the `LineEdit` doesn't display decoration.
  var flat: bool

  ## Overrides `Control.focus_mode` on `LineEdit`. Defaults to `2`.
  var focus_mode: int

  ## Define the scaling behavior of the `right_icon` and the [theme_item clear] button.
  var icon_expand_mode: int

  ## If `true`, the `LineEdit` will not exit edit mode when text is submitted by pressing `ui_text_submit` action (by default: `kbd`Enter[/kbd] or `kbd`Kp Enter[/kbd]).
  var keep_editing_on_text_submit: bool

  ## Language code used for line-breaking and text shaping algorithms. If left empty, the current locale is used instead.
  var language: String

  ## Maximum number of characters that can be entered inside the `LineEdit`. If `0`, there is no limit.
  var max_length: int

  ## If `false`, using middle mouse button to paste clipboard will be disabled.
  var middle_mouse_paste_enabled: bool

  ## Overrides `Control.mouse_default_cursor_shape` on `LineEdit`. Defaults to `1`.
  var mouse_default_cursor_shape: int

  ## Text shown when the `LineEdit` is empty. It is not the `LineEdit`'s default value (see `text`).
  var placeholder_text: String

  ## Sets the icon that will appear in the right end of the `LineEdit` if there's no `text`, or always, if `clear_button_enabled` is set to `false`.
  var right_icon: Texture2D

  ## Scale ratio of the icon when `icon_expand_mode` is set to `EXPAND_MODE_FIT_TO_LINE_EDIT`.
  var right_icon_scale: float

  ## If `true`, every character is replaced with the secret character (see `secret_character`).
  var secret: bool

  ## The character to use to mask secret input. Only a single character can be used as the secret character. If it is longer than one character, only the first one will be used. If it is empty, a space will be used instead.
  var secret_character: String

  ## If `true`, the `LineEdit` will select the whole text when it gains focus.
  var select_all_on_focus: bool

  ## If `false`, it's impossible to select the text using mouse nor keyboard.
  var selecting_enabled: bool

  ## If `true`, shortcut keys for context menu items are enabled, even if the context menu is disabled.
  var shortcut_keys_enabled: bool

  ## Set BiDi algorithm override for the structured text.
  var structured_text_bidi_override: int

  ## Set additional options for BiDi override.
  var structured_text_bidi_override_options: Array

  ## String value of the `LineEdit`.
  var text: String

  ## Base text writing direction.
  var text_direction: int

  ## If `true`, the native virtual keyboard is enabled on platforms that support it.
  var virtual_keyboard_enabled: bool

  ## If `true`, the native virtual keyboard is shown on focus events on platforms that support it.
  var virtual_keyboard_show_on_focus: bool

  ## Specifies the type of virtual keyboard to show.
  var virtual_keyboard_type: int

  ## Cuts (copies and clears) the selected text.
  const MENU_CUT = 0

  ## Copies the selected text.
  const MENU_COPY = 1

  ## Pastes the clipboard text over the selected text (or at the caret's position).
  const MENU_PASTE = 2

  ## Erases the whole `LineEdit` text.
  const MENU_CLEAR = 3

  ## Selects the whole `LineEdit` text.
  const MENU_SELECT_ALL = 4

  ## Undoes the previous action.
  const MENU_UNDO = 5

  ## Reverse the last undo action.
  const MENU_REDO = 6

  ## ID of "Text Writing Direction" submenu.
  const MENU_SUBMENU_TEXT_DIR = 7

  ## Sets text direction to inherited.
  const MENU_DIR_INHERITED = 8

  ## Sets text direction to automatic.
  const MENU_DIR_AUTO = 9

  ## Sets text direction to left-to-right.
  const MENU_DIR_LTR = 10

  ## Sets text direction to right-to-left.
  const MENU_DIR_RTL = 11

  ## Toggles control character display.
  const MENU_DISPLAY_UCC = 12

  ## ID of "Insert Control Character" submenu.
  const MENU_SUBMENU_INSERT_UCC = 13

  ## Inserts left-to-right mark (LRM) character.
  const MENU_INSERT_LRM = 14

  ## Inserts right-to-left mark (RLM) character.
  const MENU_INSERT_RLM = 15

  ## Inserts start of left-to-right embedding (LRE) character.
  const MENU_INSERT_LRE = 16

  ## Inserts start of right-to-left embedding (RLE) character.
  const MENU_INSERT_RLE = 17

  ## Inserts start of left-to-right override (LRO) character.
  const MENU_INSERT_LRO = 18

  ## Inserts start of right-to-left override (RLO) character.
  const MENU_INSERT_RLO = 19

  ## Inserts pop direction formatting (PDF) character.
  const MENU_INSERT_PDF = 20

  ## Inserts Arabic letter mark (ALM) character.
  const MENU_INSERT_ALM = 21

  ## Inserts left-to-right isolate (LRI) character.
  const MENU_INSERT_LRI = 22

  ## Inserts right-to-left isolate (RLI) character.
  const MENU_INSERT_RLI = 23

  ## Inserts first strong isolate (FSI) character.
  const MENU_INSERT_FSI = 24

  ## Inserts pop direction isolate (PDI) character.
  const MENU_INSERT_PDI = 25

  ## Inserts zero width joiner (ZWJ) character.
  const MENU_INSERT_ZWJ = 26

  ## Inserts zero width non-joiner (ZWNJ) character.
  const MENU_INSERT_ZWNJ = 27

  ## Inserts word joiner (WJ) character.
  const MENU_INSERT_WJ = 28

  ## Inserts soft hyphen (SHY) character.
  const MENU_INSERT_SHY = 29

  ## Opens system emoji and symbol picker.
  const MENU_EMOJI_AND_SYMBOL = 30

  ## Represents the size of the `MenuItems` enum.
  const MENU_MAX = 31

  ## Default text virtual keyboard.
  const KEYBOARD_TYPE_DEFAULT = 0

  ## Multiline virtual keyboard.
  const KEYBOARD_TYPE_MULTILINE = 1

  ## Virtual number keypad, useful for PIN entry.
  const KEYBOARD_TYPE_NUMBER = 2

  ## Virtual number keypad, useful for entering fractional numbers.
  const KEYBOARD_TYPE_NUMBER_DECIMAL = 3

  ## Virtual phone number keypad.
  const KEYBOARD_TYPE_PHONE = 4

  ## Virtual keyboard with additional keys to assist with typing email addresses.
  const KEYBOARD_TYPE_EMAIL_ADDRESS = 5

  ## Virtual keyboard for entering a password. On most platforms, this should disable autocomplete and autocapitalization.
  const KEYBOARD_TYPE_PASSWORD = 6

  ## Virtual keyboard with additional keys to assist with typing URLs.
  const KEYBOARD_TYPE_URL = 7

  ## Use the original size for the right icon.
  const EXPAND_MODE_ORIGINAL_SIZE = 0

  ## Scale the right icon's size to match the size of the text.
  const EXPAND_MODE_FIT_TO_TEXT = 1

  ## Scale the right icon to fit the LineEdit.
  const EXPAND_MODE_FIT_TO_LINE_EDIT = 2
