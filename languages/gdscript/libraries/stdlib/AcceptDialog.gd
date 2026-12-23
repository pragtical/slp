## A base dialog used for user notification.
class AcceptDialog extends Window:

  ## Adds a button with label `text` and a custom `action` to the dialog and returns the created button.
  func add_button(text: String, right: bool = false, action: String = "") -> Button: pass

  ## Adds a button with label `name` and a cancel action to the dialog and returns the created button.
  func add_cancel_button(name: String) -> Button: pass

  ## Returns the label used for built-in text.
  func get_label() -> Label: pass

  ## Returns the OK `Button` instance.
  func get_ok_button() -> Button: pass

  ## Registers a `LineEdit` in the dialog. When the enter key is pressed, the dialog will be accepted.
  func register_text_enter(line_edit: LineEdit) -> void: pass

  ## Removes the `button` from the dialog. Does NOT free the `button`. The `button` must be a `Button` added with `add_button` or `add_cancel_button` method. After removal, pressing the `button` will no longer emit this dialog's `custom_action` or `canceled` signals.
  func remove_button(button: Button) -> void: pass

  ## Emitted when the dialog is closed or the button created with `add_cancel_button` is pressed.
  signal canceled()

  ## Emitted when the dialog is accepted, i.e. the OK button is pressed.
  signal confirmed()

  ## Emitted when a custom button with an action is pressed. See `add_button`.
  signal custom_action(action: StringName)

  ## Sets autowrapping for the text in the dialog.
  var dialog_autowrap: bool

  ## If `true`, the dialog will be hidden when the `ui_close_dialog` action is pressed (by default, this action is bound to `kbd`Escape[/kbd], or `kbd`Cmd + W[/kbd] on macOS).
  var dialog_close_on_escape: bool

  ## If `true`, the dialog is hidden when the OK button is pressed. You can set it to `false` if you want to do e.g. input validation when receiving the `confirmed` signal, and handle hiding the dialog in your own logic.
  var dialog_hide_on_ok: bool

  ## The text displayed by the dialog.
  var dialog_text: String

  ## Overrides `Window.exclusive` on `AcceptDialog`. Defaults to `true`.
  var exclusive: bool

  ## Overrides `Window.keep_title_visible` on `AcceptDialog`. Defaults to `true`.
  var keep_title_visible: bool

  ## Overrides `Window.maximize_disabled` on `AcceptDialog`. Defaults to `true`.
  var maximize_disabled: bool

  ## Overrides `Window.minimize_disabled` on `AcceptDialog`. Defaults to `true`.
  var minimize_disabled: bool

  ## The text displayed by the OK button (see `get_ok_button`). If empty, a default text will be used.
  var ok_button_text: String

  ## Overrides `Window.transient` on `AcceptDialog`. Defaults to `true`.
  var transient: bool

  ## Overrides `Window.visible` on `AcceptDialog`. Defaults to `false`.
  var visible: bool

  ## Overrides `Window.wrap_controls` on `AcceptDialog`. Defaults to `true`.
  var wrap_controls: bool
