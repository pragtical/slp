## An input field for numbers.
class SpinBox extends Range:

  ## Applies the current value of this `SpinBox`. This is equivalent to pressing `kbd`Enter[/kbd] while editing the `LineEdit` used by the `SpinBox`. This will cause `LineEdit.text_submitted` to be emitted and its currently contained expression to be evaluated.
  func apply() -> void: pass

  ## Returns the `LineEdit` instance from this `SpinBox`. You can use it to access properties and methods of `LineEdit`.
  func get_line_edit() -> LineEdit: pass

  ## Changes the alignment of the underlying `LineEdit`.
  var alignment: int

  ## If `true`, the value will be rounded to a multiple of `custom_arrow_step` when interacting with the arrow buttons. Otherwise, increments the value by `custom_arrow_step` and then rounds it according to `Range.step`.
  var custom_arrow_round: bool

  ## If not `0`, sets the step when interacting with the arrow buttons of the `SpinBox`.
  var custom_arrow_step: float

  ## If `true`, the `SpinBox` will be editable. Otherwise, it will be read only.
  var editable: bool

  ## Overrides `Control.focus_mode` on `SpinBox`. Defaults to `2`.
  var focus_mode: int

  ## The formatting of the displayed numeric value, using the same rules as `String`'s `%` operator (see [url=$DOCS_URL/tutorials/scripting/gdscript/gdscript_format_string.html]GDScript format strings[/url]). If empty, the value is displayed with no special formatting. If the format string is invalid, the `SpinBox` will display `"<Invalid>"`, with the error message available as a configuration warning.
  var format: String

  ## Auto-translation mode for the `format`. Useful when the format has a word that can be translated.
  var format_auto_translate_mode: int

  ## Plural version of `format`. Used only if `format` is not empty and `format_auto_translate_mode` is not disabled. If either `format` or this contain `%s` the other must also use it. See also `Object.tr_n`.
  var plural_format: String

  ## Adds the specified prefix string before the numerical value of the `SpinBox`. This is used only if `format` is empty.
  var prefix: String

  ## If `true`, the `SpinBox` will select the whole text when the `LineEdit` gains focus. Clicking the up and down arrows won't trigger this behavior.
  var select_all_on_focus: bool

  ## Overrides `Control.size_flags_vertical` on `SpinBox`. Defaults to `1`.
  var size_flags_vertical: int

  ## Overrides `Range.step` on `SpinBox`. Defaults to `1.0`.
  var step: float

  ## Adds the specified suffix string after the numerical value of the `SpinBox`. This is used only if `format` is empty.
  var suffix: String

  ## Sets the value of the `Range` for this `SpinBox` when the `LineEdit` text is changed instead of submitted. See `LineEdit.text_changed` and `LineEdit.text_submitted`.
  var update_on_text_changed: bool
