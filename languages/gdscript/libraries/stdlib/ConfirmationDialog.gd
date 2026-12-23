## A dialog used for confirmation of actions.
class ConfirmationDialog extends AcceptDialog:

  ## Returns the cancel button.
  func get_cancel_button() -> Button: pass

  ## The text displayed by the cancel button (see `get_cancel_button`).
  var cancel_button_text: String

  ## Overrides `Window.min_size` on `ConfirmationDialog`. Defaults to `Vector2i(200, 70)`.
  var min_size: Vector2i

  ## Overrides `Window.size` on `ConfirmationDialog`. Defaults to `Vector2i(200, 100)`.
  var size: Vector2i
